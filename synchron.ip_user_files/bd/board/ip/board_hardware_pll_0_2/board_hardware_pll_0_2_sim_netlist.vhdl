-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
-- Date        : Sat Dec 13 23:54:58 2025
-- Host        : DESKTOP-44QBMCF running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/Faisal/synchron/synchron.gen/sources_1/bd/board/ip/board_hardware_pll_0_2/board_hardware_pll_0_2_sim_netlist.vhdl
-- Design      : board_hardware_pll_0_2
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity board_hardware_pll_0_2_logic_phase_detector is
  port (
    D : out STD_LOGIC_VECTOR ( 1 downto 0 );
    sys_clk : in STD_LOGIC;
    clk_1mhz_en : in STD_LOGIC;
    pps_valid : in STD_LOGIC;
    internal_pps : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of board_hardware_pll_0_2_logic_phase_detector : entity is "logic_phase_detector";
end board_hardware_pll_0_2_logic_phase_detector;

architecture STRUCTURE of board_hardware_pll_0_2_logic_phase_detector is
  signal \^d\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal agreed_output_i_1_n_0 : STD_LOGIC;
  signal agreed_output_reg_n_0 : STD_LOGIC;
  signal \o_err[0]_i_1_n_0\ : STD_LOGIC;
  signal \o_err[1]_i_1_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of agreed_output_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \o_err[1]_i_1\ : label is "soft_lutpair0";
begin
  D(1 downto 0) <= \^d\(1 downto 0);
agreed_output_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FD80"
    )
        port map (
      I0 => clk_1mhz_en,
      I1 => pps_valid,
      I2 => internal_pps,
      I3 => agreed_output_reg_n_0,
      O => agreed_output_i_1_n_0
    );
agreed_output_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => agreed_output_i_1_n_0,
      Q => agreed_output_reg_n_0,
      R => '0'
    );
\o_err[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6F60"
    )
        port map (
      I0 => internal_pps,
      I1 => pps_valid,
      I2 => clk_1mhz_en,
      I3 => \^d\(0),
      O => \o_err[0]_i_1_n_0\
    );
\o_err[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"24FF2400"
    )
        port map (
      I0 => agreed_output_reg_n_0,
      I1 => internal_pps,
      I2 => pps_valid,
      I3 => clk_1mhz_en,
      I4 => \^d\(1),
      O => \o_err[1]_i_1_n_0\
    );
\o_err_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk,
      CE => '1',
      D => \o_err[0]_i_1_n_0\,
      Q => \^d\(0),
      R => '0'
    );
