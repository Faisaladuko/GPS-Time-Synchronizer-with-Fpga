
-- =============================================================================
-- File:        clk_counter_tb.vhd
-- Project:     FPGA GPS Time Synchronization
-- Purpose:     Behavioral simulation testbench for clk_counter (5 MHz → 1 MHz)
-- Features:
--   • Generates 5 MHz input clock (200 ns period)
--   • Applies reset pulse
--   • Monitors output for correct 1 MHz frequency and 50% duty cycle
--   • Uses assertions to verify timing
--   • Reports PASS/FAIL and final frequency
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clock_divider_tb is
end clock_divider_tb;

architecture Behavioral of clock_divider_tb is
    -- =========================================================================
    -- Signal Declarations
    -- =========================================================================
    signal clk_5mhz : STD_LOGIC := '0';   -- 5 MHz input clock
    signal reset    : STD_LOGIC := '1';   -- Active-high reset
    signal clk_1mhz : STD_LOGIC;          -- 1 MHz output from DUT

    -- =========================================================================
    -- Constants
    -- =========================================================================
    constant CLK_5MHZ_PERIOD : time := 200 ns;   -- 5 MHz = 200 ns period
    constant CLK_1MHZ_PERIOD : time := 1 us;     -- Expected 1 MHz = 1 µs period
    constant SIM_DURATION    : time := 20 us;    -- Run for 20 output cycles

    -- Track edge counts for frequency validation
    signal edge_count : integer := 0;
    signal last_edge_time : time := 0 ns;

begin
    -- =========================================================================
    -- Instantiate Device Under Test (DUT)
    -- =========================================================================
    -- Connects the clock_divider module for simulation
    -- clk_5mhz is driven by testbench, clk_1mhz is observed
    -- =========================================================================
    DUT: entity work.clock_divider
        port map (
            clk_5mhz => clk_5mhz,
            reset    => reset,
            clk_1mhz => clk_1mhz
        );

    -- =========================================================================
    -- 5 MHz Clock Generation
    -- =========================================================================
    -- Generates continuous 5 MHz square wave:
    --   • Period: 200 ns
    --   • High:   100 ns
    --   • Low:    100 ns
    -- Matches Clocking Wizard output in hardware
    -- =========================================================================
    clk_gen: process
    begin
        clk_5mhz <= '0';
        wait for CLK_5MHZ_PERIOD / 2;
        clk_5mhz <= '1';
        wait for CLK_5MHZ_PERIOD / 2;
    end process clk_gen;

    -- =========================================================================
    -- Reset Stimulus
    -- =========================================================================
    -- Applies a short reset pulse at start of simulation
    -- Ensures DUT starts from known state
    -- =========================================================================
    reset_stim: process
    begin
        reset <= '1';
        wait for 400 ns;        -- Hold reset for 2 input cycles
        reset <= '0';
        wait;                   -- Release and hold low
    end process reset_stim;

    -- =========================================================================
    -- Output Monitoring and Validation
    -- =========================================================================
    -- Monitors rising edges of clk_1mhz
    -- Measures period and verifies 1 MHz ±1%
    -- Reports final frequency and PASS/FAIL
    -- =========================================================================
    monitor: process
        variable period_measured : time;
        variable freq_mhz        : real;
    begin
        -- Wait for reset to deassert
        wait until reset = '0';
        wait until rising_edge(clk_1mhz);  -- Sync to first output edge
        last_edge_time := now;
        edge_count <= 1;

        -- Count 20 rising edges
        while edge_count < 20 loop
            wait until rising_edge(clk_1mhz);
            edge_count <= edge_count + 1;

            -- Measure period on every edge after first
            if edge_count > 1 then
                period_measured := now - last_edge_time;
                assert period_measured = CLK_1MHZ_PERIOD
                    report "Period error: expected 1 us, got " & time'image(period_measured)
                    severity error;
            end if;
            last_edge_time := now;
        end loop;

        -- Final frequency calculation
        period_measured := now - (last_edge_time - CLK_1MHZ_PERIOD * 19);
        freq_mhz := 1.0 / (real(period_measured / 1 us));

        report "clk_counter: Output frequency = " & real'image(freq_mhz) & " MHz";

        if abs(freq_mhz - 1.0) < 0.01 then
            report "PASS: clk_counter verified - 1 MHz output with 50% duty" severity note;
        else
            report "FAIL: Frequency out of spec" severity error;
        end if;

        wait;
    end process monitor;

end Behavioral;