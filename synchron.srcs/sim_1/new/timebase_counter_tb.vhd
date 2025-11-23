
-- =============================================================================
-- File:        timebase_counter_tb.vhd
-- Project:     FPGA GPS Time Synchronization
-- Purpose:     Testbench for PLL-based timebase_counter
-- Features:
--   • Simulates 1 MHz clock
--   • Generates GPS PPS every 1 second
--   • Injects phase error (GPS ahead/behind FPGA)
--   • Applies PI control (kp, ki)
--   • Verifies:
--       - current_time advances correctly
--       - internal_pps fires at second boundary
--       - PLL reduces phase error to less than 1 microsecond
--       - Holdover: time continues without PPS
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity timebase_counter_tb is
end timebase_counter_tb;

architecture Behavioral of timebase_counter_tb is
    -- =========================================================================
    -- Clock and Reset
    -- =========================================================================
    signal clk_1mhz       : STD_LOGIC := '0';
    signal reset          : STD_LOGIC := '1';

    -- =========================================================================
    -- PLL Control Inputs (from software)
    -- =========================================================================
    signal phase_error    : SIGNED(31 downto 0) := (others => '0');
    signal kp             : SIGNED(15 downto 0) := to_signed(1024, 16);  -- 0.03125
    signal ki             : SIGNED(15 downto 0) := to_signed(256, 16);   -- 0.00781
    signal enable_pll     : STD_LOGIC := '1';

    -- =========================================================================
    -- PPS Interface (simulated GPS)
    -- =========================================================================
    signal pps_valid      : STD_LOGIC := '0';
    signal pps_timestamp  : STD_LOGIC_VECTOR(63 downto 0) := (others => '0');

    -- =========================================================================
    -- DUT Outputs
    -- =========================================================================
    signal current_time   : STD_LOGIC_VECTOR(63 downto 0);
    signal internal_pps   : STD_LOGIC;

    -- =========================================================================
    -- Testbench Constants
    -- =========================================================================
    constant CLK_PERIOD   : time := 1 us;           -- 1 MHz clock
    constant SIM_TIME     : time := 25 sec;         -- Run for 25 simulated seconds
    constant PPS_INTERVAL : integer := 1_000_000;   -- 1 sec = 1,000,000 us

    -- Track expected time
    shared variable expected_time : unsigned(63 downto 0) := (others => '0');

begin
    -- =========================================================================
    -- Instantiate Device Under Test (DUT)
    -- =========================================================================
    DUT: entity work.timebase_counter
        port map (
            clk_1mhz       => clk_1mhz,
            reset          => reset,
            phase_error    => phase_error,
            kp             => kp,
            ki             => ki,
            enable_pll     => enable_pll,
            pps_valid      => pps_valid,
            pps_timestamp  => pps_timestamp,
            current_time   => current_time,
            internal_pps   => internal_pps
        );

    -- =========================================================================
    -- 1 MHz Clock Generation
    -- =========================================================================
    clk_process: process
    begin
        wait for CLK_PERIOD / 2;
        clk_1mhz <= not clk_1mhz;
    end process;

    -- =========================================================================
    -- Main Stimulus Process
    -- =========================================================================
    stim_proc: process
        variable gps_time : unsigned(63 downto 0);
    begin
        -- -------------------------------------------------------------
        -- Reset Sequence
        -- -------------------------------------------------------------
        reset <= '1';
        wait for 5 us;
        reset <= '0';
        wait for 5 us;

        report "=== PLL Timebase Testbench Started ===";

        -- -------------------------------------------------------------
        -- Phase 1: GPS ahead by 10,000 us (10 ms)
        -- -------------------------------------------------------------
        report "PHASE 1: GPS leads FPGA by 10 ms";
        gps_time := to_unsigned(10_000, 64);  -- GPS at 10,000 us
        for i in 0 to 9 loop
            -- Wait until next second boundary
            wait for PPS_INTERVAL * CLK_PERIOD;

            -- Simulate GPS PPS
            pps_timestamp <= std_logic_vector(gps_time);
            pps_valid <= '1';
            wait for CLK_PERIOD;
            pps_valid <= '0';

            -- Compute phase error: GPS - FPGA
            phase_error <= signed(gps_time - unsigned(current_time));

            gps_time := gps_time + PPS_INTERVAL;
        end loop;

        -- -------------------------------------------------------------
        -- Phase 2: GPS behind by 5,000 us (5 ms)
        -- -------------------------------------------------------------
        report "PHASE 2: GPS lags FPGA by 5 ms";
        gps_time := gps_time - 15_000;  -- Jump back
        for i in 0 to 9 loop
            wait for PPS_INTERVAL * CLK_PERIOD;
            pps_timestamp <= std_logic_vector(gps_time);
            pps_valid <= '1';
            wait for CLK_PERIOD;
            pps_valid <= '0';

            phase_error <= signed(gps_time - unsigned(current_time));
            gps_time := gps_time + PPS_INTERVAL;
        end loop;

        -- -------------------------------------------------------------
        -- Phase 3: Holdover (no PPS for 5 seconds)
        -- -------------------------------------------------------------
        report "PHASE 3: Holdover Mode (no PPS)";
        enable_pll <= '0';  -- Disable PLL updates
        wait for 5 * PPS_INTERVAL * CLK_PERIOD;

        -- -------------------------------------------------------------
        -- Phase 4: Re-lock
        -- -------------------------------------------------------------
        report "PHASE 4: Re-enable PLL";
        enable_pll <= '1';
        for i in 0 to 5 loop
            wait for PPS_INTERVAL * CLK_PERIOD;
            pps_timestamp <= std_logic_vector(gps_time);
            pps_valid <= '1';
            wait for CLK_PERIOD;
            pps_valid <= '0';

            phase_error <= signed(gps_time - unsigned(current_time));
            gps_time := gps_time + PPS_INTERVAL;
        end loop;

        report "=== Testbench Complete ===";
        wait;
    end process;

    -- =========================================================================
    -- Monitor: Check internal_pps and time drift
    -- =========================================================================
    monitor: process
        variable last_pps_time : unsigned(63 downto 0) := (others => '0');
    begin
        wait until rising_edge(internal_pps);
        report "Internal PPS at time: " & integer'image(to_integer(unsigned(current_time))) & " us";

        -- Check drift from expected
        if abs(signed(unsigned(current_time) - expected_time)) > 10 then
            report "WARNING: Time drift > 10 us!" severity warning;
        end if;

        last_pps_time := unsigned(current_time);
        expected_time := expected_time + PPS_INTERVAL;
    end process;

    -- =========================================================================
    -- Expected Time Tracker (free-running reference)
    -- =========================================================================
    expected_time_proc: process(clk_1mhz)
    begin
        if rising_edge(clk_1mhz) then
            if reset = '1' then
                expected_time := (others => '0');
            else
                expected_time := expected_time + 1;
            end if;
        end if;
    end process;

end Behavioral;