\o_err_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => sys_clk,
      CE => '1',
      D => \o_err[1]_i_1_n_0\,
      Q => \^d\(1),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity board_hardware_pll_0_2_hardware_pll is
  port (
    nco_frequency : out STD_LOGIC_VECTOR ( 25 downto 0 );
    internal_pps : out STD_LOGIC;
    nco_msb : out STD_LOGIC;
    phase_error : out STD_LOGIC_VECTOR ( 19 downto 0 );
    current_time : out STD_LOGIC_VECTOR ( 63 downto 0 );
    reset : in STD_LOGIC;
    sys_clk : in STD_LOGIC;
    pps_valid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of board_hardware_pll_0_2_hardware_pll : entity is "hardware_pll";
end board_hardware_pll_0_2_hardware_pll;

architecture STRUCTURE of board_hardware_pll_0_2_hardware_pll is
  signal clk_1mhz_en : STD_LOGIC;
  signal \^current_time\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal data0 : STD_LOGIC_VECTOR ( 19 downto 1 );
  signal detector_err_d : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \detector_err_d_reg_n_0_[1]\ : STD_LOGIC;
  signal detector_n_0 : STD_LOGIC;
  signal detector_n_1 : STD_LOGIC;
  signal \in\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \^internal_pps\ : STD_LOGIC;
  signal internal_pps_reg0_out : STD_LOGIC;
  signal internal_pps_reg_i_2_n_0 : STD_LOGIC;
  signal internal_pps_reg_i_3_n_0 : STD_LOGIC;
  signal \nco_ctr[12]_i_2_n_0\ : STD_LOGIC;
  signal \nco_ctr[12]_i_3_n_0\ : STD_LOGIC;
  signal \nco_ctr[12]_i_4_n_0\ : STD_LOGIC;
  signal \nco_ctr[12]_i_5_n_0\ : STD_LOGIC;
  signal \nco_ctr[16]_i_2_n_0\ : STD_LOGIC;
  signal \nco_ctr[16]_i_3_n_0\ : STD_LOGIC;
  signal \nco_ctr[16]_i_4_n_0\ : STD_LOGIC;
  signal \nco_ctr[16]_i_5_n_0\ : STD_LOGIC;
  signal \nco_ctr[20]_i_2_n_0\ : STD_LOGIC;
  signal \nco_ctr[20]_i_3_n_0\ : STD_LOGIC;
  signal \nco_ctr[20]_i_4_n_0\ : STD_LOGIC;
  signal \nco_ctr[20]_i_5_n_0\ : STD_LOGIC;
  signal \nco_ctr[24]_i_2_n_0\ : STD_LOGIC;
  signal \nco_ctr[24]_i_3_n_0\ : STD_LOGIC;
  signal \nco_ctr[24]_i_4_n_0\ : STD_LOGIC;
  signal \nco_ctr[24]_i_5_n_0\ : STD_LOGIC;
  signal \nco_ctr[28]_i_2_n_0\ : STD_LOGIC;
  signal \nco_ctr[28]_i_3_n_0\ : STD_LOGIC;
  signal \nco_ctr[28]_i_4_n_0\ : STD_LOGIC;
  signal \nco_ctr[28]_i_5_n_0\ : STD_LOGIC;
  signal \nco_ctr[3]_i_1_n_0\ : STD_LOGIC;
  signal \nco_ctr[4]_i_2_n_0\ : STD_LOGIC;
  signal \nco_ctr[4]_i_3_n_0\ : STD_LOGIC;
  signal \nco_ctr[4]_i_4_n_0\ : STD_LOGIC;
  signal \nco_ctr[8]_i_2_n_0\ : STD_LOGIC;
  signal \nco_ctr[8]_i_3_n_0\ : STD_LOGIC;
  signal \nco_ctr[8]_i_4_n_0\ : STD_LOGIC;
  signal \nco_ctr[8]_i_5_n_0\ : STD_LOGIC;
  signal \nco_ctr_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \nco_ctr_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \nco_ctr_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \nco_ctr_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \nco_ctr_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \nco_ctr_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \nco_ctr_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \nco_ctr_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \nco_ctr_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \nco_ctr_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \nco_ctr_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \nco_ctr_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \nco_ctr_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \nco_ctr_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \nco_ctr_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \nco_ctr_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \nco_ctr_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \nco_ctr_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \nco_ctr_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \nco_ctr_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \nco_ctr_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \nco_ctr_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \nco_ctr_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \nco_ctr_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \nco_ctr_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \nco_ctr_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \nco_ctr_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \nco_ctr_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \nco_ctr_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \nco_ctr_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \nco_ctr_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \nco_ctr_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \nco_ctr_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \nco_ctr_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \nco_ctr_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \nco_ctr_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \nco_ctr_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \nco_ctr_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \nco_ctr_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \nco_ctr_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \nco_ctr_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \nco_ctr_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \nco_ctr_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \nco_ctr_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \nco_ctr_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \nco_ctr_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \nco_ctr_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \nco_ctr_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \nco_ctr_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \nco_ctr_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \nco_ctr_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \nco_ctr_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \nco_ctr_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \nco_ctr_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \nco_ctr_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[10]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[11]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[12]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[13]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[14]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[15]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[16]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[17]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[18]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[19]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[20]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[21]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[22]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[23]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[24]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[25]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[26]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[27]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[28]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[29]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[30]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[3]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[4]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[5]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[6]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[7]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[8]\ : STD_LOGIC;
  signal \nco_ctr_reg_n_0_[9]\ : STD_LOGIC;
  signal \^nco_frequency\ : STD_LOGIC_VECTOR ( 25 downto 0 );
  signal \^nco_msb\ : STD_LOGIC;
  signal nco_msb_d : STD_LOGIC;
  signal nco_tick : STD_LOGIC;
  signal nco_tick0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal phase_error_reg : STD_LOGIC;
  signal \phase_error_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal phase_step : STD_LOGIC;
  signal \phase_step[13]_i_2_n_0\ : STD_LOGIC;
  signal \phase_step[13]_i_3_n_0\ : STD_LOGIC;
  signal \phase_step[13]_i_4_n_0\ : STD_LOGIC;
  signal \phase_step[13]_i_5_n_0\ : STD_LOGIC;
  signal \phase_step[13]_i_6_n_0\ : STD_LOGIC;
  signal \phase_step[13]_i_7_n_0\ : STD_LOGIC;
  signal \phase_step[13]_i_8_n_0\ : STD_LOGIC;
  signal \phase_step[13]_i_9_n_0\ : STD_LOGIC;
  signal \phase_step[17]_i_2_n_0\ : STD_LOGIC;
  signal \phase_step[17]_i_3_n_0\ : STD_LOGIC;
  signal \phase_step[17]_i_4_n_0\ : STD_LOGIC;
  signal \phase_step[17]_i_5_n_0\ : STD_LOGIC;
  signal \phase_step[17]_i_6_n_0\ : STD_LOGIC;
  signal \phase_step[17]_i_7_n_0\ : STD_LOGIC;
  signal \phase_step[17]_i_8_n_0\ : STD_LOGIC;
  signal \phase_step[17]_i_9_n_0\ : STD_LOGIC;
  signal \phase_step[21]_i_2_n_0\ : STD_LOGIC;
  signal \phase_step[21]_i_3_n_0\ : STD_LOGIC;
  signal \phase_step[21]_i_4_n_0\ : STD_LOGIC;
  signal \phase_step[21]_i_5_n_0\ : STD_LOGIC;
  signal \phase_step[21]_i_6_n_0\ : STD_LOGIC;
  signal \phase_step[21]_i_7_n_0\ : STD_LOGIC;
  signal \phase_step[21]_i_8_n_0\ : STD_LOGIC;
  signal \phase_step[21]_i_9_n_0\ : STD_LOGIC;
  signal \phase_step[25]_i_2_n_0\ : STD_LOGIC;
  signal \phase_step[25]_i_3_n_0\ : STD_LOGIC;
  signal \phase_step[25]_i_4_n_0\ : STD_LOGIC;
  signal \phase_step[25]_i_5_n_0\ : STD_LOGIC;
  signal \phase_step[25]_i_6_n_0\ : STD_LOGIC;
  signal \phase_step[25]_i_7_n_0\ : STD_LOGIC;
  signal \phase_step[25]_i_8_n_0\ : STD_LOGIC;
  signal \phase_step[25]_i_9_n_0\ : STD_LOGIC;
  signal \phase_step[29]_i_2_n_0\ : STD_LOGIC;
  signal \phase_step[29]_i_3_n_0\ : STD_LOGIC;
  signal \phase_step[29]_i_4_n_0\ : STD_LOGIC;
  signal \phase_step[29]_i_5_n_0\ : STD_LOGIC;
  signal \phase_step[29]_i_6_n_0\ : STD_LOGIC;
  signal \phase_step[29]_i_7_n_0\ : STD_LOGIC;
  signal \phase_step[29]_i_8_n_0\ : STD_LOGIC;
  signal \phase_step[29]_i_9_n_0\ : STD_LOGIC;
  signal \phase_step[31]_i_4_n_0\ : STD_LOGIC;
  signal \phase_step[31]_i_5_n_0\ : STD_LOGIC;
  signal \phase_step[9]_i_2_n_0\ : STD_LOGIC;
  signal \phase_step[9]_i_3_n_0\ : STD_LOGIC;
  signal \phase_step[9]_i_4_n_0\ : STD_LOGIC;
  signal \phase_step[9]_i_5_n_0\ : STD_LOGIC;
  signal \phase_step[9]_i_6_n_0\ : STD_LOGIC;
  signal \phase_step[9]_i_7_n_0\ : STD_LOGIC;
  signal \phase_step[9]_i_8_n_0\ : STD_LOGIC;
  signal \phase_step_reg[13]_i_1_n_0\ : STD_LOGIC;
  signal \phase_step_reg[13]_i_1_n_1\ : STD_LOGIC;
  signal \phase_step_reg[13]_i_1_n_2\ : STD_LOGIC;
  signal \phase_step_reg[13]_i_1_n_3\ : STD_LOGIC;
  signal \phase_step_reg[13]_i_1_n_4\ : STD_LOGIC;
  signal \phase_step_reg[13]_i_1_n_5\ : STD_LOGIC;
  signal \phase_step_reg[13]_i_1_n_6\ : STD_LOGIC;
  signal \phase_step_reg[13]_i_1_n_7\ : STD_LOGIC;
  signal \phase_step_reg[17]_i_1_n_0\ : STD_LOGIC;
  signal \phase_step_reg[17]_i_1_n_1\ : STD_LOGIC;
  signal \phase_step_reg[17]_i_1_n_2\ : STD_LOGIC;
  signal \phase_step_reg[17]_i_1_n_3\ : STD_LOGIC;
  signal \phase_step_reg[17]_i_1_n_4\ : STD_LOGIC;
  signal \phase_step_reg[17]_i_1_n_5\ : STD_LOGIC;
  signal \phase_step_reg[17]_i_1_n_6\ : STD_LOGIC;
  signal \phase_step_reg[17]_i_1_n_7\ : STD_LOGIC;
  signal \phase_step_reg[21]_i_1_n_0\ : STD_LOGIC;
  signal \phase_step_reg[21]_i_1_n_1\ : STD_LOGIC;
  signal \phase_step_reg[21]_i_1_n_2\ : STD_LOGIC;
  signal \phase_step_reg[21]_i_1_n_3\ : STD_LOGIC;
  signal \phase_step_reg[21]_i_1_n_4\ : STD_LOGIC;
  signal \phase_step_reg[21]_i_1_n_5\ : STD_LOGIC;
  signal \phase_step_reg[21]_i_1_n_6\ : STD_LOGIC;
  signal \phase_step_reg[21]_i_1_n_7\ : STD_LOGIC;
  signal \phase_step_reg[25]_i_1_n_0\ : STD_LOGIC;
  signal \phase_step_reg[25]_i_1_n_1\ : STD_LOGIC;
  signal \phase_step_reg[25]_i_1_n_2\ : STD_LOGIC;
  signal \phase_step_reg[25]_i_1_n_3\ : STD_LOGIC;
  signal \phase_step_reg[25]_i_1_n_4\ : STD_LOGIC;
  signal \phase_step_reg[25]_i_1_n_5\ : STD_LOGIC;
  signal \phase_step_reg[25]_i_1_n_6\ : STD_LOGIC;
  signal \phase_step_reg[25]_i_1_n_7\ : STD_LOGIC;
  signal \phase_step_reg[29]_i_1_n_0\ : STD_LOGIC;
  signal \phase_step_reg[29]_i_1_n_1\ : STD_LOGIC;
  signal \phase_step_reg[29]_i_1_n_2\ : STD_LOGIC;
  signal \phase_step_reg[29]_i_1_n_3\ : STD_LOGIC;
  signal \phase_step_reg[29]_i_1_n_4\ : STD_LOGIC;
  signal \phase_step_reg[29]_i_1_n_5\ : STD_LOGIC;
  signal \phase_step_reg[29]_i_1_n_6\ : STD_LOGIC;
  signal \phase_step_reg[29]_i_1_n_7\ : STD_LOGIC;
  signal \phase_step_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \phase_step_reg[31]_i_2_n_6\ : STD_LOGIC;
  signal \phase_step_reg[31]_i_2_n_7\ : STD_LOGIC;
  signal \phase_step_reg[9]_i_1_n_0\ : STD_LOGIC;
  signal \phase_step_reg[9]_i_1_n_1\ : STD_LOGIC;
  signal \phase_step_reg[9]_i_1_n_2\ : STD_LOGIC;
  signal \phase_step_reg[9]_i_1_n_3\ : STD_LOGIC;
  signal \phase_step_reg[9]_i_1_n_4\ : STD_LOGIC;
  signal \phase_step_reg[9]_i_1_n_5\ : STD_LOGIC;
  signal \phase_step_reg[9]_i_1_n_6\ : STD_LOGIC;
  signal \phase_step_reg[9]_i_1_n_7\ : STD_LOGIC;
  signal \plusOp_carry__0_n_0\ : STD_LOGIC;
  signal \plusOp_carry__0_n_1\ : STD_LOGIC;
  signal \plusOp_carry__0_n_2\ : STD_LOGIC;
  signal \plusOp_carry__0_n_3\ : STD_LOGIC;
  signal \plusOp_carry__1_n_0\ : STD_LOGIC;
  signal \plusOp_carry__1_n_1\ : STD_LOGIC;
  signal \plusOp_carry__1_n_2\ : STD_LOGIC;
  signal \plusOp_carry__1_n_3\ : STD_LOGIC;
  signal \plusOp_carry__2_n_0\ : STD_LOGIC;
  signal \plusOp_carry__2_n_1\ : STD_LOGIC;
  signal \plusOp_carry__2_n_2\ : STD_LOGIC;
  signal \plusOp_carry__2_n_3\ : STD_LOGIC;
  signal \plusOp_carry__3_n_2\ : STD_LOGIC;
  signal \plusOp_carry__3_n_3\ : STD_LOGIC;
  signal plusOp_carry_n_0 : STD_LOGIC;
  signal plusOp_carry_n_1 : STD_LOGIC;
  signal plusOp_carry_n_2 : STD_LOGIC;
  signal plusOp_carry_n_3 : STD_LOGIC;
  signal \us_counter[3]_i_2_n_0\ : STD_LOGIC;
  signal \us_counter_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[11]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[11]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[11]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[11]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[19]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[19]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[19]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[19]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[19]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[19]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[19]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[23]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[23]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[23]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[23]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[27]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[27]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[27]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[27]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[27]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[27]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[27]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[27]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[31]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[31]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[31]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[31]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[31]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[31]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[31]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[31]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[35]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[35]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[35]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[35]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[35]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[35]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[35]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[35]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[39]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[39]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[39]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[39]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[39]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[39]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[39]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[39]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[43]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[43]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[43]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[43]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[43]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[43]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[43]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[43]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[47]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[47]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[47]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[47]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[47]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[47]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[47]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[47]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[51]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[51]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[51]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[51]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[51]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[51]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[51]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[51]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[55]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[55]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[55]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[55]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[55]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[55]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[55]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[55]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[59]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[59]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[59]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[59]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[59]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[59]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[59]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[59]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[63]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[63]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[63]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[63]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[63]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[63]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[63]_i_1_n_7\ : STD_LOGIC;
  signal \us_counter_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \us_counter_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \us_counter_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \us_counter_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \us_counter_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \us_counter_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \us_counter_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \us_counter_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal us_local : STD_LOGIC_VECTOR ( 19 downto 0 );
  signal \us_local[19]_i_2_n_0\ : STD_LOGIC;
  signal \us_local[19]_i_3_n_0\ : STD_LOGIC;
  signal \us_local[19]_i_4_n_0\ : STD_LOGIC;
  signal us_local_0 : STD_LOGIC_VECTOR ( 19 downto 0 );
  signal \NLW_nco_ctr_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_phase_step_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_phase_step_reg[31]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_plusOp_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_plusOp_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_us_counter_reg[63]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of internal_pps_reg_i_2 : label is "soft_lutpair1";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \nco_ctr_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \nco_ctr_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \nco_ctr_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \nco_ctr_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \nco_ctr_reg[28]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \nco_ctr_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \nco_ctr_reg[8]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_step_reg[13]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_step_reg[17]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_step_reg[21]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_step_reg[25]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_step_reg[29]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_step_reg[31]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_step_reg[9]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of plusOp_carry : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \us_counter_reg[11]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[15]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[19]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[23]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[27]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[31]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[35]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[39]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[3]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[43]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[47]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[51]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[55]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[59]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[63]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \us_counter_reg[7]_i_1\ : label is 11;
  attribute SOFT_HLUTNM of \us_local[19]_i_2\ : label is "soft_lutpair1";
begin
  current_time(63 downto 0) <= \^current_time\(63 downto 0);
  internal_pps <= \^internal_pps\;
  nco_frequency(25 downto 0) <= \^nco_frequency\(25 downto 0);
  nco_msb <= \^nco_msb\;
clk_1mhz_en_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => nco_tick,
      Q => clk_1mhz_en,
      R => reset
    );
