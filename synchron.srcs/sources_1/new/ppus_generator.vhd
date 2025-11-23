-- =============================================================================
-- File:        ppus_generator.vhd
-- Project:     FPGA-Based GPS Time Synchronization
-- Author:      [Your Name]
-- Created:     2025
-- Description:
--   Generates a 1 Pulse Per Microsecond (1PPuS) output signal.
--   The input clk_1mhz is a 1 MHz square wave (500 ns high, 500 ns low).
--   This module simply routes the clock directly to the output.
--
--   Key Features:
--     • Zero additional logic - pure wire connection
--     • 1 MHz frequency, 50% duty cycle
--     • No added jitter or latency
--     • Minimal resource usage (no LUTs or FFs used)
--
--   Application:
--     Used as a high-precision microsecond pulse train for timing systems,
--     synchronized to GPS via the timebase_counter.
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- =============================================================================
-- Entity Declaration
-- =============================================================================
-- Defines the interface of the 1PPuS generator module.
-- Inputs:
--   clk_1mhz : 1 MHz clock from clk_counter (square wave)
--   reset    : Active-high reset (not used in logic, kept for consistency)
-- Outputs:
--   ppus_out : 1 MHz pulse train (1 pulse per microsecond)
-- =============================================================================
entity ppus_generator is
    Port (
        clk_1mhz : in  STD_LOGIC;   -- 1 MHz input clock (1 MHz square wave)
        reset    : in  STD_LOGIC;   -- Active-high reset (unused in this module)
        ppus_out : out STD_LOGIC    -- 1PPuS output: direct copy of clk_1mhz
    );
end ppus_generator;

-- =============================================================================
-- Architecture: Behavioral
-- =============================================================================
-- Implements the core functionality using concurrent signal assignment.
-- No clocked process is needed because we are not generating or modifying
-- the waveform - we are simply passing it through.
-- =============================================================================
architecture Behavioral of ppus_generator is

begin
    -- =========================================================================
    -- Direct Clock Routing: 1PPuS Output
    -- =========================================================================
    -- The clk_1mhz signal is already a perfect 1 MHz square wave:
    --   • Frequency: 1,000,000 Hz
    --   • Period:    1 µs
    --   • High time: 500 ns
    --   • Low time:  500 ns
    --
    -- Therefore, 1PPuS is achieved by directly connecting the input clock
    -- to the output. No flip-flops, counters, or logic are required.
    --
    -- This is the most efficient and accurate method.
    -- =========================================================================
    ppus_out <= clk_1mhz;

end Behavioral;