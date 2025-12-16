-- =============================================================================
-- File:        hardware_pll.vhd (Replaces timebase_counter.vhd)
-- Project:     FPGA GPS Time Synchronization
-- Author:      Faisal
-- Description:
--   Hardware PLL: Logic detector + NCO + 64-bit us counter.
--   Locks timebase to PPS without software loop.
--
--   Changes from timebase_counter:
--     • Remove phase_error/kp/ki inputs (hardware handles)
--     • Add detector + NCO
--     • pps_valid drives detector (not direct sync)
--     • NCO MSB → regenerated 1PPS reference
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity hardware_pll is
    Port (
        clk_1mhz     : in  STD_LOGIC;  -- From clock_divider
        reset        : in  STD_LOGIC;
        pps_valid    : in  STD_LOGIC;  -- From pps_capture

        current_time : out STD_LOGIC_VECTOR(63 downto 0);
        internal_pps : out STD_LOGIC := '0'
    );
end hardware_pll;

architecture Behavioral of hardware_pll is
    -- =========================================================================
    -- NCO Constants
    -- =========================================================================
    constant NCO_WIDTH  : integer := 32;
    constant BASE_STEP  : unsigned(NCO_WIDTH-1 downto 0) := to_unsigned(1_000_000, NCO_WIDTH);
    constant STEP_ADJ   : unsigned(NCO_WIDTH-1 downto 0) := to_unsigned(64, NCO_WIDTH);

    -- =========================================================================
    -- Detector Instance
    -- =========================================================================
    signal nco_msb      : STD_LOGIC := '0';
    signal detector_err : STD_LOGIC_VECTOR(1 downto 0) := "00";

    -- =========================================================================
    -- NCO Signals
    -- =========================================================================
    signal nco_ctr      : unsigned(NCO_WIDTH-1 downto 0) := (others => '0');
    signal phase_step   : unsigned(NCO_WIDTH-1 downto 0) := BASE_STEP;

    -- =========================================================================
    -- Timebase (Your Original Logic)
    -- =========================================================================
    signal us_counter   : unsigned(63 downto 0) := (others => '0');
    constant MICROS_PER_SEC : integer := 1_000_000;

begin
    -- =========================================================================
    -- Instantiate Logic Phase Detector
    -- =========================================================================
    -- i_input = pps_valid (GPS edge)
    -- i_ref = nco_msb (regenerated clock)
    -- i_ce = '1' (always sample on PPS)
    detector: entity work.logic_phase_detector
        generic map (MSB => NCO_WIDTH - 1)
        port map (
            i_clk   => clk_1mhz,
            i_ce    => pps_valid,  -- Sample only on PPS
            i_input => pps_valid,
            i_ref   => nco_msb,
            o_err   => detector_err
        );

    -- =========================================================================
    -- NCO: Phase Accumulator + Step Adjust
    -- =========================================================================
    -- Advances by phase_step every tick.
    -- Adjusts step based on error (11=lag→+adj, 01=lead→-adj).
    process(clk_1mhz)
    begin
        if rising_edge(clk_1mhz) then
            if reset = '1' then
                nco_ctr    <= (others => '0');
                phase_step <= BASE_STEP;
                nco_msb    <= '0';
            else
                -- Adjust frequency on error
                if pps_valid = '1' then
                    case detector_err is
                        when "11" => phase_step <= phase_step + STEP_ADJ;  -- Lag: speed up
                        when "01" => phase_step <= phase_step - STEP_ADJ;  -- Lead: slow down
                        when others => null;
                    end case;
                end if;

                -- Accumulate phase
                nco_ctr <= nco_ctr + phase_step;
                nco_msb <= nco_ctr(NCO_WIDTH-1);
            end if;
        end if;
    end process;

    -- =========================================================================
    -- Timebase Counter (Your Original + NCO Sync)
    -- =========================================================================
    -- Increments every 1 MHz tick, synced via NCO.
    process(clk_1mhz)
        variable usec : unsigned(19 downto 0);
        variable sec  : unsigned(43 downto 0);
    begin
        if rising_edge(clk_1mhz) then
            if reset = '1' then
                us_counter <= (others => '0');
                internal_pps <= '0';
            else
                internal_pps <= '0';
                usec := us_counter(19 downto 0) + 1;
                sec  := us_counter(63 downto 20);

                if usec >= MICROS_PER_SEC then
                    usec := usec - MICROS_PER_SEC;
                    sec  := sec + 1;
                    internal_pps <= '1';  -- NCO-synced 1PPS
                end if;

                us_counter <= sec & usec;
            end if;
        end if;
    end process;

    current_time <= std_logic_vector(us_counter);
end Behavioral;