detector: entity work.board_hardware_pll_0_2_logic_phase_detector
     port map (
      D(1) => detector_n_0,
      D(0) => detector_n_1,
      clk_1mhz_en => clk_1mhz_en,
      internal_pps => \^internal_pps\,
      pps_valid => pps_valid,
      sys_clk => sys_clk
    );
\detector_err_d_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => detector_n_1,
      Q => detector_err_d(0),
      R => reset
    );
\detector_err_d_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => detector_n_0,
      Q => \detector_err_d_reg_n_0_[1]\,
      R => reset
    );
internal_pps_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0020"
    )
        port map (
      I0 => internal_pps_reg_i_2_n_0,
      I1 => us_local(15),
      I2 => clk_1mhz_en,
      I3 => internal_pps_reg_i_3_n_0,
      O => internal_pps_reg0_out
    );
internal_pps_reg_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => \us_local[19]_i_4_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => us_local(14),
      I3 => us_local(11),
      I4 => us_local(13),
      O => internal_pps_reg_i_2_n_0
    );
internal_pps_reg_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => us_local(3),
      I1 => us_local(4),
      I2 => us_local(1),
      I3 => us_local(5),
      I4 => us_local(0),
      I5 => us_local(2),
      O => internal_pps_reg_i_3_n_0
    );
internal_pps_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => internal_pps_reg0_out,
      Q => \^internal_pps\,
      R => reset
    );
\nco_ctr[12]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(9),
      I1 => \nco_ctr_reg_n_0_[15]\,
      O => \nco_ctr[12]_i_2_n_0\
    );
\nco_ctr[12]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(8),
      I1 => \nco_ctr_reg_n_0_[14]\,
      O => \nco_ctr[12]_i_3_n_0\
    );
\nco_ctr[12]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(7),
      I1 => \nco_ctr_reg_n_0_[13]\,
      O => \nco_ctr[12]_i_4_n_0\
    );
\nco_ctr[12]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(6),
      I1 => \nco_ctr_reg_n_0_[12]\,
      O => \nco_ctr[12]_i_5_n_0\
    );
\nco_ctr[16]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(13),
      I1 => \nco_ctr_reg_n_0_[19]\,
      O => \nco_ctr[16]_i_2_n_0\
    );
\nco_ctr[16]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(12),
      I1 => \nco_ctr_reg_n_0_[18]\,
      O => \nco_ctr[16]_i_3_n_0\
    );
\nco_ctr[16]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(11),
      I1 => \nco_ctr_reg_n_0_[17]\,
      O => \nco_ctr[16]_i_4_n_0\
    );
\nco_ctr[16]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(10),
      I1 => \nco_ctr_reg_n_0_[16]\,
      O => \nco_ctr[16]_i_5_n_0\
    );
\nco_ctr[20]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(17),
      I1 => \nco_ctr_reg_n_0_[23]\,
      O => \nco_ctr[20]_i_2_n_0\
    );
\nco_ctr[20]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(16),
      I1 => \nco_ctr_reg_n_0_[22]\,
      O => \nco_ctr[20]_i_3_n_0\
    );
\nco_ctr[20]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(15),
      I1 => \nco_ctr_reg_n_0_[21]\,
      O => \nco_ctr[20]_i_4_n_0\
    );
\nco_ctr[20]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(14),
      I1 => \nco_ctr_reg_n_0_[20]\,
      O => \nco_ctr[20]_i_5_n_0\
    );
\nco_ctr[24]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(21),
      I1 => \nco_ctr_reg_n_0_[27]\,
      O => \nco_ctr[24]_i_2_n_0\
    );
\nco_ctr[24]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(20),
      I1 => \nco_ctr_reg_n_0_[26]\,
      O => \nco_ctr[24]_i_3_n_0\
    );
\nco_ctr[24]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(19),
      I1 => \nco_ctr_reg_n_0_[25]\,
      O => \nco_ctr[24]_i_4_n_0\
    );
\nco_ctr[24]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(18),
      I1 => \nco_ctr_reg_n_0_[24]\,
      O => \nco_ctr[24]_i_5_n_0\
    );
\nco_ctr[28]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(25),
      I1 => p_0_in,
      O => \nco_ctr[28]_i_2_n_0\
    );
\nco_ctr[28]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(24),
      I1 => \nco_ctr_reg_n_0_[30]\,
      O => \nco_ctr[28]_i_3_n_0\
    );
\nco_ctr[28]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(23),
      I1 => \nco_ctr_reg_n_0_[29]\,
      O => \nco_ctr[28]_i_4_n_0\
    );
\nco_ctr[28]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(22),
      I1 => \nco_ctr_reg_n_0_[28]\,
      O => \nco_ctr[28]_i_5_n_0\
    );
\nco_ctr[3]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \nco_ctr_reg_n_0_[3]\,
      O => \nco_ctr[3]_i_1_n_0\
    );
\nco_ctr[4]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(1),
      I1 => \nco_ctr_reg_n_0_[7]\,
      O => \nco_ctr[4]_i_2_n_0\
    );
\nco_ctr[4]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(0),
      I1 => \nco_ctr_reg_n_0_[6]\,
      O => \nco_ctr[4]_i_3_n_0\
    );
\nco_ctr[4]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \nco_ctr_reg_n_0_[5]\,
      O => \nco_ctr[4]_i_4_n_0\
    );
\nco_ctr[8]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(5),
      I1 => \nco_ctr_reg_n_0_[11]\,
      O => \nco_ctr[8]_i_2_n_0\
    );
\nco_ctr[8]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(4),
      I1 => \nco_ctr_reg_n_0_[10]\,
      O => \nco_ctr[8]_i_3_n_0\
    );
\nco_ctr[8]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(3),
      I1 => \nco_ctr_reg_n_0_[9]\,
      O => \nco_ctr[8]_i_4_n_0\
    );
\nco_ctr[8]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^nco_frequency\(2),
      I1 => \nco_ctr_reg_n_0_[8]\,
      O => \nco_ctr[8]_i_5_n_0\
    );
\nco_ctr_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[8]_i_1_n_5\,
      Q => \nco_ctr_reg_n_0_[10]\,
      R => reset
    );
\nco_ctr_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[8]_i_1_n_4\,
      Q => \nco_ctr_reg_n_0_[11]\,
      R => reset
    );
\nco_ctr_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[12]_i_1_n_7\,
      Q => \nco_ctr_reg_n_0_[12]\,
      R => reset
    );
\nco_ctr_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \nco_ctr_reg[8]_i_1_n_0\,
      CO(3) => \nco_ctr_reg[12]_i_1_n_0\,
      CO(2) => \nco_ctr_reg[12]_i_1_n_1\,
      CO(1) => \nco_ctr_reg[12]_i_1_n_2\,
      CO(0) => \nco_ctr_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^nco_frequency\(9 downto 6),
      O(3) => \nco_ctr_reg[12]_i_1_n_4\,
      O(2) => \nco_ctr_reg[12]_i_1_n_5\,
      O(1) => \nco_ctr_reg[12]_i_1_n_6\,
      O(0) => \nco_ctr_reg[12]_i_1_n_7\,
      S(3) => \nco_ctr[12]_i_2_n_0\,
      S(2) => \nco_ctr[12]_i_3_n_0\,
      S(1) => \nco_ctr[12]_i_4_n_0\,
      S(0) => \nco_ctr[12]_i_5_n_0\
    );
\nco_ctr_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[12]_i_1_n_6\,
      Q => \nco_ctr_reg_n_0_[13]\,
      R => reset
    );
\nco_ctr_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[12]_i_1_n_5\,
      Q => \nco_ctr_reg_n_0_[14]\,
      R => reset
    );
\nco_ctr_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[12]_i_1_n_4\,
      Q => \nco_ctr_reg_n_0_[15]\,
      R => reset
    );
\nco_ctr_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[16]_i_1_n_7\,
      Q => \nco_ctr_reg_n_0_[16]\,
      R => reset
    );
\nco_ctr_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \nco_ctr_reg[12]_i_1_n_0\,
      CO(3) => \nco_ctr_reg[16]_i_1_n_0\,
      CO(2) => \nco_ctr_reg[16]_i_1_n_1\,
      CO(1) => \nco_ctr_reg[16]_i_1_n_2\,
      CO(0) => \nco_ctr_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^nco_frequency\(13 downto 10),
      O(3) => \nco_ctr_reg[16]_i_1_n_4\,
      O(2) => \nco_ctr_reg[16]_i_1_n_5\,
      O(1) => \nco_ctr_reg[16]_i_1_n_6\,
      O(0) => \nco_ctr_reg[16]_i_1_n_7\,
      S(3) => \nco_ctr[16]_i_2_n_0\,
      S(2) => \nco_ctr[16]_i_3_n_0\,
      S(1) => \nco_ctr[16]_i_4_n_0\,
      S(0) => \nco_ctr[16]_i_5_n_0\
    );
