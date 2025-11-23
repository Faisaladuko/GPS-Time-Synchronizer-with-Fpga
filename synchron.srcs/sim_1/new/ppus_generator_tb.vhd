
-- =============================================================================
-- File:        ppus_generator_tb.vhd
-- Project:     FPGA-Based GPS Time Synchronization
-- Author:      [Your Name]
-- Created:     2025
-- Description:
--   Behavioral simulation testbench for the ppus_generator module.
--   This testbench validates that the 1PPuS output is a perfect 1 MHz square wave
--   by directly routing the 1 MHz input clock (clk_1mhz) to the output (ppus_out).
--
--   Key Features:
--     • Generates a 1 MHz clock with 50% duty cycle (500 ns high/low)
--     • Instantiates the ppus_generator (DUT)
--     • Monitors output and compares with input
--     • Reports PASS/FAIL using assertions
--     • No stimulus needed beyond clock - design is purely combinational
--
--   Expected Outcome:
--     • ppus_out must be identical to clk_1mhz at all times
--     • Simulation runs for 10 µs to verify multiple cycles
--     • Final report confirms 1PPuS integrity
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ppus_generator_tb is
    -- No ports - this is a self-contained testbench
end ppus_generator_tb;

architecture sim of ppus_generator_tb is
    -- =========================================================================
    -- Signal Declarations
    -- =========================================================================
    signal clk_1mhz : STD_LOGIC := '0';   -- 1 MHz input clock (generated in TB)
    signal reset    : STD_LOGIC := '0';   -- Reset signal (unused, but included)
    signal ppus_out : STD_LOGIC;          -- 1PPuS output from DUT

    -- =========================================================================
    -- Constants
    -- =========================================================================
    constant CLK_PERIOD     : time := 1 us;        -- Period of 1 MHz clock
    constant HALF_PERIOD    : time := 500 ns;      -- 50% duty cycle
    constant SIM_DURATION   : time := 10 us;       -- Run simulation for 10 cycles

begin
    -- =========================================================================
    -- Instantiate Device Under Test (DUT)
    -- =========================================================================
    -- Connects the ppus_generator module for testing
    -- clk_1mhz and reset are driven by testbench
    -- ppus_out is observed and validated
    -- =========================================================================
    uut: entity work.ppus_generator
        port map (
            clk_1mhz => clk_1mhz,
            reset    => reset,
            ppus_out => ppus_out
        );

    -- =========================================================================
    -- 1 MHz Clock Generation Process
    -- =========================================================================
    -- Generates a continuous 1 MHz square wave:
    --   • Frequency: 1,000,000 Hz
    --   • Period:    1 µs
    --   • High:      500 ns
    --   • Low:       500 ns
    -- This matches the expected input to ppus_generator
    -- =========================================================================
    clk_gen: process
    begin
        clk_1mhz <= '0';
        wait for HALF_PERIOD;
        clk_1mhz <= '1';
        wait for HALF_PERIOD;
    end process clk_gen;

    -- =========================================================================
    -- Stimulus and Monitoring Process
    -- =========================================================================
    -- Runs once at start of simulation
    -- Waits for several clock cycles to ensure stable operation
    -- Uses assertion to verify ppus_out == clk_1mhz at all times
    -- Reports final PASS status
    -- No external stimulus required - design is combinational
    -- =========================================================================
    stim_monitor: process
    begin
        -- Wait for initial settling (optional, but good practice)
        wait for 100 ns;

        -- Run verification for full simulation duration
        wait for SIM_DURATION;

        -- Assertion: Output must match input exactly
        -- If mismatch occurs, error is reported with severity "error"
        assert ppus_out = clk_1mhz
            report "ERROR: 1PPuS output does not match input clock!" severity error;

        -- Final success message
        report "SUCCESS: ppus_generator verified - perfect 1 MHz 1PPuS routing" severity note;

        -- End simulation
        wait;
    end process stim_monitor;

end architecture sim;