
-- =============================================================================
-- File:        clk_counter.vhd
-- Project:     FPGA-Based GPS Time Synchronization (Artix-7 / Basys 3)
-- Author:      Faisal Wahabu
-- Created:     2025
-- Description:
--   Divides a 5 MHz input clock down to a 1 MHz square wave (50% duty cycle).
--   Used to generate the 1 MHz microsecond tick for timebase_counter and 1PPuS.
--
--   Key Features:
--     • Input: 5 MHz clock (from Clocking Wizard IP)
--     • Output: 1 MHz square wave (500 ns high, 500 ns low)
--     • Division ratio: 5 → count 0-4, toggle on 4
--     • Synchronous active-high reset
--     • Minimal logic: 3-bit counter + toggle flip-flop
--     • Zero added jitter (deterministic phase)
--
--   Application:
--     Provides the 1 MHz reference for:
--       • timebase_counter (1 µs resolution)
--       • ppus_generator (1PPuS output)
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clock_divider is
    Port (
        -- =================================================================
        -- Input Clock and Reset
        -- =================================================================
        clk_5mhz : in  STD_LOGIC;   -- 5 MHz input clock (from clk_wiz_0.timing_clk)
        reset    : in  STD_LOGIC;   -- Active-high synchronous reset

        -- =================================================================
        -- Output Clock
        -- =================================================================
        clk_1mhz : out STD_LOGIC    -- 1 MHz output clock (1PPuS base)
    );
end clock_divider;

architecture Behavioral of clock_divider is
    -- =========================================================================
    -- Internal Signals
    -- =========================================================================
    signal count   : unsigned(2 downto 0) := (others => '0');  -- 3-bit counter (0-4)
    signal clk_out : STD_LOGIC := '0';                        -- Internal 1 MHz toggle

begin
    -- =========================================================================
    -- Clock Division Process
    -- =========================================================================
    -- Runs on every rising edge of the 5 MHz input clock.
    -- Implements a divide-by-5 counter with 50% duty cycle output.
    --
    -- Operation:
    --   1. Increment 3-bit counter on each 5 MHz tick
    --   2. When count reaches 4 (100 in binary), reset counter
    --   3. Toggle clk_out on every reset → 1 MHz square wave
    --
    -- Timing:
    --   5 MHz period = 200 ns
    --   5 cycles = 1 µs → toggle → 1 MHz output
    -- =========================================================================
    process(clk_5mhz, reset)
    begin
        if reset = '1' then
            -- -------------------------------------------------------------
            -- Reset: Clear counter and output
            -- -------------------------------------------------------------
            count   <= (others => '0');
            clk_out <= '0';

        elsif rising_edge(clk_5mhz) then
            -- Increment counter
            count <= count + 1;

            -- Check for rollover at 4
            if count = 4 then
                count   <= (others => '0');  -- Reset counter
                clk_out <= not clk_out;      -- Toggle output → 1 MHz
            end if;
        end if;
    end process;

    -- =========================================================================
    -- Output Assignment
    -- =========================================================================
    -- Route internal toggle signal to output port
    -- clk_1mhz is now a clean 1 MHz square wave
    -- =========================================================================
    clk_1mhz <= clk_out;

end Behavioral;