\nco_ctr_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[16]_i_1_n_6\,
      Q => \nco_ctr_reg_n_0_[17]\,
      R => reset
    );
\nco_ctr_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[16]_i_1_n_5\,
      Q => \nco_ctr_reg_n_0_[18]\,
      R => reset
    );
\nco_ctr_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[16]_i_1_n_4\,
      Q => \nco_ctr_reg_n_0_[19]\,
      R => reset
    );
\nco_ctr_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[20]_i_1_n_7\,
      Q => \nco_ctr_reg_n_0_[20]\,
      R => reset
    );
\nco_ctr_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \nco_ctr_reg[16]_i_1_n_0\,
      CO(3) => \nco_ctr_reg[20]_i_1_n_0\,
      CO(2) => \nco_ctr_reg[20]_i_1_n_1\,
      CO(1) => \nco_ctr_reg[20]_i_1_n_2\,
      CO(0) => \nco_ctr_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^nco_frequency\(17 downto 14),
      O(3) => \nco_ctr_reg[20]_i_1_n_4\,
      O(2) => \nco_ctr_reg[20]_i_1_n_5\,
      O(1) => \nco_ctr_reg[20]_i_1_n_6\,
      O(0) => \nco_ctr_reg[20]_i_1_n_7\,
      S(3) => \nco_ctr[20]_i_2_n_0\,
      S(2) => \nco_ctr[20]_i_3_n_0\,
      S(1) => \nco_ctr[20]_i_4_n_0\,
      S(0) => \nco_ctr[20]_i_5_n_0\
    );
\nco_ctr_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[20]_i_1_n_6\,
      Q => \nco_ctr_reg_n_0_[21]\,
      R => reset
    );
\nco_ctr_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[20]_i_1_n_5\,
      Q => \nco_ctr_reg_n_0_[22]\,
      R => reset
    );
\nco_ctr_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[20]_i_1_n_4\,
      Q => \nco_ctr_reg_n_0_[23]\,
      R => reset
    );
\nco_ctr_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[24]_i_1_n_7\,
      Q => \nco_ctr_reg_n_0_[24]\,
      R => reset
    );
\nco_ctr_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \nco_ctr_reg[20]_i_1_n_0\,
      CO(3) => \nco_ctr_reg[24]_i_1_n_0\,
      CO(2) => \nco_ctr_reg[24]_i_1_n_1\,
      CO(1) => \nco_ctr_reg[24]_i_1_n_2\,
      CO(0) => \nco_ctr_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^nco_frequency\(21 downto 18),
      O(3) => \nco_ctr_reg[24]_i_1_n_4\,
      O(2) => \nco_ctr_reg[24]_i_1_n_5\,
      O(1) => \nco_ctr_reg[24]_i_1_n_6\,
      O(0) => \nco_ctr_reg[24]_i_1_n_7\,
      S(3) => \nco_ctr[24]_i_2_n_0\,
      S(2) => \nco_ctr[24]_i_3_n_0\,
      S(1) => \nco_ctr[24]_i_4_n_0\,
      S(0) => \nco_ctr[24]_i_5_n_0\
    );
\nco_ctr_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[24]_i_1_n_6\,
      Q => \nco_ctr_reg_n_0_[25]\,
      R => reset
    );
\nco_ctr_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[24]_i_1_n_5\,
      Q => \nco_ctr_reg_n_0_[26]\,
      R => reset
    );
\nco_ctr_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[24]_i_1_n_4\,
      Q => \nco_ctr_reg_n_0_[27]\,
      R => reset
    );
\nco_ctr_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[28]_i_1_n_7\,
      Q => \nco_ctr_reg_n_0_[28]\,
      R => reset
    );
\nco_ctr_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \nco_ctr_reg[24]_i_1_n_0\,
      CO(3) => \NLW_nco_ctr_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \nco_ctr_reg[28]_i_1_n_1\,
      CO(1) => \nco_ctr_reg[28]_i_1_n_2\,
      CO(0) => \nco_ctr_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => \^nco_frequency\(24 downto 22),
      O(3) => \nco_ctr_reg[28]_i_1_n_4\,
      O(2) => \nco_ctr_reg[28]_i_1_n_5\,
      O(1) => \nco_ctr_reg[28]_i_1_n_6\,
      O(0) => \nco_ctr_reg[28]_i_1_n_7\,
      S(3) => \nco_ctr[28]_i_2_n_0\,
      S(2) => \nco_ctr[28]_i_3_n_0\,
      S(1) => \nco_ctr[28]_i_4_n_0\,
      S(0) => \nco_ctr[28]_i_5_n_0\
    );
\nco_ctr_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[28]_i_1_n_6\,
      Q => \nco_ctr_reg_n_0_[29]\,
      R => reset
    );
\nco_ctr_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[28]_i_1_n_5\,
      Q => \nco_ctr_reg_n_0_[30]\,
      R => reset
    );
\nco_ctr_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[28]_i_1_n_4\,
      Q => p_0_in,
      R => reset
    );
\nco_ctr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr[3]_i_1_n_0\,
      Q => \nco_ctr_reg_n_0_[3]\,
      R => reset
    );
\nco_ctr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[4]_i_1_n_7\,
      Q => \nco_ctr_reg_n_0_[4]\,
      R => reset
    );
\nco_ctr_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \nco_ctr_reg[4]_i_1_n_0\,
      CO(2) => \nco_ctr_reg[4]_i_1_n_1\,
      CO(1) => \nco_ctr_reg[4]_i_1_n_2\,
      CO(0) => \nco_ctr_reg[4]_i_1_n_3\,
      CYINIT => \nco_ctr_reg_n_0_[3]\,
      DI(3 downto 2) => \^nco_frequency\(1 downto 0),
      DI(1 downto 0) => B"10",
      O(3) => \nco_ctr_reg[4]_i_1_n_4\,
      O(2) => \nco_ctr_reg[4]_i_1_n_5\,
      O(1) => \nco_ctr_reg[4]_i_1_n_6\,
      O(0) => \nco_ctr_reg[4]_i_1_n_7\,
      S(3) => \nco_ctr[4]_i_2_n_0\,
      S(2) => \nco_ctr[4]_i_3_n_0\,
      S(1) => \nco_ctr[4]_i_4_n_0\,
      S(0) => \nco_ctr_reg_n_0_[4]\
    );
\nco_ctr_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[4]_i_1_n_6\,
      Q => \nco_ctr_reg_n_0_[5]\,
      R => reset
    );
\nco_ctr_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[4]_i_1_n_5\,
      Q => \nco_ctr_reg_n_0_[6]\,
      R => reset
    );
\nco_ctr_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[4]_i_1_n_4\,
      Q => \nco_ctr_reg_n_0_[7]\,
      R => reset
    );
\nco_ctr_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[8]_i_1_n_7\,
      Q => \nco_ctr_reg_n_0_[8]\,
      R => reset
    );
\nco_ctr_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \nco_ctr_reg[4]_i_1_n_0\,
      CO(3) => \nco_ctr_reg[8]_i_1_n_0\,
      CO(2) => \nco_ctr_reg[8]_i_1_n_1\,
      CO(1) => \nco_ctr_reg[8]_i_1_n_2\,
      CO(0) => \nco_ctr_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^nco_frequency\(5 downto 2),
      O(3) => \nco_ctr_reg[8]_i_1_n_4\,
      O(2) => \nco_ctr_reg[8]_i_1_n_5\,
      O(1) => \nco_ctr_reg[8]_i_1_n_6\,
      O(0) => \nco_ctr_reg[8]_i_1_n_7\,
      S(3) => \nco_ctr[8]_i_2_n_0\,
      S(2) => \nco_ctr[8]_i_3_n_0\,
      S(1) => \nco_ctr[8]_i_4_n_0\,
      S(0) => \nco_ctr[8]_i_5_n_0\
    );
\nco_ctr_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \nco_ctr_reg[8]_i_1_n_6\,
      Q => \nco_ctr_reg_n_0_[9]\,
      R => reset
    );
nco_msb_d_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \^nco_msb\,
      Q => nco_msb_d,
      R => reset
    );
nco_msb_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => p_0_in,
      Q => \^nco_msb\,
      R => reset
    );
nco_tick_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^nco_msb\,
      I1 => nco_msb_d,
      O => nco_tick0
    );
nco_tick_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => nco_tick0,
      Q => nco_tick,
      R => reset
    );
\phase_error_reg[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAABAAAAAAAAAA"
    )
        port map (
      I0 => reset,
      I1 => internal_pps_reg_i_3_n_0,
      I2 => us_local(15),
      I3 => clk_1mhz_en,
      I4 => pps_valid,
      I5 => internal_pps_reg_i_2_n_0,
      O => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg[19]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => pps_valid,
      I1 => clk_1mhz_en,
      O => phase_error_reg
    );
\phase_error_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(0),
      Q => phase_error(0),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(10),
      Q => phase_error(10),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(11),
      Q => phase_error(11),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(12),
      Q => phase_error(12),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(13),
      Q => phase_error(13),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(14),
      Q => phase_error(14),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(15),
      Q => phase_error(15),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(16),
      Q => phase_error(16),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(17),
      Q => phase_error(17),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(18),
      Q => phase_error(18),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(19),
      Q => phase_error(19),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(1),
      Q => phase_error(1),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(2),
      Q => phase_error(2),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(3),
      Q => phase_error(3),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(4),
      Q => phase_error(4),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(5),
      Q => phase_error(5),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(6),
      Q => phase_error(6),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(7),
      Q => phase_error(7),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(8),
      Q => phase_error(8),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_error_reg_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_error_reg,
      D => us_local(9),
      Q => phase_error(9),
      R => \phase_error_reg[19]_i_1_n_0\
    );
\phase_step[13]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[13]_i_2_n_0\
    );
