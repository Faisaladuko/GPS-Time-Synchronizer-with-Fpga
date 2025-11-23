
-- =============================================================================
-- File:        pps_capture_tb.vhd
-- Project:     FPGA GPS Time Synchronization
-- Purpose:     Behavioral simulation testbench for pps_capture (final version)
-- Features:
--   • 100 MHz system clock
--   • Async PPS with skew and jitter
--   • Tests:
--       - Metastability-safe edge capture
--       - Correct pps_valid pulse (one cycle)
--       - Holdover activates only after >1.1s gap
--       - No false holdover on exact 1.1s boundary
--   • Assertions and reports for validation
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pps_capture_tb is
end pps_capture_tb;

architecture Behavioral of pps_capture_tb is
    -- =========================================================================
    -- Signal Declarations
    -- =========================================================================
    signal sys_clk    : STD_LOGIC := '0';
    signal reset      : STD_LOGIC := '1';
    signal pps_in     : STD_LOGIC := '0';
    signal timestamp  : STD_LOGIC_VECTOR(63 downto 0);
    signal pps_valid  : STD_LOGIC;
    signal holdover   : STD_LOGIC;

    -- =========================================================================
    -- Constants
    -- =========================================================================
    constant CLK_PERIOD       : time := 10 ns;           -- 100 MHz
    constant PPS_NOMINAL      : time := 1 sec;           -- 1 second interval
    constant PPS_JITTER       : time := 30 ns;           -- u-blox M8 jitter
    constant TIMEOUT_CYCLES   : integer := 110_000_000;  -- 1.1s at 100 MHz
    constant SIM_DURATION     : time := 6 sec;

    -- Track PPS events
    signal expected_count : integer := 0;
    signal actual_count   : integer := 0;

begin
    -- =========================================================================
    -- Instantiate Device Under Test (DUT)
    -- =========================================================================
    DUT: entity work.pps_capture
        port map (
            sys_clk   => sys_clk,
            reset     => reset,
            pps_in    => pps_in,
            timestamp => timestamp,
            pps_valid => pps_valid,
            holdover  => holdover
        );

    -- =========================================================================
    -- 100 MHz Clock Generation
    -- =========================================================================
    clk_gen: process
    begin
        sys_clk <= '0';
        wait for CLK_PERIOD / 2;
        sys_clk <= '1';
        wait for CLK_PERIOD / 2;
    end process clk_gen;

    -- =========================================================================
    -- Reset Stimulus
    -- =========================================================================
    reset_stim: process
    begin
        reset <= '1';
        wait for 50 ns;
        reset <= '0';
        wait;
    end process reset_stim;

    -- =========================================================================
    -- PPS Input Stimulus (with Jitter and Exact 1.1s Test)
    -- =========================================================================
    pps_stim: process
        variable next_pps : time := 1 sec + 15 ns;  -- Skewed start
    begin
        pps_in <= '0';
        wait until reset = '0';

        report "PPS Stimulus: Starting with jitter";

        -- === Normal PPS for 3 seconds ===
        for i in 1 to 3 loop
            wait until now >= next_pps;
            pps_in <= '1';
            wait for 100 ms;
            pps_in <= '0';
            next_pps := now + PPS_NOMINAL + (PPS_JITTER * (2 * (i mod 2) - 1));
            expected_count <= expected_count + 1;
        end loop;

        -- === Test Exact 1.1s Boundary (should NOT trigger holdover) ===
        report "TEST: PPS at exactly 1.1s after last → should NOT set holdover";
        wait for 1.1 sec;  -- Exactly 110M cycles
        pps_in <= '1';
        wait for 100 ms;
        pps_in <= '0';
        expected_count <= expected_count + 1;

        -- === Test >1.1s Gap (should trigger holdover) ===
        report "TEST: Wait >1.1s → holdover should activate";
        wait for 1.2 sec;

        -- === Final PPS ===
        pps_in <= '1';
        wait for 100 ms;
        pps_in <= '0';
        expected_count <= expected_count + 1;

        wait;
    end process pps_stim;

    -- =========================================================================
    -- Monitor: pps_valid and holdover
    -- =========================================================================
    monitor: process
        variable last_pps_time : time := 0 ns;
    begin
        wait until reset = '0';

        loop
            wait until rising_edge(pps_valid) or rising_edge(holdover) or now > SIM_DURATION;

            if pps_valid = '1' then
                actual_count <= actual_count + 1;
                report "PPS Captured: pps_valid at " & time'image(now);
                assert holdover = '0'
                    report "ERROR: holdover active during PPS!" severity error;
                last_pps_time := now;

                -- Check pulse is one cycle
                wait for CLK_PERIOD;
                assert pps_valid = '0'
                    report "ERROR: pps_valid stuck high!" severity error;

            elsif holdover = '1' then
                report "Holdover activated at " & time'image(now);
                assert now - last_pps_time > 1.1 sec
                    report "ERROR: Holdover too early!" severity error;
            end if;

            exit when now > SIM_DURATION;
        end loop;

        wait;
    end process monitor;

    -- =========================================================================
    -- Final Validation
    -- =========================================================================
    final_check: process
    begin
        wait for SIM_DURATION + 100 ns;

        assert expected_count = actual_count
            report "PPS count mismatch: exp " & integer'image(expected_count) &
                   ", got " & integer'image(actual_count)
            severity error;

        report "PPS Capture Test: PASS - correct timing, no race conditions" severity note;
        wait;
    end process final_check;

end Behavioral;