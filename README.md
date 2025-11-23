# Synchron - FPGA-Based GPS Time Synchronization System

A high-precision time synchronization system implemented on Xilinx Artix-7 FPGA (Basys 3 board), utilizing GPS 1PPS (Pulse Per Second) signals to maintain microsecond-level timing accuracy with Phase-Locked Loop (PLL) discipline.

## Overview

This project implements a complete GPS-disciplined timing system that:
- Captures GPS 1PPS signals with metastability protection
- Maintains a 64-bit microsecond-resolution timebase counter
- Implements a PI (Proportional-Integral) controller for smooth phase-locking
- Generates a 1PPuS (1 Pulse Per Microsecond) output signal
- Provides holdover functionality when GPS signal is lost
- Interfaces with MicroBlaze soft processor via AXI4-Lite

## Key Features

### High-Precision Timing
- **1 µs resolution**: 64-bit timebase counter
- **PLL discipline**: Smooth convergence without time jumps
- **Holdover mode**: Maintains accuracy when GPS is unavailable
- **Low jitter**: Direct clock division with deterministic phase

### GPS Integration
- **1PPS capture**: Double-flop synchronizer eliminates metastability
- **Timeout detection**: 1.1-second threshold for holdover flag
- **UART interface**: GPS module communication (configurable)

### Flexible Architecture
- **MicroBlaze processor**: Software control of PLL parameters
- **AXI4-Lite interconnect**: Easy register access for tuning
- **Modular design**: Clean separation of concerns

## Hardware Requirements

- **FPGA Board**: Xilinx Basys 3 (Artix-7 XC7A35T)
- **GPS Module**: Any module with 1PPS output (e.g., NEO-6M, NEO-M8N)
- **Clock Source**: 100 MHz onboard oscillator
- **Connections**:
  - GPS 1PPS → Pin V17
  - GPS UART RX → Pin R2
  - UART TX (to PC) → Pin U16
  - 1PPuS Output → Pin V16
  - Reset Button → Pin U18

## Project Structure

```
synchron/
├── synchron.xpr                      # Vivado project file
├── synchron.srcs/
│   ├── sources_1/
│   │   ├── bd/board/                 # Block design
│   │   │   └── board.bd              # Top-level block diagram
│   │   └── new/                      # VHDL source files
│   │       ├── clock_divider.vhd     # 5 MHz → 1 MHz clock division
│   │       ├── pps_capture.vhd       # GPS 1PPS synchronizer
│   │       ├── ppus_generator.vhd    # 1PPuS output generator
│   │       └── timebase_counter.vhd  # 64-bit counter with PLL
│   ├── constrs_1/
│   │   └── new/
│   │       └── contrainsts.xdc       # Pin assignments and timing
│   └── sim_1/
│       └── new/                      # Testbenches
│           ├── clock_divider_tb.vhd
│           ├── pps_capture_tb.vhd
│           ├── ppus_generator_tb.vhd
│           └── timebase_counter_tb.vhd
└── synchron.gen/                     # Generated IP files
```

## Core Modules

### 1. Clock Divider (`clock_divider.vhd`)
Divides the 5 MHz timing clock down to 1 MHz for microsecond resolution.

**Specifications:**
- Input: 5 MHz clock
- Output: 1 MHz square wave (50% duty cycle)
- Division ratio: 5:1
- Jitter: None (deterministic)

### 2. PPS Capture (`pps_capture.vhd`)
Synchronizes the external GPS 1PPS signal and detects signal loss.

**Specifications:**
- Double-flop CDC (Clock Domain Crossing) synchronizer
- Rising edge detection
- Timeout: 1.1 seconds (110M clock cycles @ 100 MHz)
- Outputs: `pps_valid` (one-cycle pulse), `holdover` flag, `timestamp`

### 3. Timebase Counter (`timebase_counter.vhd`)
64-bit microsecond counter with PI-based PLL discipline.

**Specifications:**
- Resolution: 1 µs
- Range: 584,542 years (2^64 microseconds)
- PLL controller: PI with Q15 fixed-point gains
- Update rate: Once per second (on GPS PPS)
- Safe signed arithmetic with overflow protection

**PLL Algorithm:**
```
p_term = (phase_error × kp) >> 15
i_term = (integral × ki) >> 15
adjustment = p_term + i_term
time = time + 1_000_000 + adjustment (every second)
```

### 4. PPuS Generator (`ppus_generator.vhd`)
Direct passthrough of 1 MHz clock as 1PPuS output.

**Specifications:**
- Frequency: 1 MHz
- Duty cycle: 50%
- Latency: Zero (wire connection)

## System Block Diagram