\phase_step[13]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[13]_i_3_n_0\
    );
\phase_step[13]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[13]_i_4_n_0\
    );
\phase_step[13]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[13]_i_5_n_0\
    );
\phase_step[13]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(7),
      O => \phase_step[13]_i_6_n_0\
    );
\phase_step[13]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(6),
      O => \phase_step[13]_i_7_n_0\
    );
\phase_step[13]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(5),
      O => \phase_step[13]_i_8_n_0\
    );
\phase_step[13]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(4),
      O => \phase_step[13]_i_9_n_0\
    );
\phase_step[17]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[17]_i_2_n_0\
    );
\phase_step[17]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[17]_i_3_n_0\
    );
\phase_step[17]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[17]_i_4_n_0\
    );
\phase_step[17]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[17]_i_5_n_0\
    );
\phase_step[17]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(11),
      O => \phase_step[17]_i_6_n_0\
    );
\phase_step[17]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(10),
      O => \phase_step[17]_i_7_n_0\
    );
\phase_step[17]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(9),
      O => \phase_step[17]_i_8_n_0\
    );
\phase_step[17]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(8),
      O => \phase_step[17]_i_9_n_0\
    );
\phase_step[21]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[21]_i_2_n_0\
    );
\phase_step[21]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[21]_i_3_n_0\
    );
\phase_step[21]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[21]_i_4_n_0\
    );
\phase_step[21]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[21]_i_5_n_0\
    );
\phase_step[21]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(15),
      O => \phase_step[21]_i_6_n_0\
    );
\phase_step[21]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(14),
      O => \phase_step[21]_i_7_n_0\
    );
\phase_step[21]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(13),
      O => \phase_step[21]_i_8_n_0\
    );
\phase_step[21]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(12),
      O => \phase_step[21]_i_9_n_0\
    );
\phase_step[25]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[25]_i_2_n_0\
    );
\phase_step[25]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[25]_i_3_n_0\
    );
\phase_step[25]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[25]_i_4_n_0\
    );
\phase_step[25]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[25]_i_5_n_0\
    );
\phase_step[25]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(19),
      O => \phase_step[25]_i_6_n_0\
    );
\phase_step[25]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(18),
      O => \phase_step[25]_i_7_n_0\
    );
\phase_step[25]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(17),
      O => \phase_step[25]_i_8_n_0\
    );
\phase_step[25]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(16),
      O => \phase_step[25]_i_9_n_0\
    );
\phase_step[29]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[29]_i_2_n_0\
    );
\phase_step[29]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[29]_i_3_n_0\
    );
\phase_step[29]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[29]_i_4_n_0\
    );
\phase_step[29]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[29]_i_5_n_0\
    );
\phase_step[29]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(23),
      O => \phase_step[29]_i_6_n_0\
    );
\phase_step[29]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(22),
      O => \phase_step[29]_i_7_n_0\
    );
\phase_step[29]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(21),
      O => \phase_step[29]_i_8_n_0\
    );
\phase_step[29]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(20),
      O => \phase_step[29]_i_9_n_0\
    );
\phase_step[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => pps_valid,
      I1 => detector_err_d(0),
      O => phase_step
    );
\phase_step[31]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \in\(7)
    );
\phase_step[31]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(25),
      O => \phase_step[31]_i_4_n_0\
    );
\phase_step[31]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(24),
      O => \phase_step[31]_i_5_n_0\
    );
\phase_step[9]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[9]_i_2_n_0\
    );
\phase_step[9]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[9]_i_3_n_0\
    );
\phase_step[9]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      O => \phase_step[9]_i_4_n_0\
    );
\phase_step[9]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(3),
      O => \phase_step[9]_i_5_n_0\
    );
\phase_step[9]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(2),
      O => \phase_step[9]_i_6_n_0\
    );
\phase_step[9]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \detector_err_d_reg_n_0_[1]\,
      I1 => \^nco_frequency\(1),
      O => \phase_step[9]_i_7_n_0\
    );
\phase_step[9]_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^nco_frequency\(0),
      O => \phase_step[9]_i_8_n_0\
    );
\phase_step_reg[10]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[13]_i_1_n_7\,
      Q => \^nco_frequency\(4),
      S => reset
    );
\phase_step_reg[11]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[13]_i_1_n_6\,
      Q => \^nco_frequency\(5),
      S => reset
    );
\phase_step_reg[12]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[13]_i_1_n_5\,
      Q => \^nco_frequency\(6),
      S => reset
    );
\phase_step_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[13]_i_1_n_4\,
      Q => \^nco_frequency\(7),
      R => reset
    );
\phase_step_reg[13]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_step_reg[9]_i_1_n_0\,
      CO(3) => \phase_step_reg[13]_i_1_n_0\,
      CO(2) => \phase_step_reg[13]_i_1_n_1\,
      CO(1) => \phase_step_reg[13]_i_1_n_2\,
      CO(0) => \phase_step_reg[13]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \phase_step[13]_i_2_n_0\,
      DI(2) => \phase_step[13]_i_3_n_0\,
      DI(1) => \phase_step[13]_i_4_n_0\,
      DI(0) => \phase_step[13]_i_5_n_0\,
      O(3) => \phase_step_reg[13]_i_1_n_4\,
      O(2) => \phase_step_reg[13]_i_1_n_5\,
      O(1) => \phase_step_reg[13]_i_1_n_6\,
      O(0) => \phase_step_reg[13]_i_1_n_7\,
      S(3) => \phase_step[13]_i_6_n_0\,
      S(2) => \phase_step[13]_i_7_n_0\,
      S(1) => \phase_step[13]_i_8_n_0\,
      S(0) => \phase_step[13]_i_9_n_0\
    );
\phase_step_reg[14]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[17]_i_1_n_7\,
      Q => \^nco_frequency\(8),
      S => reset
    );
\phase_step_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[17]_i_1_n_6\,
      Q => \^nco_frequency\(9),
      R => reset
    );
\phase_step_reg[16]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[17]_i_1_n_5\,
      Q => \^nco_frequency\(10),
      S => reset
    );
\phase_step_reg[17]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[17]_i_1_n_4\,
      Q => \^nco_frequency\(11),
      S => reset
    );
\phase_step_reg[17]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_step_reg[13]_i_1_n_0\,
      CO(3) => \phase_step_reg[17]_i_1_n_0\,
      CO(2) => \phase_step_reg[17]_i_1_n_1\,
      CO(1) => \phase_step_reg[17]_i_1_n_2\,
      CO(0) => \phase_step_reg[17]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \phase_step[17]_i_2_n_0\,
      DI(2) => \phase_step[17]_i_3_n_0\,
      DI(1) => \phase_step[17]_i_4_n_0\,
      DI(0) => \phase_step[17]_i_5_n_0\,
      O(3) => \phase_step_reg[17]_i_1_n_4\,
      O(2) => \phase_step_reg[17]_i_1_n_5\,
      O(1) => \phase_step_reg[17]_i_1_n_6\,
      O(0) => \phase_step_reg[17]_i_1_n_7\,
      S(3) => \phase_step[17]_i_6_n_0\,
      S(2) => \phase_step[17]_i_7_n_0\,
      S(1) => \phase_step[17]_i_8_n_0\,
      S(0) => \phase_step[17]_i_9_n_0\
    );
\phase_step_reg[18]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[21]_i_1_n_7\,
      Q => \^nco_frequency\(12),
      S => reset
    );
\phase_step_reg[19]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[21]_i_1_n_6\,
      Q => \^nco_frequency\(13),
      S => reset
    );
\phase_step_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[21]_i_1_n_5\,
      Q => \^nco_frequency\(14),
      R => reset
    );
\phase_step_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[21]_i_1_n_4\,
      Q => \^nco_frequency\(15),
      R => reset
    );
\phase_step_reg[21]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_step_reg[17]_i_1_n_0\,
      CO(3) => \phase_step_reg[21]_i_1_n_0\,
      CO(2) => \phase_step_reg[21]_i_1_n_1\,
      CO(1) => \phase_step_reg[21]_i_1_n_2\,
      CO(0) => \phase_step_reg[21]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \phase_step[21]_i_2_n_0\,
      DI(2) => \phase_step[21]_i_3_n_0\,
      DI(1) => \phase_step[21]_i_4_n_0\,
      DI(0) => \phase_step[21]_i_5_n_0\,
      O(3) => \phase_step_reg[21]_i_1_n_4\,
      O(2) => \phase_step_reg[21]_i_1_n_5\,
      O(1) => \phase_step_reg[21]_i_1_n_6\,
      O(0) => \phase_step_reg[21]_i_1_n_7\,
      S(3) => \phase_step[21]_i_6_n_0\,
      S(2) => \phase_step[21]_i_7_n_0\,
      S(1) => \phase_step[21]_i_8_n_0\,
      S(0) => \phase_step[21]_i_9_n_0\
    );
\phase_step_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[25]_i_1_n_7\,
      Q => \^nco_frequency\(16),
      R => reset
    );
\phase_step_reg[23]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[25]_i_1_n_6\,
      Q => \^nco_frequency\(17),
      S => reset
    );
\phase_step_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[25]_i_1_n_5\,
      Q => \^nco_frequency\(18),
      R => reset
    );
\phase_step_reg[25]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[25]_i_1_n_4\,
      Q => \^nco_frequency\(19),
      S => reset
    );
\phase_step_reg[25]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_step_reg[21]_i_1_n_0\,
      CO(3) => \phase_step_reg[25]_i_1_n_0\,
      CO(2) => \phase_step_reg[25]_i_1_n_1\,
      CO(1) => \phase_step_reg[25]_i_1_n_2\,
      CO(0) => \phase_step_reg[25]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \phase_step[25]_i_2_n_0\,
      DI(2) => \phase_step[25]_i_3_n_0\,
      DI(1) => \phase_step[25]_i_4_n_0\,
      DI(0) => \phase_step[25]_i_5_n_0\,
      O(3) => \phase_step_reg[25]_i_1_n_4\,
      O(2) => \phase_step_reg[25]_i_1_n_5\,
      O(1) => \phase_step_reg[25]_i_1_n_6\,
      O(0) => \phase_step_reg[25]_i_1_n_7\,
      S(3) => \phase_step[25]_i_6_n_0\,
      S(2) => \phase_step[25]_i_7_n_0\,
      S(1) => \phase_step[25]_i_8_n_0\,
      S(0) => \phase_step[25]_i_9_n_0\
    );
