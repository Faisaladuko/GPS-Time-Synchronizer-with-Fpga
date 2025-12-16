/******************************************************************************
* GPS-Synchronized Precision Timing System v1.4
* Uses hardware holdover flag to determine lock state
* Shows certainty % and phase error in formatted display
******************************************************************************/

#include <stdint.h>
#include "xil_printf.h"
#include "xparameters.h"
#include "sleep.h"

/******************************************************************************
* Register Map - CORRECTED TO MATCH VHDL
* 
* VHDL Mapping:
* 0x00 - Input1(63:32)  = Timestamp High
* 0x04 - Input1(31:0)   = Timestamp Low
* 0x08 - Input3         = Holdover
* 0x0C - Input4         = Internal PPS
* 0x10 - Input5         = GPS In
* 0x14 - Input6         = Phase Error
* 0x18 - Input7         = NCO Frequency
* 0x1C - Input8         = PPS Valid
******************************************************************************/
#define REG_BASE            0x44A00000

#define REG_TIMESTAMP_HIGH  0x00  // Input1(63:32)
#define REG_TIMESTAMP_LOW   0x04  // Input1(31:0)
#define REG_HOLDOVER        0x08  // Input3
#define REG_INTERNAL_PPS    0x0C  // Input4
#define REG_GPS_IN          0x10  // Input5
#define REG_PHASE_ERROR     0x14  // Input6
#define REG_NCO_FREQUENCY   0x18  // Input7
#define REG_PPS_VALID       0x1C  // Input8

/******************************************************************************
* Constants
******************************************************************************/
#define MICROSECONDS_PER_SECOND  1000000UL
#define LOCK_THRESHOLD_US        100
#define LOCK_COUNT_REQUIRED      10
#define HOLDOVER_DRIFT_PPM       50

/******************************************************************************
* Lock State
******************************************************************************/
typedef enum {
    STATE_UNLOCKED,
    STATE_ACQUIRING,
    STATE_LOCKED
} lock_state_t;

/******************************************************************************
* System Status
******************************************************************************/
typedef struct {
    uint64_t timestamp_us;
    int32_t phase_error_us;
    uint32_t nco_frequency;
    uint32_t holdover;
    uint32_t internal_pps;
    uint32_t gps_in;
    uint32_t pps_valid;
    lock_state_t lock_state;
    int lock_counter;
    uint32_t gps_edge_count;
    uint64_t last_gps_time_us;
    uint32_t holdover_duration_sec;
} system_status_t;

static system_status_t sys_status;
static uint32_t prev_gps = 0;
static uint32_t prev_holdover = 0;

/******************************************************************************
* Read Functions
******************************************************************************/
static inline uint32_t read_reg(uint32_t offset) {
    volatile uint32_t *ptr = (volatile uint32_t*)(REG_BASE + offset);
    return *ptr;
}

static uint64_t read_timestamp(void) {
    uint32_t high = read_reg(REG_TIMESTAMP_HIGH);
    uint32_t low  = read_reg(REG_TIMESTAMP_LOW);
    return ((uint64_t)high << 32) | low;
}

/******************************************************************************
* Initialization
******************************************************************************/
void print_banner(void) {
    xil_printf("\r\n");
    xil_printf("========================================\r\n");
    xil_printf("GPS-Synchronized Timing System v1.4\r\n");
    xil_printf("========================================\r\n");
    xil_printf("Base Address: 0x%08X\r\n", REG_BASE);
    xil_printf("========================================\r\n\r\n");
}

/******************************************************************************
* Status Update
******************************************************************************/
void update_status(void) {
    // Read hardware registers (CORRECTED OFFSETS)
    sys_status.timestamp_us = read_timestamp();
    sys_status.holdover = read_reg(REG_HOLDOVER);           // 0x08
    sys_status.internal_pps = read_reg(REG_INTERNAL_PPS);   // 0x0C
    sys_status.gps_in = read_reg(REG_GPS_IN);               // 0x10
    sys_status.phase_error_us = (int32_t)read_reg(REG_PHASE_ERROR);  // 0x14
    sys_status.nco_frequency = read_reg(REG_NCO_FREQUENCY); // 0x18
    sys_status.pps_valid = read_reg(REG_PPS_VALID);         // 0x1C
    
    // Detect GPS edge
    int gps_edge = (sys_status.gps_in == 1 && prev_gps == 0);
    if (gps_edge) {
        sys_status.gps_edge_count++;
        sys_status.last_gps_time_us = sys_status.timestamp_us;
    }
    prev_gps = sys_status.gps_in;
    
    // Detect holdover change
    int holdover_changed = (sys_status.holdover != prev_holdover);
    if (holdover_changed) {
        if (sys_status.holdover == 1) {
            // Just entered holdover
            sys_status.holdover_duration_sec = 0;
            sys_status.lock_counter = 0;
        } else {
            // Just exited holdover (GPS came back)
            sys_status.lock_counter = 0;
        }
    }
    prev_holdover = sys_status.holdover;
    
    // Calculate holdover duration
    if (sys_status.holdover == 1 && sys_status.last_gps_time_us > 0) {
        uint64_t time_since_gps = sys_status.timestamp_us - sys_status.last_gps_time_us;
        sys_status.holdover_duration_sec = time_since_gps / MICROSECONDS_PER_SECOND;
    }
    
    // Determine lock state based on holdover flag
    if (sys_status.holdover == 0) {
        // GPS is present - acquire lock over time
        int32_t abs_error = sys_status.phase_error_us;
        if (abs_error < 0) abs_error = -abs_error;
        
        // Increment lock counter when phase error is good
        if (abs_error < LOCK_THRESHOLD_US) {
            if (sys_status.lock_counter < LOCK_COUNT_REQUIRED) {
                sys_status.lock_counter++;
            }
        } else {
            // Phase error too large - decrement counter
            if (sys_status.lock_counter > 0) {
                sys_status.lock_counter--;
            }
        }
        
        // Set state based on lock counter
        if (sys_status.lock_counter >= LOCK_COUNT_REQUIRED) {
            sys_status.lock_state = STATE_LOCKED;
        } else if (sys_status.lock_counter > 0) {
            sys_status.lock_state = STATE_ACQUIRING;
        } else {
            sys_status.lock_state = STATE_UNLOCKED;
        }
    } else {
        // Holdover mode - unlocked
        sys_status.lock_state = STATE_UNLOCKED;
        sys_status.lock_counter = 0;
    }
}

