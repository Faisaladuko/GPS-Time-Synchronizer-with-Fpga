-- filepath: c:\Users\Faisal\synchron\pps_capture.vhd
-- =============================================================================
-- File:        pps_capture.vhd
-- Project:     FPGA-Based GPS Time Synchronization (Artix-7 / Basys 3)
-- Author:      Faisal Wahabu
-- Created:     2025
-- Description:
--   Free-running clock with GPS synchronization. Generates pps_valid every
--   second, synchronized to GPS when available, free-running in holdover.
--
--   Key Features:
--     • Double-flop synchronizer → eliminates metastability
--     • Free-running internal counter (100M cycles = 1 second)
--     • Synchronizes to GPS PPS when available
--     • Continues running in holdover when GPS lost
--     • Holdover flag set when no GPS for >1.1s
--
--   Application:
--     Provides disciplined clock output with seamless holdover.
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pps_capture is
    Port (
        sys_clk   : in  STD_LOGIC;                     -- 100 MHz system clock
        reset     : in  STD_LOGIC;                     -- Active-high synchronous reset
        pps_in    : in  STD_LOGIC;                     -- Raw 1PPS from GPS module
        pps_valid : out STD_LOGIC;                     -- One-cycle pulse every second
        holdover  : out STD_LOGIC                      -- '1' = free-running (no GPS)
    );
end pps_capture;

architecture Behavioral of pps_capture is
    -- =========================================================================
    -- Metastability Synchronizer
    -- =========================================================================
    signal pps_sync1, pps_sync2, pps_prev : STD_LOGIC := '0';

    -- =========================================================================
    -- Free-Running Second Counter
    -- =========================================================================
    -- Counts to 100,000,000 (1 second at 100 MHz)
    signal second_count : unsigned(26 downto 0) := (others => '0');
    constant ONE_SECOND : unsigned(26 downto 0) := to_unsigned(99_999_999, 27);

    -- =========================================================================
    -- GPS Timeout for Holdover Detection
    -- =========================================================================
    signal timeout_count : unsigned(27 downto 0) := (others => '0');
    signal holdover_int  : STD_LOGIC := '1';

    constant TIMEOUT_THRESHOLD : unsigned(27 downto 0) := to_unsigned(110_000_000, 28);
    constant MAX_TIMEOUT       : unsigned(27 downto 0) := to_unsigned(268_435_455, 28);

begin
    -- =========================================================================
    -- Metastability Synchronizer
    -- =========================================================================
    process(sys_clk)
    begin
        if rising_edge(sys_clk) then
            if reset = '1' then
                pps_sync1 <= '0';
                pps_sync2 <= '0';
            else
                pps_sync1 <= pps_in;
                pps_sync2 <= pps_sync1;
            end if;
        end if;
    end process;

    -- =========================================================================
    -- Free-Running Clock with GPS Discipline
    -- =========================================================================
    process(sys_clk)
    begin
        if rising_edge(sys_clk) then
            if reset = '1' then
                pps_prev      <= '0';
                pps_valid     <= '0';
                second_count  <= (others => '0');
                timeout_count <= (others => '0');
                holdover_int  <= '1';

            else
                pps_prev  <= pps_sync2;
                pps_valid <= '0';

                -- Check for GPS PPS rising edge
                if pps_sync2 = '1' and pps_prev = '0' then
                    -- GPS sync: reset second counter and generate pulse
                    pps_valid     <= '1';
                    second_count  <= (others => '0');
                    timeout_count <= (others => '0');
                    holdover_int  <= '0';

                else
                    -- Free-running mode: increment second counter
                    if second_count >= ONE_SECOND then
                        -- Generate pps_valid every second
                        pps_valid    <= '1';
                        second_count <= (others => '0');
                    else
                        second_count <= second_count + 1;
                    end if;

                    -- Increment GPS timeout
                    if timeout_count < MAX_TIMEOUT then
                        timeout_count <= timeout_count + 1;
                    end if;

                    -- Set holdover if no GPS for >1.1s
                    if timeout_count > TIMEOUT_THRESHOLD then
                        holdover_int <= '1';
                    end if;
                end if;
            end if;
        end if;
    end process;

    holdover <= holdover_int;

end Behavioral;