\phase_step_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[29]_i_1_n_7\,
      Q => \^nco_frequency\(20),
      R => reset
    );
\phase_step_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[29]_i_1_n_6\,
      Q => \^nco_frequency\(21),
      R => reset
    );
\phase_step_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[29]_i_1_n_5\,
      Q => \^nco_frequency\(22),
      R => reset
    );
\phase_step_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[29]_i_1_n_4\,
      Q => \^nco_frequency\(23),
      R => reset
    );
\phase_step_reg[29]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_step_reg[25]_i_1_n_0\,
      CO(3) => \phase_step_reg[29]_i_1_n_0\,
      CO(2) => \phase_step_reg[29]_i_1_n_1\,
      CO(1) => \phase_step_reg[29]_i_1_n_2\,
      CO(0) => \phase_step_reg[29]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \phase_step[29]_i_2_n_0\,
      DI(2) => \phase_step[29]_i_3_n_0\,
      DI(1) => \phase_step[29]_i_4_n_0\,
      DI(0) => \phase_step[29]_i_5_n_0\,
      O(3) => \phase_step_reg[29]_i_1_n_4\,
      O(2) => \phase_step_reg[29]_i_1_n_5\,
      O(1) => \phase_step_reg[29]_i_1_n_6\,
      O(0) => \phase_step_reg[29]_i_1_n_7\,
      S(3) => \phase_step[29]_i_6_n_0\,
      S(2) => \phase_step[29]_i_7_n_0\,
      S(1) => \phase_step[29]_i_8_n_0\,
      S(0) => \phase_step[29]_i_9_n_0\
    );
\phase_step_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[31]_i_2_n_7\,
      Q => \^nco_frequency\(24),
      R => reset
    );
\phase_step_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[31]_i_2_n_6\,
      Q => \^nco_frequency\(25),
      R => reset
    );
\phase_step_reg[31]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_step_reg[29]_i_1_n_0\,
      CO(3 downto 1) => \NLW_phase_step_reg[31]_i_2_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \phase_step_reg[31]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \in\(7),
      O(3 downto 2) => \NLW_phase_step_reg[31]_i_2_O_UNCONNECTED\(3 downto 2),
      O(1) => \phase_step_reg[31]_i_2_n_6\,
      O(0) => \phase_step_reg[31]_i_2_n_7\,
      S(3 downto 2) => B"00",
      S(1) => \phase_step[31]_i_4_n_0\,
      S(0) => \phase_step[31]_i_5_n_0\
    );
\phase_step_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[9]_i_1_n_7\,
      Q => \^nco_frequency\(0),
      R => reset
    );
\phase_step_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[9]_i_1_n_6\,
      Q => \^nco_frequency\(1),
      R => reset
    );
\phase_step_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[9]_i_1_n_5\,
      Q => \^nco_frequency\(2),
      R => reset
    );
\phase_step_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => phase_step,
      D => \phase_step_reg[9]_i_1_n_4\,
      Q => \^nco_frequency\(3),
      R => reset
    );
\phase_step_reg[9]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \phase_step_reg[9]_i_1_n_0\,
      CO(2) => \phase_step_reg[9]_i_1_n_1\,
      CO(1) => \phase_step_reg[9]_i_1_n_2\,
      CO(0) => \phase_step_reg[9]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \phase_step[9]_i_2_n_0\,
      DI(2) => \phase_step[9]_i_3_n_0\,
      DI(1) => \phase_step[9]_i_4_n_0\,
      DI(0) => '1',
      O(3) => \phase_step_reg[9]_i_1_n_4\,
      O(2) => \phase_step_reg[9]_i_1_n_5\,
      O(1) => \phase_step_reg[9]_i_1_n_6\,
      O(0) => \phase_step_reg[9]_i_1_n_7\,
      S(3) => \phase_step[9]_i_5_n_0\,
      S(2) => \phase_step[9]_i_6_n_0\,
      S(1) => \phase_step[9]_i_7_n_0\,
      S(0) => \phase_step[9]_i_8_n_0\
    );
plusOp_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => plusOp_carry_n_0,
      CO(2) => plusOp_carry_n_1,
      CO(1) => plusOp_carry_n_2,
      CO(0) => plusOp_carry_n_3,
      CYINIT => us_local(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(4 downto 1),
      S(3 downto 0) => us_local(4 downto 1)
    );
\plusOp_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => plusOp_carry_n_0,
      CO(3) => \plusOp_carry__0_n_0\,
      CO(2) => \plusOp_carry__0_n_1\,
      CO(1) => \plusOp_carry__0_n_2\,
      CO(0) => \plusOp_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(8 downto 5),
      S(3 downto 0) => us_local(8 downto 5)
    );
\plusOp_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__0_n_0\,
      CO(3) => \plusOp_carry__1_n_0\,
      CO(2) => \plusOp_carry__1_n_1\,
      CO(1) => \plusOp_carry__1_n_2\,
      CO(0) => \plusOp_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(12 downto 9),
      S(3 downto 0) => us_local(12 downto 9)
    );
\plusOp_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__1_n_0\,
      CO(3) => \plusOp_carry__2_n_0\,
      CO(2) => \plusOp_carry__2_n_1\,
      CO(1) => \plusOp_carry__2_n_2\,
      CO(0) => \plusOp_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(16 downto 13),
      S(3 downto 0) => us_local(16 downto 13)
    );
\plusOp_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__2_n_0\,
      CO(3 downto 2) => \NLW_plusOp_carry__3_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \plusOp_carry__3_n_2\,
      CO(0) => \plusOp_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_plusOp_carry__3_O_UNCONNECTED\(3),
      O(2 downto 0) => data0(19 downto 17),
      S(3) => '0',
      S(2 downto 0) => us_local(19 downto 17)
    );
\us_counter[3]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^current_time\(0),
      O => \us_counter[3]_i_2_n_0\
    );
\us_counter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[3]_i_1_n_7\,
      Q => \^current_time\(0),
      R => reset
    );
\us_counter_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[11]_i_1_n_5\,
      Q => \^current_time\(10),
      R => reset
    );
\us_counter_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[11]_i_1_n_4\,
      Q => \^current_time\(11),
      R => reset
    );
\us_counter_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[7]_i_1_n_0\,
      CO(3) => \us_counter_reg[11]_i_1_n_0\,
      CO(2) => \us_counter_reg[11]_i_1_n_1\,
      CO(1) => \us_counter_reg[11]_i_1_n_2\,
      CO(0) => \us_counter_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[11]_i_1_n_4\,
      O(2) => \us_counter_reg[11]_i_1_n_5\,
      O(1) => \us_counter_reg[11]_i_1_n_6\,
      O(0) => \us_counter_reg[11]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(11 downto 8)
    );
\us_counter_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[15]_i_1_n_7\,
      Q => \^current_time\(12),
      R => reset
    );
\us_counter_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[15]_i_1_n_6\,
      Q => \^current_time\(13),
      R => reset
    );
\us_counter_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[15]_i_1_n_5\,
      Q => \^current_time\(14),
      R => reset
    );
\us_counter_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[15]_i_1_n_4\,
      Q => \^current_time\(15),
      R => reset
    );
\us_counter_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[11]_i_1_n_0\,
      CO(3) => \us_counter_reg[15]_i_1_n_0\,
      CO(2) => \us_counter_reg[15]_i_1_n_1\,
      CO(1) => \us_counter_reg[15]_i_1_n_2\,
      CO(0) => \us_counter_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[15]_i_1_n_4\,
      O(2) => \us_counter_reg[15]_i_1_n_5\,
      O(1) => \us_counter_reg[15]_i_1_n_6\,
      O(0) => \us_counter_reg[15]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(15 downto 12)
    );
\us_counter_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[19]_i_1_n_7\,
      Q => \^current_time\(16),
      R => reset
    );
\us_counter_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[19]_i_1_n_6\,
      Q => \^current_time\(17),
      R => reset
    );
\us_counter_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[19]_i_1_n_5\,
      Q => \^current_time\(18),
      R => reset
    );
\us_counter_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[19]_i_1_n_4\,
      Q => \^current_time\(19),
      R => reset
    );
\us_counter_reg[19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[15]_i_1_n_0\,
      CO(3) => \us_counter_reg[19]_i_1_n_0\,
      CO(2) => \us_counter_reg[19]_i_1_n_1\,
      CO(1) => \us_counter_reg[19]_i_1_n_2\,
      CO(0) => \us_counter_reg[19]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[19]_i_1_n_4\,
      O(2) => \us_counter_reg[19]_i_1_n_5\,
      O(1) => \us_counter_reg[19]_i_1_n_6\,
      O(0) => \us_counter_reg[19]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(19 downto 16)
    );
\us_counter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[3]_i_1_n_6\,
      Q => \^current_time\(1),
      R => reset
    );
\us_counter_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[23]_i_1_n_7\,
      Q => \^current_time\(20),
      R => reset
    );
\us_counter_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[23]_i_1_n_6\,
      Q => \^current_time\(21),
      R => reset
    );
\us_counter_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[23]_i_1_n_5\,
      Q => \^current_time\(22),
      R => reset
    );
\us_counter_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[23]_i_1_n_4\,
      Q => \^current_time\(23),
      R => reset
    );
