-- filepath: c:\Users\Faisal\synchron\hardware_pll.vhd
-- =============================================================================
-- CORRECTED hardware_pll.vhd
-- Hardware PLL with NCO + Phase Detector + 64-bit Microsecond Timebase
-- Based on: https://zipcpu.com/dsp/2017/12/14/logic-pll.html
-- Author: Faisal Wahabu
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity hardware_pll is
    Port (
        sys_clk      : in  STD_LOGIC;                -- 100 MHz input clock
        reset        : in  STD_LOGIC;
        pps_valid    : in  STD_LOGIC;                -- GPS PPS edge
        current_time : out STD_LOGIC_VECTOR(63 downto 0); -- microsecond counter
        internal_pps : out STD_LOGIC;                -- 1 Hz internal PPS
        nco_msb      : out STD_LOGIC;                -- raw NCO MSB for debugging
        phase_error  : out STD_LOGIC_VECTOR(31 downto 0); -- Phase error output
        nco_frequency: out STD_LOGIC_VECTOR(31 downto 0)  -- Current NCO frequency
    );
end hardware_pll;

architecture Behavioral of hardware_pll is

    -------------------------------------------------------------------------
    -- NCO parameters
    -------------------------------------------------------------------------
    constant NCO_WIDTH : integer := 32;

    -- BASE_STEP = round(2^32 * 1 MHz / 100 MHz)
    constant BASE_STEP : unsigned(NCO_WIDTH-1 downto 0) :=
        to_unsigned(42_949_672, NCO_WIDTH);

    -- STEP adjustment per PPS error
    constant STEP_ADJ  : unsigned(NCO_WIDTH-1 downto 0) :=
        to_unsigned(64, NCO_WIDTH);

    constant MICROS_PER_SEC : integer := 1_000_000;

    -------------------------------------------------------------------------
    -- Signals
    -------------------------------------------------------------------------
    signal nco_ctr     : unsigned(NCO_WIDTH-1 downto 0) := (others => '0');
    signal nco_msb_reg : STD_LOGIC := '0';
    signal phase_step  : unsigned(NCO_WIDTH-1 downto 0) := BASE_STEP;

    signal detector_err   : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal detector_err_d : STD_LOGIC_VECTOR(1 downto 0) := "00";

    signal us_counter       : unsigned(63 downto 0) := (others => '0');
    signal us_local         : unsigned(19 downto 0) := (others => '0'); -- 0-999999
    signal nco_msb_d        : STD_LOGIC := '0';
    signal nco_tick         : STD_LOGIC := '0';
    signal internal_pps_reg : STD_LOGIC := '0';
    signal clk_1mhz_en      : STD_LOGIC := '0';
    
    signal phase_error_reg  : signed(31 downto 0) := (others => '0');

begin

    -------------------------------------------------------------------------
    -- Phase Detector - Compares GPS PPS (1 Hz) vs Internal PPS (1 Hz)
    -- Runs at 1 MHz rate (clk_1mhz_en)
    -------------------------------------------------------------------------
    detector: entity work.logic_phase_detector
        generic map (MSB => NCO_WIDTH - 1)
        port map (
            i_clk   => sys_clk,
            i_ce    => clk_1mhz_en,      -- Enable at 1 MHz rate
            i_input => pps_valid,        -- GPS PPS (1 Hz)
            i_ref   => internal_pps_reg, -- Internal PPS (1 Hz)
            o_err   => detector_err
        );

    -------------------------------------------------------------------------
    -- NCO - runs at 100 MHz, generates 1 MHz tick
    -------------------------------------------------------------------------
    process(sys_clk)
    begin
        if rising_edge(sys_clk) then
            if reset = '1' then
                nco_ctr        <= (others => '0');
                nco_msb_reg    <= '0';
                nco_msb_d      <= '0';
                nco_tick       <= '0';
                clk_1mhz_en    <= '0';
                phase_step     <= BASE_STEP;
                detector_err_d <= "00";

            else
                -- Generate 1 MHz tick from NCO MSB edge
                nco_msb_d   <= nco_msb_reg;
                nco_tick    <= (not nco_msb_d) and nco_msb_reg; -- rising edge
                clk_1mhz_en <= nco_tick;  -- Use as 1 MHz clock enable
                
                -- Delay detector error by 1 cycle
                detector_err_d <= detector_err;
                
                -- Adjust phase_step on GPS PPS edge using delayed error
                if pps_valid = '1' then
                    case detector_err_d is
                        when "11" => phase_step <= phase_step + STEP_ADJ; -- NCO slow
                        when "01" => phase_step <= phase_step - STEP_ADJ; -- NCO fast
                        when others => null;
                    end case;
                end if;

                -- Main NCO accumulator
                nco_ctr     <= nco_ctr + phase_step;
                nco_msb_reg <= nco_ctr(NCO_WIDTH-1);

            end if;
        end if;
    end process;

    -------------------------------------------------------------------------
    -- 64-bit MICROSECOND timebase + Internal PPS generation
    -- NOW CORRECTLY COUNTS MICROSECONDS (increments at 1MHz rate)
    -------------------------------------------------------------------------
    process(sys_clk)
    begin
        if rising_edge(sys_clk) then
            if reset = '1' then
                us_counter       <= (others => '0');
                us_local         <= (others => '0');
                internal_pps_reg <= '0';
                phase_error_reg  <= (others => '0');

            else
                internal_pps_reg <= '0';
                
                -- Only increment on 1MHz tick (from NCO)
                if clk_1mhz_en = '1' then
                    -- Increment microsecond counter
                    us_counter <= us_counter + 1;
                    
                    -- Local counter for PPS generation (0-999999)
                    if us_local = MICROS_PER_SEC - 1 then
                        us_local <= (others => '0');
                        internal_pps_reg <= '1';
                        
                        -- Calculate phase error when PPS arrives
                        -- Error = how far we are from 0 microseconds
                        --phase_error_reg <= (others => '0'); -- Should be 0 at PPS edge
                    else
                        us_local <= us_local + 1;
                    end if;
                end if;
                                    -- Capture phase error when GPS PPS arrives
                if pps_valid = '1' then
                    -- Error = current microsecond position
                    -- Positive = we're ahead, negative = we're behind
                    phase_error_reg <= signed(resize(us_local, 32));
                end if;
            end if;
        end if;
    end process;

    -------------------------------------------------------------------------
    -- Outputs
    -------------------------------------------------------------------------
    current_time  <= std_logic_vector(us_counter);
    internal_pps  <= internal_pps_reg;
    nco_msb       <= nco_msb_reg;
    phase_error   <= std_logic_vector(phase_error_reg);
    nco_frequency <= std_logic_vector(phase_step);

end Behavioral;