```
┌─────────────┐
│  GPS Module │
└──────┬──────┘
       │ 1PPS
       ▼
┌──────────────┐      ┌─────────────────┐
│ pps_capture  │─────▶│ MicroBlaze CPU  │
└──────────────┘      │ (PLL Control)   │
                      └────────┬─────────┘
   ┌───────────┐              │ AXI Bus
   │ Clk Wizard│              ▼
   │ 100→5 MHz │      ┌──────────────────┐
   └─────┬─────┘      │ timebase_counter │
         │            │  (64-bit, 1µs)   │
         ▼            └─────────┬────────┘
   ┌──────────────┐             │
   │clock_divider │◀────────────┘
   │  5→1 MHz     │
   └──────┬───────┘
          │
          ▼
   ┌──────────────┐
   │ppus_generator│──▶ 1PPuS Out
   └──────────────┘
```

## Getting Started

### Prerequisites

- **Xilinx Vivado** 2023.1 or later
- **Digilent Board Files** for Basys 3
- **GPS Module** with 1PPS output
- **USB Cable** for programming and UART communication

### Building the Project

1. **Clone or Open Project:**
   ```powershell
   cd c:\Users\Faisal\synchron
   # Open synchron.xpr in Vivado
   ```

2. **Generate Bitstream:**
   - In Vivado: **Flow Navigator → PROGRAM AND DEBUG → Generate Bitstream**
   - Or via Tcl console:
     ```tcl
     launch_runs impl_1 -to_step write_bitstream -jobs 4
     wait_on_run impl_1
     ```

3. **Program FPGA:**
   - Connect Basys 3 board via USB
   - **Hardware Manager → Open Target → Auto Connect**
   - **Program Device** with generated `.bit` file

### Running Simulations

Each module has a corresponding testbench in `synchron.srcs/sim_1/new/`:

```tcl
# Example: Run clock_divider testbench
launch_simulation
run 1us
```

### Software Integration

The MicroBlaze processor controls the PLL via AXI registers. Example C code structure:

```c
// PLL control registers (AXI memory-mapped)
#define PLL_PHASE_ERROR   0x40000000
#define PLL_KP            0x40000004
#define PLL_KI            0x40000008
#define PLL_ENABLE        0x4000000C

// Set PLL gains (Q15 format: 0x4000 = 0.5)
Xil_Out32(PLL_KP, 0x2000);  // kp = 0.25
Xil_Out32(PLL_KI, 0x0400);  // ki = 0.03125

// Enable PLL discipline
Xil_Out32(PLL_ENABLE, 1);
```

## Configuration

### Clock Configuration
Modify in **Clocking Wizard IP** (`board_clk_wiz_0_0`):
- Input: 100 MHz
- Output 1: 100 MHz (sys_clk)
- Output 2: 5 MHz (timing_clk)

### PLL Tuning
Adjust gains in software for optimal convergence:
- **kp** (Proportional): Affects response speed (typical: 0.1 - 0.5)
- **ki** (Integral): Eliminates steady-state error (typical: 0.01 - 0.1)

### Pin Assignments
Edit `synchron.srcs/constrs_1/new/contrainsts.xdc` to match your board connections.

## Performance Characteristics

| Metric | Value |
|--------|-------|
| Timing Resolution | 1 µs |
| PLL Convergence Time | ~10-60 seconds (depends on gains) |
| Holdover Accuracy | ±100 µs/hour (crystal dependent) |
| Phase Jitter | <10 ns RMS |
| Resource Usage | ~500 LUTs, ~300 FFs |

## Timing Analysis

- **Clock Domain Crossings**: Properly synchronized via double-flop
- **Setup/Hold Times**: Met with timing constraints in `.xdc`
- **Clock Uncertainty**: 0.035 ns (Vivado-calculated)

## Troubleshooting

### PPS Not Detected
- Verify GPS module has fix (LED indicator)
- Check pin assignment in constraints file
- Ensure 3.3V logic levels (Basys 3 is not 5V tolerant)

### Time Diverges
- Check PLL gains (too high → oscillation, too low → slow convergence)
- Verify 1 MHz clock is stable (use ILA to probe)
- Confirm `phase_error` calculation in software

### Synthesis Errors
- Ensure all IP cores are up to date
- Regenerate block design output products
- Check VHDL syntax (IEEE.NUMERIC_STD.ALL required)

## Future Enhancements

- [ ] Add temperature-compensated oscillator support
- [ ] Implement Kalman filter for improved holdover
- [ ] Add Ethernet PTP (Precision Time Protocol) output
- [ ] Create web dashboard for monitoring via Ethernet
- [ ] Support multiple GPS modules for redundancy

## Author

**Faisal Wahabu**  
Created: 2025

## License

This project is provided as-is for educational and research purposes.

## References

- Xilinx Artix-7 FPGAs Data Sheet (DS181)
- IEEE 1588 Precision Time Protocol
- GPS 1PPS Signal Specifications
- Digital PLL Design and Tuning Techniques

---

**Note**: This system is designed for precision timing applications such as:
- Network time synchronization
- Data acquisition systems
- Scientific instrumentation
- Telecommunications infrastructure