\us_counter_reg[23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[19]_i_1_n_0\,
      CO(3) => \us_counter_reg[23]_i_1_n_0\,
      CO(2) => \us_counter_reg[23]_i_1_n_1\,
      CO(1) => \us_counter_reg[23]_i_1_n_2\,
      CO(0) => \us_counter_reg[23]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[23]_i_1_n_4\,
      O(2) => \us_counter_reg[23]_i_1_n_5\,
      O(1) => \us_counter_reg[23]_i_1_n_6\,
      O(0) => \us_counter_reg[23]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(23 downto 20)
    );
\us_counter_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[27]_i_1_n_7\,
      Q => \^current_time\(24),
      R => reset
    );
\us_counter_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[27]_i_1_n_6\,
      Q => \^current_time\(25),
      R => reset
    );
\us_counter_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[27]_i_1_n_5\,
      Q => \^current_time\(26),
      R => reset
    );
\us_counter_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[27]_i_1_n_4\,
      Q => \^current_time\(27),
      R => reset
    );
\us_counter_reg[27]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[23]_i_1_n_0\,
      CO(3) => \us_counter_reg[27]_i_1_n_0\,
      CO(2) => \us_counter_reg[27]_i_1_n_1\,
      CO(1) => \us_counter_reg[27]_i_1_n_2\,
      CO(0) => \us_counter_reg[27]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[27]_i_1_n_4\,
      O(2) => \us_counter_reg[27]_i_1_n_5\,
      O(1) => \us_counter_reg[27]_i_1_n_6\,
      O(0) => \us_counter_reg[27]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(27 downto 24)
    );
\us_counter_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[31]_i_1_n_7\,
      Q => \^current_time\(28),
      R => reset
    );
\us_counter_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[31]_i_1_n_6\,
      Q => \^current_time\(29),
      R => reset
    );
\us_counter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[3]_i_1_n_5\,
      Q => \^current_time\(2),
      R => reset
    );
\us_counter_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[31]_i_1_n_5\,
      Q => \^current_time\(30),
      R => reset
    );
\us_counter_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[31]_i_1_n_4\,
      Q => \^current_time\(31),
      R => reset
    );
\us_counter_reg[31]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[27]_i_1_n_0\,
      CO(3) => \us_counter_reg[31]_i_1_n_0\,
      CO(2) => \us_counter_reg[31]_i_1_n_1\,
      CO(1) => \us_counter_reg[31]_i_1_n_2\,
      CO(0) => \us_counter_reg[31]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[31]_i_1_n_4\,
      O(2) => \us_counter_reg[31]_i_1_n_5\,
      O(1) => \us_counter_reg[31]_i_1_n_6\,
      O(0) => \us_counter_reg[31]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(31 downto 28)
    );
\us_counter_reg[32]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[35]_i_1_n_7\,
      Q => \^current_time\(32),
      R => reset
    );
\us_counter_reg[33]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[35]_i_1_n_6\,
      Q => \^current_time\(33),
      R => reset
    );
\us_counter_reg[34]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[35]_i_1_n_5\,
      Q => \^current_time\(34),
      R => reset
    );
\us_counter_reg[35]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[35]_i_1_n_4\,
      Q => \^current_time\(35),
      R => reset
    );
\us_counter_reg[35]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[31]_i_1_n_0\,
      CO(3) => \us_counter_reg[35]_i_1_n_0\,
      CO(2) => \us_counter_reg[35]_i_1_n_1\,
      CO(1) => \us_counter_reg[35]_i_1_n_2\,
      CO(0) => \us_counter_reg[35]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[35]_i_1_n_4\,
      O(2) => \us_counter_reg[35]_i_1_n_5\,
      O(1) => \us_counter_reg[35]_i_1_n_6\,
      O(0) => \us_counter_reg[35]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(35 downto 32)
    );
\us_counter_reg[36]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[39]_i_1_n_7\,
      Q => \^current_time\(36),
      R => reset
    );
\us_counter_reg[37]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[39]_i_1_n_6\,
      Q => \^current_time\(37),
      R => reset
    );
\us_counter_reg[38]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[39]_i_1_n_5\,
      Q => \^current_time\(38),
      R => reset
    );
\us_counter_reg[39]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[39]_i_1_n_4\,
      Q => \^current_time\(39),
      R => reset
    );
\us_counter_reg[39]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[35]_i_1_n_0\,
      CO(3) => \us_counter_reg[39]_i_1_n_0\,
      CO(2) => \us_counter_reg[39]_i_1_n_1\,
      CO(1) => \us_counter_reg[39]_i_1_n_2\,
      CO(0) => \us_counter_reg[39]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[39]_i_1_n_4\,
      O(2) => \us_counter_reg[39]_i_1_n_5\,
      O(1) => \us_counter_reg[39]_i_1_n_6\,
      O(0) => \us_counter_reg[39]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(39 downto 36)
    );
\us_counter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[3]_i_1_n_4\,
      Q => \^current_time\(3),
      R => reset
    );
\us_counter_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \us_counter_reg[3]_i_1_n_0\,
      CO(2) => \us_counter_reg[3]_i_1_n_1\,
      CO(1) => \us_counter_reg[3]_i_1_n_2\,
      CO(0) => \us_counter_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \us_counter_reg[3]_i_1_n_4\,
      O(2) => \us_counter_reg[3]_i_1_n_5\,
      O(1) => \us_counter_reg[3]_i_1_n_6\,
      O(0) => \us_counter_reg[3]_i_1_n_7\,
      S(3 downto 1) => \^current_time\(3 downto 1),
      S(0) => \us_counter[3]_i_2_n_0\
    );
\us_counter_reg[40]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[43]_i_1_n_7\,
      Q => \^current_time\(40),
      R => reset
    );
\us_counter_reg[41]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[43]_i_1_n_6\,
      Q => \^current_time\(41),
      R => reset
    );
\us_counter_reg[42]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[43]_i_1_n_5\,
      Q => \^current_time\(42),
      R => reset
    );
\us_counter_reg[43]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[43]_i_1_n_4\,
      Q => \^current_time\(43),
      R => reset
    );
\us_counter_reg[43]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[39]_i_1_n_0\,
      CO(3) => \us_counter_reg[43]_i_1_n_0\,
      CO(2) => \us_counter_reg[43]_i_1_n_1\,
      CO(1) => \us_counter_reg[43]_i_1_n_2\,
      CO(0) => \us_counter_reg[43]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[43]_i_1_n_4\,
      O(2) => \us_counter_reg[43]_i_1_n_5\,
      O(1) => \us_counter_reg[43]_i_1_n_6\,
      O(0) => \us_counter_reg[43]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(43 downto 40)
    );
\us_counter_reg[44]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[47]_i_1_n_7\,
      Q => \^current_time\(44),
      R => reset
    );
\us_counter_reg[45]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[47]_i_1_n_6\,
      Q => \^current_time\(45),
      R => reset
    );
\us_counter_reg[46]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[47]_i_1_n_5\,
      Q => \^current_time\(46),
      R => reset
    );
\us_counter_reg[47]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[47]_i_1_n_4\,
      Q => \^current_time\(47),
      R => reset
    );
\us_counter_reg[47]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[43]_i_1_n_0\,
      CO(3) => \us_counter_reg[47]_i_1_n_0\,
      CO(2) => \us_counter_reg[47]_i_1_n_1\,
      CO(1) => \us_counter_reg[47]_i_1_n_2\,
      CO(0) => \us_counter_reg[47]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[47]_i_1_n_4\,
      O(2) => \us_counter_reg[47]_i_1_n_5\,
      O(1) => \us_counter_reg[47]_i_1_n_6\,
      O(0) => \us_counter_reg[47]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(47 downto 44)
    );
\us_counter_reg[48]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[51]_i_1_n_7\,
      Q => \^current_time\(48),
      R => reset
    );
\us_counter_reg[49]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[51]_i_1_n_6\,
      Q => \^current_time\(49),
      R => reset
    );
\us_counter_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[7]_i_1_n_7\,
      Q => \^current_time\(4),
      R => reset
    );
\us_counter_reg[50]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[51]_i_1_n_5\,
      Q => \^current_time\(50),
      R => reset
    );
\us_counter_reg[51]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[51]_i_1_n_4\,
      Q => \^current_time\(51),
      R => reset
    );
\us_counter_reg[51]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[47]_i_1_n_0\,
      CO(3) => \us_counter_reg[51]_i_1_n_0\,
      CO(2) => \us_counter_reg[51]_i_1_n_1\,
      CO(1) => \us_counter_reg[51]_i_1_n_2\,
      CO(0) => \us_counter_reg[51]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[51]_i_1_n_4\,
      O(2) => \us_counter_reg[51]_i_1_n_5\,
      O(1) => \us_counter_reg[51]_i_1_n_6\,
      O(0) => \us_counter_reg[51]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(51 downto 48)
    );
\us_counter_reg[52]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[55]_i_1_n_7\,
      Q => \^current_time\(52),
      R => reset
    );
\us_counter_reg[53]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[55]_i_1_n_6\,
      Q => \^current_time\(53),
      R => reset
    );
\us_counter_reg[54]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[55]_i_1_n_5\,
      Q => \^current_time\(54),
      R => reset
    );
\us_counter_reg[55]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[55]_i_1_n_4\,
      Q => \^current_time\(55),
      R => reset
    );
\us_counter_reg[55]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[51]_i_1_n_0\,
      CO(3) => \us_counter_reg[55]_i_1_n_0\,
      CO(2) => \us_counter_reg[55]_i_1_n_1\,
      CO(1) => \us_counter_reg[55]_i_1_n_2\,
      CO(0) => \us_counter_reg[55]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[55]_i_1_n_4\,
      O(2) => \us_counter_reg[55]_i_1_n_5\,
      O(1) => \us_counter_reg[55]_i_1_n_6\,
      O(0) => \us_counter_reg[55]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(55 downto 52)
    );
\us_counter_reg[56]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[59]_i_1_n_7\,
      Q => \^current_time\(56),
      R => reset
    );