/******************************************************************************
* Display Functions
******************************************************************************/
const char* get_lock_state_string(void) {
    switch (sys_status.lock_state) {
        case STATE_LOCKED:      return "LOCKED   ";
        case STATE_ACQUIRING:   return "ACQUIRING";
        case STATE_UNLOCKED:    return "UNLOCKED ";
        default:                return "UNKNOWN  ";
    }
}

void display_status(void) {
    uint64_t total_seconds = sys_status.timestamp_us / MICROSECONDS_PER_SECOND;
    uint32_t microseconds = sys_status.timestamp_us % MICROSECONDS_PER_SECOND;
    uint32_t hours = (total_seconds / 3600) % 24;
    uint32_t minutes = (total_seconds / 60) % 60;
    uint32_t seconds = total_seconds % 60;
    
    xil_printf("Time: %02u:%02u:%02u.%06u | %s | ", 
               hours, minutes, seconds, microseconds,
               get_lock_state_string());
    
    switch (sys_status.lock_state) {
        case STATE_LOCKED: {
            // Certainty at 100% when locked
            uint32_t certainty = 100;
            xil_printf("Cert: %u%% | Err: %ld us", 
                      certainty, 
                      (long)sys_status.phase_error_us);
            break;
        }
            
        case STATE_ACQUIRING: {
            // Certainty starts low and increases as we approach lock
            // Scales from 10% to 99% based on lock_counter (0 to LOCK_COUNT_REQUIRED-1)
            uint32_t certainty = 10 + ((sys_status.lock_counter * 89) / LOCK_COUNT_REQUIRED);
            xil_printf("Cert: %u%% | Err: %ld us | Lock: %d/%d", 
                      certainty,
                      (long)sys_status.phase_error_us,
                      sys_status.lock_counter,
                      LOCK_COUNT_REQUIRED);
            break;
        }
            
        case STATE_UNLOCKED: {
            if (sys_status.holdover_duration_sec > 0) {
                // Certainty decreases over time in holdover
                uint32_t certainty = 6000 / (60 + sys_status.holdover_duration_sec);
                if (certainty > 100) certainty = 100;
                
                uint32_t drift_us = HOLDOVER_DRIFT_PPM * sys_status.holdover_duration_sec;
                
                xil_printf("Cert: %u%% | Holdover: %us | Drift: ~%u us",
                          certainty,
                          sys_status.holdover_duration_sec,
                          drift_us);
            } else {
                xil_printf("Cert: 0%% | Waiting for GPS (Edges: %u)", 
                          sys_status.gps_edge_count);
            }
            break;
        }
    }
    
    xil_printf("\r\n");
}

/******************************************************************************
* Main
******************************************************************************/
int main(void) {
    uint32_t display_counter = 0;
    
    print_banner();
    
    // Initialize
    sys_status.lock_state = STATE_UNLOCKED;
    sys_status.lock_counter = 0;
    sys_status.gps_edge_count = 0;
    sys_status.last_gps_time_us = 0;
    sys_status.holdover_duration_sec = 0;
    prev_gps = 0;
    prev_holdover = 1;
    
    xil_printf("Starting monitoring...\r\n\r\n");
    
    xil_printf("--------------------------------------------------------------------\r\n");
    xil_printf("         Time        |   Status  |          Information\r\n");
    xil_printf("--------------------------------------------------------------------\r\n");
    
    while (1) {
        update_status();
        
        // Display status every second (10 x 100ms)
        display_counter++;
        if (display_counter >= 10) {
            display_status();
            display_counter = 0;
        }
        
        usleep(100000);  // Poll every 100ms
    }
    
    return 0;
}