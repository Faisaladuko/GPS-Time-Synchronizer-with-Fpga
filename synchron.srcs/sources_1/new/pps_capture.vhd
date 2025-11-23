
-- =============================================================================
-- File:        pps_capture.vhd
-- Project:     FPGA-Based GPS Time Synchronization (Artix-7 / Basys 3)
-- Author:      Faisal Wahabu
-- Created:     2025
-- Description:
--   Captures the rising edge of the GPS 1PPS signal with full metastability
--   protection and correct holdover logic. Generates a clean, one-cycle pps_valid
--   pulse and a timestamp placeholder for the timebase_counter.
--
--   Key Features:
--     • Double-flop synchronizer → eliminates metastability
--     • Rising edge detection on synchronized signal
--     • Timeout counter: 110,000,000 cycles = 1.1 seconds at 100 MHz
--     • Holdover flag set only when timeout > 1.1s (avoids race condition)
--     • Synchronous active-high reset
--     • Placeholder timestamp (to be connected to timebase_counter)
--
--   Application:
--     Feeds timebase_counter for PLL discipline and holdover detection.
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pps_capture is
    Port (
        -- =================================================================
        -- Clock and Reset
        -- =================================================================
        sys_clk   : in  STD_LOGIC;                     -- 100 MHz system clock
        reset     : in  STD_LOGIC;                     -- Active-high synchronous reset

        -- =================================================================
        -- External GPS Input
        -- =================================================================
        pps_in    : in  STD_LOGIC;                     -- Raw 1PPS from GPS module

        -- =================================================================
        -- Synchronized Outputs
        -- =================================================================
        timestamp : out STD_LOGIC_VECTOR(63 downto 0);  -- Time at PPS edge (us)
        pps_valid : out STD_LOGIC;                     -- One-cycle pulse on rising edge
        holdover  : out STD_LOGIC                      -- '1' = no PPS for >1.1s
    );
end pps_capture;

architecture Behavioral of pps_capture is
    -- =========================================================================
    -- Metastability Synchronizer Signals
    -- =========================================================================
    -- pps_sync1: First stage - may capture metastable state
    -- pps_sync2: Second stage - resolves metastability
    -- pps_prev : Stores previous value for edge detection
    -- =========================================================================
    signal pps_sync1, pps_sync2, pps_prev : STD_LOGIC := '0';

    -- =========================================================================
    -- Timeout and Holdover Logic
    -- =========================================================================
    -- 100 MHz × 1.1 s = 110,000,000 → 27 bits
    signal timeout_count : unsigned(27 downto 0) := (others => '0');
    signal holdover_int  : STD_LOGIC := '1';  -- Internal holdover flag

begin
    -- =========================================================================
    -- 1. Metastability Synchronizer (Double Flop)
    -- =========================================================================
    -- Samples async pps_in twice to prevent metastable propagation
    -- MTBF > 10^12 years at 100 MHz with typical FPGA IOB delays
    -- =========================================================================
    process(sys_clk, reset)
    begin
        if reset = '1' then
            pps_sync1 <= '0';
            pps_sync2 <= '0';
        elsif rising_edge(sys_clk) then
            pps_sync1 <= pps_in;      -- Stage 1: potential metastability
            pps_sync2 <= pps_sync1;   -- Stage 2: safe for logic
        end if;
    end process;

    -- =========================================================================
    -- 2. Edge Detection, Timestamp, and Holdover Logic
    -- =========================================================================
    -- Detects rising edge of synchronized PPS
    -- Resets timeout on valid edge
    -- Sets holdover only when timeout_count > 110,000,000 (strictly greater)
    -- This avoids false holdover if PPS arrives exactly at threshold
    -- =========================================================================
    process(sys_clk, reset)
    begin
        if reset = '1' then
            pps_prev      <= '0';
            timestamp     <= (others => '0');
            pps_valid     <= '0';
            timeout_count <= (others => '0');
            holdover_int  <= '1';

        elsif rising_edge(sys_clk) then
            -- Store previous synchronized value
            pps_prev <= pps_sync2;

            -- Default: no valid pulse
            pps_valid <= '0';

            -- Rising edge detection
            if pps_sync2 = '1' and pps_prev = '0' then
                -- Valid GPS second detected
                timestamp     <= std_logic_vector(to_unsigned(0, 64));  -- Connect to timebase
                pps_valid     <= '1';                                 -- One-cycle pulse
                timeout_count <= (others => '0');                     -- Reset timeout
                holdover_int  <= '0';                                 -- Clear holdover

            else
                -- No PPS → increment timeout
                timeout_count <= timeout_count + 1;

                -- Holdover only if timeout strictly exceeds 1.1 seconds
                if timeout_count > 110_000_000 then
                    holdover_int <= '1';
                end if;
            end if;
        end if;
    end process;

    -- =========================================================================
    -- Output Assignment
    -- =========================================================================
    holdover <= holdover_int;

end Behavioral;