\us_counter_reg[57]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[59]_i_1_n_6\,
      Q => \^current_time\(57),
      R => reset
    );
\us_counter_reg[58]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[59]_i_1_n_5\,
      Q => \^current_time\(58),
      R => reset
    );
\us_counter_reg[59]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[59]_i_1_n_4\,
      Q => \^current_time\(59),
      R => reset
    );
\us_counter_reg[59]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[55]_i_1_n_0\,
      CO(3) => \us_counter_reg[59]_i_1_n_0\,
      CO(2) => \us_counter_reg[59]_i_1_n_1\,
      CO(1) => \us_counter_reg[59]_i_1_n_2\,
      CO(0) => \us_counter_reg[59]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[59]_i_1_n_4\,
      O(2) => \us_counter_reg[59]_i_1_n_5\,
      O(1) => \us_counter_reg[59]_i_1_n_6\,
      O(0) => \us_counter_reg[59]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(59 downto 56)
    );
\us_counter_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[7]_i_1_n_6\,
      Q => \^current_time\(5),
      R => reset
    );
\us_counter_reg[60]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[63]_i_1_n_7\,
      Q => \^current_time\(60),
      R => reset
    );
\us_counter_reg[61]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[63]_i_1_n_6\,
      Q => \^current_time\(61),
      R => reset
    );
\us_counter_reg[62]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[63]_i_1_n_5\,
      Q => \^current_time\(62),
      R => reset
    );
\us_counter_reg[63]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[63]_i_1_n_4\,
      Q => \^current_time\(63),
      R => reset
    );
\us_counter_reg[63]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[59]_i_1_n_0\,
      CO(3) => \NLW_us_counter_reg[63]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \us_counter_reg[63]_i_1_n_1\,
      CO(1) => \us_counter_reg[63]_i_1_n_2\,
      CO(0) => \us_counter_reg[63]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[63]_i_1_n_4\,
      O(2) => \us_counter_reg[63]_i_1_n_5\,
      O(1) => \us_counter_reg[63]_i_1_n_6\,
      O(0) => \us_counter_reg[63]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(63 downto 60)
    );
\us_counter_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[7]_i_1_n_5\,
      Q => \^current_time\(6),
      R => reset
    );
\us_counter_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[7]_i_1_n_4\,
      Q => \^current_time\(7),
      R => reset
    );
\us_counter_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \us_counter_reg[3]_i_1_n_0\,
      CO(3) => \us_counter_reg[7]_i_1_n_0\,
      CO(2) => \us_counter_reg[7]_i_1_n_1\,
      CO(1) => \us_counter_reg[7]_i_1_n_2\,
      CO(0) => \us_counter_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \us_counter_reg[7]_i_1_n_4\,
      O(2) => \us_counter_reg[7]_i_1_n_5\,
      O(1) => \us_counter_reg[7]_i_1_n_6\,
      O(0) => \us_counter_reg[7]_i_1_n_7\,
      S(3 downto 0) => \^current_time\(7 downto 4)
    );
\us_counter_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[11]_i_1_n_7\,
      Q => \^current_time\(8),
      R => reset
    );
\us_counter_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => \us_counter_reg[11]_i_1_n_6\,
      Q => \^current_time\(9),
      R => reset
    );
\us_local[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => us_local(0),
      O => us_local_0(0)
    );
\us_local[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(10),
      O => us_local_0(10)
    );
\us_local[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(11),
      O => us_local_0(11)
    );
\us_local[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(12),
      O => us_local_0(12)
    );
\us_local[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(13),
      O => us_local_0(13)
    );
\us_local[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(14),
      O => us_local_0(14)
    );
\us_local[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(15),
      O => us_local_0(15)
    );
\us_local[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(16),
      O => us_local_0(16)
    );
\us_local[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(17),
      O => us_local_0(17)
    );
\us_local[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(18),
      O => us_local_0(18)
    );
\us_local[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(19),
      O => us_local_0(19)
    );
\us_local[19]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FD"
    )
        port map (
      I0 => us_local(14),
      I1 => us_local(11),
      I2 => us_local(13),
      O => \us_local[19]_i_2_n_0\
    );
\us_local[19]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFDF"
    )
        port map (
      I0 => us_local(16),
      I1 => us_local(12),
      I2 => us_local(18),
      I3 => us_local(6),
      O => \us_local[19]_i_3_n_0\
    );
\us_local[19]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000800"
    )
        port map (
      I0 => us_local(17),
      I1 => us_local(19),
      I2 => us_local(10),
      I3 => us_local(9),
      I4 => us_local(7),
      I5 => us_local(8),
      O => \us_local[19]_i_4_n_0\
    );
\us_local[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(1),
      O => us_local_0(1)
    );
\us_local[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(2),
      O => us_local_0(2)
    );
\us_local[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(3),
      O => us_local_0(3)
    );
\us_local[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(4),
      O => us_local_0(4)
    );
\us_local[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(5),
      O => us_local_0(5)
    );
\us_local[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(6),
      O => us_local_0(6)
    );
\us_local[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(7),
      O => us_local_0(7)
    );
\us_local[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(8),
      O => us_local_0(8)
    );
\us_local[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => \us_local[19]_i_2_n_0\,
      I1 => \us_local[19]_i_3_n_0\,
      I2 => \us_local[19]_i_4_n_0\,
      I3 => internal_pps_reg_i_3_n_0,
      I4 => us_local(15),
      I5 => data0(9),
      O => us_local_0(9)
    );
\us_local_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(0),
      Q => us_local(0),
      R => reset
    );
\us_local_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(10),
      Q => us_local(10),
      R => reset
    );
\us_local_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(11),
      Q => us_local(11),
      R => reset
    );
\us_local_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(12),
      Q => us_local(12),
      R => reset
    );
\us_local_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(13),
      Q => us_local(13),
      R => reset
    );
\us_local_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(14),
      Q => us_local(14),
      R => reset
    );
\us_local_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(15),
      Q => us_local(15),
      R => reset
    );
\us_local_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(16),
      Q => us_local(16),
      R => reset
    );
\us_local_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(17),
      Q => us_local(17),
      R => reset
    );
\us_local_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(18),
      Q => us_local(18),
      R => reset
    );
\us_local_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(19),
      Q => us_local(19),
      R => reset
    );
\us_local_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(1),
      Q => us_local(1),
      R => reset
    );
\us_local_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(2),
      Q => us_local(2),
      R => reset
    );
\us_local_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(3),
      Q => us_local(3),
      R => reset
    );
\us_local_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(4),
      Q => us_local(4),
      R => reset
    );
\us_local_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(5),
      Q => us_local(5),
      R => reset
    );
\us_local_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(6),
      Q => us_local(6),
      R => reset
    );
\us_local_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(7),
      Q => us_local(7),
      R => reset
    );
\us_local_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(8),
      Q => us_local(8),
      R => reset
    );
\us_local_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => clk_1mhz_en,
      D => us_local_0(9),
      Q => us_local(9),
      R => reset
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity board_hardware_pll_0_2 is
  port (
    sys_clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    pps_valid : in STD_LOGIC;
    current_time : out STD_LOGIC_VECTOR ( 63 downto 0 );
    internal_pps : out STD_LOGIC;
    nco_msb : out STD_LOGIC;
    phase_error : out STD_LOGIC_VECTOR ( 31 downto 0 );
    nco_frequency : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of board_hardware_pll_0_2 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of board_hardware_pll_0_2 : entity is "board_hardware_pll_0_2,hardware_pll,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of board_hardware_pll_0_2 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of board_hardware_pll_0_2 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of board_hardware_pll_0_2 : entity is "hardware_pll,Vivado 2025.1.1";
end board_hardware_pll_0_2;

architecture STRUCTURE of board_hardware_pll_0_2 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^nco_frequency\ : STD_LOGIC_VECTOR ( 31 downto 6 );
  signal \^phase_error\ : STD_LOGIC_VECTOR ( 19 downto 0 );
  attribute x_interface_info : string;
  attribute x_interface_info of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute x_interface_mode : string;
  attribute x_interface_mode of reset : signal is "slave reset";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute x_interface_info of sys_clk : signal is "xilinx.com:signal:clock:1.0 sys_clk CLK";
  attribute x_interface_mode of sys_clk : signal is "slave sys_clk";
  attribute x_interface_parameter of sys_clk : signal is "XIL_INTERFACENAME sys_clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
begin
  nco_frequency(31 downto 6) <= \^nco_frequency\(31 downto 6);
  nco_frequency(5) <= \<const1>\;
  nco_frequency(4) <= \<const0>\;
  nco_frequency(3) <= \<const1>\;
  nco_frequency(2) <= \<const0>\;
  nco_frequency(1) <= \<const0>\;
  nco_frequency(0) <= \<const0>\;
  phase_error(31) <= \<const0>\;
  phase_error(30) <= \<const0>\;
  phase_error(29) <= \<const0>\;
  phase_error(28) <= \<const0>\;
  phase_error(27) <= \<const0>\;
  phase_error(26) <= \<const0>\;
  phase_error(25) <= \<const0>\;
  phase_error(24) <= \<const0>\;
  phase_error(23) <= \<const0>\;
  phase_error(22) <= \<const0>\;
  phase_error(21) <= \<const0>\;
  phase_error(20) <= \<const0>\;
  phase_error(19 downto 0) <= \^phase_error\(19 downto 0);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.board_hardware_pll_0_2_hardware_pll
     port map (
      current_time(63 downto 0) => current_time(63 downto 0),
      internal_pps => internal_pps,
      nco_frequency(25 downto 0) => \^nco_frequency\(31 downto 6),
      nco_msb => nco_msb,
      phase_error(19 downto 0) => \^phase_error\(19 downto 0),
      pps_valid => pps_valid,
      reset => reset,
      sys_clk => sys_clk
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
end STRUCTURE;
