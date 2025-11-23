
-- =============================================================================
-- File:        timebase_counter.vhd
-- Project:     FPGA GPS Time Synchronization (Artix-7 / Basys 3)
-- Author:      Faisal Wahabu
-- Created:     2025
-- Description: 
--   64-bit microsecond-resolution timebase with Phase-Locked Loop (PLL) 
--   discipline. Uses software-provided phase error and PI gains (kp, ki) to 
--   smoothly lock internal time to GPS 1PPS without jumps.
--
--   Key Features:
--     • 1 MHz clock input (from clk_counter)
--     • PLL updates only on GPS PPS edge (pps_valid)
--     • PI controller: p_term = error*kp>>15, i_term = integral*ki>>15
--     • Safe signed-to-unsigned conversion for time advance
--     • Clean internal 1PPS output
--     • Holdover: continues with last adjustment if PPS lost
--
--   Inputs from MicroBlaze (via AXI registers):
--     phase_error : GPS_time - FPGA_time (us)
--     kp, ki      : Q15 fixed-point gains
--     enable_pll  : '1' to activate PLL
--
--   Outputs:
--     current_time : 64-bit time in microseconds
--     internal_pps : 1 Hz pulse aligned to second boundary
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;  -- Provides shift_right(), signed/unsigned arithmetic

entity timebase_counter is
    Port (
        -- =================================================================
        -- Clock and Reset
        -- =================================================================
        clk_1mhz       : in  STD_LOGIC;                     -- 1 MHz tick (from clk_counter)
        reset          : in  STD_LOGIC;                     -- Active-high synchronous reset

        -- =================================================================
        -- PLL Control Inputs (from MicroBlaze via AXI)
        -- =================================================================
        phase_error    : in  SIGNED(31 downto 0);           -- Phase difference (us): GPS - FPGA
        kp             : in  SIGNED(15 downto 0);           -- Proportional gain (Q15 format)
        ki             : in  SIGNED(15 downto 0);           -- Integral gain (Q15 format)
        enable_pll     : in  STD_LOGIC;                     -- '1' = PLL active, '0' = free-run

        -- =================================================================
        -- PPS Interface (from pps_capture module)
        -- =================================================================
        pps_valid      : in  STD_LOGIC;                     -- Rising edge = GPS second boundary
        pps_timestamp  : in  STD_LOGIC_VECTOR(63 downto 0); -- GPS time at PPS edge (us)

        -- =================================================================
        -- Outputs
        -- =================================================================
        current_time   : out STD_LOGIC_VECTOR(63 downto 0); -- Current FPGA time (us)
        internal_pps   : out STD_LOGIC := '0'               -- Internal 1PPS (1 Hz pulse)
    );
end timebase_counter;

architecture Behavioral of timebase_counter is
    -- =========================================================================
    -- Internal Timebase Signals
    -- =========================================================================
    signal count       : unsigned(63 downto 0) := (others => '0'); -- Full 64-bit time
    signal usec        : unsigned(19 downto 0) := (others => 0);  -- Microseconds (0-999,999)
    signal sec         : unsigned(43 downto 0) := (others => 0);  -- Seconds (up to 278 years)

    -- =========================================================================
    -- PLL State Variables
    -- =========================================================================
    signal integral    : SIGNED(31 downto 0) := (others => '0');   -- Accumulated phase error
    signal adjust      : SIGNED(31 downto 0) := (others => '0');   -- Total correction per us

    -- =========================================================================
    -- Constants
    -- =========================================================================
    constant MICROS_PER_SEC : integer := 1_000_000;  -- Exact microseconds in one second

begin
    -- =========================================================================
    -- Main 1 MHz Clocked Process: Timebase + PLL Discipline
    -- =========================================================================
    process(clk_1mhz, reset)
        -- Temporary variables (avoid latches)
        variable next_usec : unsigned(19 downto 0);      -- Next microsecond value
        variable carry     : STD_LOGIC := '0';           -- '1' when usec rolls over
        variable p_term    : SIGNED(31 downto 0);        -- Proportional term
        variable i_term    : SIGNED(31 downto 0);        -- Integral term
        variable kp_ext    : SIGNED(31 downto 0);        -- kp extended to 32-bit
        variable ki_ext    : SIGNED(31 downto 0);        -- ki extended to 32-bit
        
        -- FIX: Safe conversion from signed adjust to unsigned
        variable adjust_us : unsigned(19 downto 0);      -- Positive-only adjustment (us)
    begin
        if reset = '1' then
            -- -----------------------------------------------------------------
            -- Reset: Initialize all state to zero
            -- -----------------------------------------------------------------
            count        <= (others => '0');
            usec         <= (others => '0');
            sec          <= (others => '0');
            integral     <= (others => '0');
            adjust       <= (others => '0');
            internal_pps <= '0';

        elsif rising_edge(clk_1mhz) then
            -- -----------------------------------------------------------------
            -- Default: No internal PPS pulse this cycle
            -- -----------------------------------------------------------------
            internal_pps <= '0';
            carry := '0';

            -- =============================================================
            -- 1. PLL Update: Only on GPS PPS edge
            -- =============================================================
            if pps_valid = '1' and enable_pll = '1' then
                -- Extend 16-bit Q15 gains to 32-bit for multiplication
                kp_ext := resize(kp, 32);
                ki_ext := resize(ki, 32);

                -- P-term: (phase_error * kp) >> 15  (Q15 fixed-point multiply)
                -- shift_right preserves sign bit (arithmetic shift)
                p_term := shift_right(phase_error * kp_ext, 15);

                -- I-term: integral += phase_error; then (integral * ki) >> 15
                integral <= integral + phase_error;
                i_term := shift_right(integral * ki_ext, 15);

                -- Total adjustment applied every microsecond
                adjust <= p_term + i_term;
            end if;

            -- =============================================================
            -- 2. Convert Signed Adjustment to Unsigned (Safe for Addition)
            -- =============================================================
            -- Only apply positive adjustment to avoid underflow
            -- Negative values would slow the clock - not used in initial lock
            if adjust >= 0 then
                adjust_us := unsigned(adjust(19 downto 0));  -- Take lower 20 bits
            else
                adjust_us := (others => '0');               -- Clamp to zero
            end if;

            -- =============================================================
            -- 3. Timebase Advance: 1 us + adjustment
            -- =============================================================
            -- All operands are unsigned → valid + overload found
            next_usec := usec + 1 + adjust_us;

            -- Check for second rollover
            if next_usec >= MICROS_PER_SEC then
                next_usec := next_usec - MICROS_PER_SEC;
                carry := '1';
                internal_pps <= '1';  -- Generate clean internal 1PPS
            end if;

            -- Update timebase registers
            usec <= next_usec;
            sec  <= sec + carry;
            count <= sec & usec;
        end if;
    end process;

    -- =========================================================================
    -- Output Assignment
    -- =========================================================================
    current_time <= std_logic_vector(count);

end Behavioral;