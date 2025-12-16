-- filepath: c:\Users\Faisal\synchron\logic_phase_detector.vhd
-- =============================================================================
-- File:        logic_phase_detector.vhd
-- Project:     FPGA GPS Time Synchronization
-- Author:      Faisal Wahabu
-- Source:      https://zipcpu.com/dsp/2017/12/14/logic-pll.html
-- Description:
--   Pure-logic phase detector for 1-bit clocks. Compares i_input (GPS PPS)
--   with i_ref (Internal PPS). Outputs 2-bit error: 00=locked, 11=lag (speed up),
--   01=lead (slow down). No multipliers - <20 LUTs.
--
--   Key Logic:
--     • agreed_output: Tracks last "both high/low" state
--     • lead: Internal PPS transitions before GPS PPS?
--     • phase_err: Simple XOR mismatch
--
--   NOTE: This runs at the regenerated clock frequency (1 MHz via i_ce enable)
-- =============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity logic_phase_detector is
    Generic (
        MSB : integer := 31  -- NCO width (matches the 32-bit NCO)
    );
    Port (
        i_clk     : in  STD_LOGIC;  -- System clock (100 MHz)
        i_ce      : in  STD_LOGIC;  -- Clock enable (1 MHz tick)
        i_input   : in  STD_LOGIC;  -- GPS PPS (1 Hz reference)
        i_ref     : in  STD_LOGIC;  -- Internal PPS (1 Hz generated)

        o_err     : out STD_LOGIC_VECTOR(1 downto 0)  -- Error code
    );
end logic_phase_detector;

architecture Behavioral of logic_phase_detector is
    signal agreed_output : STD_LOGIC := '0';  -- Last agreed state (high=1, low=0)
    signal lead          : STD_LOGIC := '0';  -- Internal PPS leads GPS?
    signal phase_err     : STD_LOGIC := '0';  -- Clocks mismatch?
begin
    -- =========================================================================
    -- Track Last Agreed State
    -- =========================================================================
    -- Remembers if both were high or low last time they matched.
    -- Only updates when clock enable is active (at 1 MHz rate)
    process(i_clk)
    begin
        if rising_edge(i_clk) then
            if i_ce = '1' then
                if (i_input = '1' and i_ref = '1') or (i_input = '0' and i_ref = '0') then
                    agreed_output <= i_input;  -- Store agreed state
                end if;
            end if;
        end if;
    end process;

    -- =========================================================================
    -- Lead Detection (Combinational)
    -- =========================================================================
    -- Internal PPS leads if it changes first relative to agreed state.
    -- If last agreed was high ('1'):
    --   - Lead if i_ref falls before i_input (i_ref='0', i_input='1')
    -- If last agreed was low ('0'):
    --   - Lead if i_ref rises before i_input (i_ref='1', i_input='0')
    lead <= (not i_ref and i_input) when agreed_output = '1' else
            (i_ref and not i_input);

    -- =========================================================================
    -- Phase Error (XOR Mismatch) - Combinational
    -- =========================================================================
    phase_err <= i_ref xor i_input;

    -- =========================================================================
    -- 2-Bit Error Output (Registered)
    -- =========================================================================
    -- Encoding: 
    --   00 = locked (signals match)
    --   11 = lag (internal slow, speed up NCO)
    --   01 = lead (internal fast, slow down NCO)
    process(i_clk)
    begin
        if rising_edge(i_clk) then
            if i_ce = '1' then
                if phase_err = '0' then
                    o_err <= "00";  -- Locked
                elsif lead = '1' then
                    o_err <= "11";  -- Lag - internal behind GPS
                else
                    o_err <= "01";  -- Lead - internal ahead of GPS
                end if;
            end if;
        end if;
    end process;
    
end Behavioral;