-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
-- Date        : Sat Dec 13 23:54:56 2025
-- Host        : DESKTOP-44QBMCF running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/Faisal/synchron/synchron.gen/sources_1/bd/board/ip/board_pps_capture_0_0/board_pps_capture_0_0_sim_netlist.vhdl
-- Design      : board_pps_capture_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity board_pps_capture_0_0_pps_capture is
  port (
    pps_valid : out STD_LOGIC;
    holdover : out STD_LOGIC;
    reset : in STD_LOGIC;
    pps_in : in STD_LOGIC;
    sys_clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of board_pps_capture_0_0_pps_capture : entity is "pps_capture";
end board_pps_capture_0_0_pps_capture;

architecture STRUCTURE of board_pps_capture_0_0_pps_capture is
  signal \^holdover\ : STD_LOGIC;
  signal holdover_int_i_10_n_0 : STD_LOGIC;
  signal holdover_int_i_1_n_0 : STD_LOGIC;
  signal holdover_int_i_3_n_0 : STD_LOGIC;
  signal holdover_int_i_4_n_0 : STD_LOGIC;
  signal holdover_int_i_5_n_0 : STD_LOGIC;
  signal holdover_int_i_6_n_0 : STD_LOGIC;
  signal holdover_int_i_7_n_0 : STD_LOGIC;
  signal holdover_int_i_8_n_0 : STD_LOGIC;
  signal holdover_int_i_9_n_0 : STD_LOGIC;
  signal pps_prev : STD_LOGIC;
  signal pps_sync1 : STD_LOGIC;
  signal pps_sync2 : STD_LOGIC;
  signal pps_valid0 : STD_LOGIC;
  signal pps_valid_i_1_n_0 : STD_LOGIC;
  signal pps_valid_i_2_n_0 : STD_LOGIC;
  signal pps_valid_i_3_n_0 : STD_LOGIC;
  signal pps_valid_i_4_n_0 : STD_LOGIC;
  signal pps_valid_i_5_n_0 : STD_LOGIC;
  signal pps_valid_i_6_n_0 : STD_LOGIC;
  signal pps_valid_i_7_n_0 : STD_LOGIC;
  signal \second_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \second_count[0]_i_3_n_0\ : STD_LOGIC;
  signal second_count_reg : STD_LOGIC_VECTOR ( 26 downto 0 );
  signal \second_count_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \second_count_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \second_count_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \second_count_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \second_count_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \second_count_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \second_count_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \second_count_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \second_count_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \second_count_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \second_count_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \second_count_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \second_count_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \second_count_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \second_count_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \second_count_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \second_count_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \second_count_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \second_count_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \second_count_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \second_count_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \second_count_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \second_count_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \second_count_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \second_count_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \second_count_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \second_count_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \second_count_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \second_count_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \second_count_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \second_count_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \second_count_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \second_count_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \second_count_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \second_count_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \second_count_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \second_count_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \second_count_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \second_count_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \second_count_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \second_count_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \second_count_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \second_count_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \second_count_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \second_count_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \second_count_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \second_count_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \second_count_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \second_count_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \second_count_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \second_count_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \second_count_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \second_count_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal sel : STD_LOGIC;
  signal \timeout_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \timeout_count[0]_i_4_n_0\ : STD_LOGIC;
  signal \timeout_count[0]_i_5_n_0\ : STD_LOGIC;
  signal \timeout_count[0]_i_6_n_0\ : STD_LOGIC;
  signal \timeout_count[0]_i_7_n_0\ : STD_LOGIC;
  signal \timeout_count[0]_i_8_n_0\ : STD_LOGIC;
  signal \timeout_count[0]_i_9_n_0\ : STD_LOGIC;
  signal timeout_count_reg : STD_LOGIC_VECTOR ( 27 downto 0 );
  signal \timeout_count_reg[0]_i_3_n_0\ : STD_LOGIC;
  signal \timeout_count_reg[0]_i_3_n_1\ : STD_LOGIC;
  signal \timeout_count_reg[0]_i_3_n_2\ : STD_LOGIC;
  signal \timeout_count_reg[0]_i_3_n_3\ : STD_LOGIC;
  signal \timeout_count_reg[0]_i_3_n_4\ : STD_LOGIC;
  signal \timeout_count_reg[0]_i_3_n_5\ : STD_LOGIC;
  signal \timeout_count_reg[0]_i_3_n_6\ : STD_LOGIC;
  signal \timeout_count_reg[0]_i_3_n_7\ : STD_LOGIC;
  signal \timeout_count_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \timeout_count_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \timeout_count_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \timeout_count_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \timeout_count_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \timeout_count_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \timeout_count_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \timeout_count_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \timeout_count_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \timeout_count_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \timeout_count_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \timeout_count_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \timeout_count_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \timeout_count_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \timeout_count_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \timeout_count_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \timeout_count_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \timeout_count_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \timeout_count_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \timeout_count_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \timeout_count_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \timeout_count_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \timeout_count_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \timeout_count_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \timeout_count_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \timeout_count_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \timeout_count_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \timeout_count_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \timeout_count_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \timeout_count_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \timeout_count_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \timeout_count_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \timeout_count_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \timeout_count_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \timeout_count_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \timeout_count_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \timeout_count_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \timeout_count_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \timeout_count_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \timeout_count_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \timeout_count_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \timeout_count_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \timeout_count_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \timeout_count_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \timeout_count_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \timeout_count_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \timeout_count_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \NLW_second_count_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_second_count_reg[24]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_timeout_count_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of holdover_int_i_2 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of holdover_int_i_9 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of pps_valid_i_1 : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \second_count_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \second_count_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \second_count_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \second_count_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \second_count_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \second_count_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \second_count_reg[8]_i_1\ : label is 11;
  attribute SOFT_HLUTNM of \timeout_count[0]_i_9\ : label is "soft_lutpair1";
  attribute ADDER_THRESHOLD of \timeout_count_reg[0]_i_3\ : label is 11;
  attribute ADDER_THRESHOLD of \timeout_count_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \timeout_count_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \timeout_count_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \timeout_count_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \timeout_count_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \timeout_count_reg[8]_i_1\ : label is 11;
begin
  holdover <= \^holdover\;
holdover_int_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5555555555550054"
    )
        port map (
      I0 => pps_valid0,
      I1 => holdover_int_i_3_n_0,
      I2 => timeout_count_reg(24),
      I3 => holdover_int_i_4_n_0,
      I4 => timeout_count_reg(27),
      I5 => \^holdover\,
      O => holdover_int_i_1_n_0
    );
holdover_int_i_10: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => timeout_count_reg(13),
      I1 => timeout_count_reg(12),
      O => holdover_int_i_10_n_0
    );
holdover_int_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => pps_sync2,
      I1 => pps_prev,
      O => pps_valid0
    );
holdover_int_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"88888888AAA8AAAA"
    )
        port map (
      I0 => timeout_count_reg(23),
      I1 => holdover_int_i_5_n_0,
      I2 => timeout_count_reg(16),
      I3 => timeout_count_reg(15),
      I4 => holdover_int_i_6_n_0,
      I5 => holdover_int_i_7_n_0,
      O => holdover_int_i_3_n_0
    );
holdover_int_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => timeout_count_reg(26),
      I1 => timeout_count_reg(25),
      O => holdover_int_i_4_n_0
    );
holdover_int_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => timeout_count_reg(22),
      I1 => timeout_count_reg(20),
      I2 => timeout_count_reg(21),
      O => holdover_int_i_5_n_0
    );
holdover_int_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF4445FFFF"
    )
        port map (
      I0 => timeout_count_reg(11),
      I1 => \timeout_count[0]_i_4_n_0\,
      I2 => holdover_int_i_8_n_0,
      I3 => holdover_int_i_9_n_0,
      I4 => timeout_count_reg(14),
      I5 => holdover_int_i_10_n_0,
      O => holdover_int_i_6_n_0
    );
holdover_int_i_7: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => timeout_count_reg(17),
      I1 => timeout_count_reg(18),
      I2 => timeout_count_reg(19),
      O => holdover_int_i_7_n_0
    );
holdover_int_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => timeout_count_reg(5),
      I1 => timeout_count_reg(0),
      I2 => timeout_count_reg(1),
      I3 => timeout_count_reg(6),
      O => holdover_int_i_8_n_0
    );
holdover_int_i_9: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => timeout_count_reg(3),
      I1 => timeout_count_reg(2),
      I2 => timeout_count_reg(4),
      O => holdover_int_i_9_n_0
    );
holdover_int_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => holdover_int_i_1_n_0,
      Q => \^holdover\,
      S => reset
    );
pps_prev_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => pps_sync2,
      Q => pps_prev,
      R => reset
    );
pps_sync1_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => pps_in,
      Q => pps_sync1,
      R => reset
    );
pps_sync2_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => pps_sync1,
      Q => pps_sync2,
      R => reset
    );
pps_valid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D0FFD0D0"
    )
        port map (
      I0 => pps_valid_i_2_n_0,
      I1 => second_count_reg(25),
      I2 => second_count_reg(26),
      I3 => pps_prev,
      I4 => pps_sync2,
      O => pps_valid_i_1_n_0
    );
pps_valid_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAABFBBBFBF"
    )
        port map (
      I0 => pps_valid_i_3_n_0,
      I1 => second_count_reg(18),
      I2 => second_count_reg(17),
      I3 => pps_valid_i_4_n_0,
      I4 => pps_valid_i_5_n_0,
      I5 => second_count_reg(19),
      O => pps_valid_i_2_n_0
    );
pps_valid_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => second_count_reg(23),
      I1 => second_count_reg(24),
      I2 => second_count_reg(21),
      I3 => second_count_reg(20),
      I4 => second_count_reg(22),
      O => pps_valid_i_3_n_0
    );
pps_valid_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => second_count_reg(13),
      I1 => second_count_reg(14),
      I2 => second_count_reg(15),
      I3 => second_count_reg(16),
      O => pps_valid_i_4_n_0
    );
pps_valid_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF40000000"
    )
        port map (
      I0 => pps_valid_i_6_n_0,
      I1 => second_count_reg(1),
      I2 => second_count_reg(3),
      I3 => second_count_reg(6),
      I4 => second_count_reg(0),
      I5 => pps_valid_i_7_n_0,
      O => pps_valid_i_5_n_0
    );
pps_valid_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => second_count_reg(5),
      I1 => second_count_reg(7),
      I2 => second_count_reg(2),
      I3 => second_count_reg(4),
      O => pps_valid_i_6_n_0
    );
pps_valid_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => second_count_reg(10),
      I1 => second_count_reg(12),
      I2 => second_count_reg(9),
      I3 => second_count_reg(8),
      I4 => second_count_reg(11),
      O => pps_valid_i_7_n_0
    );
pps_valid_reg: unisim.vcomponents.FDRE
     port map (
      C => sys_clk,
      CE => '1',
      D => pps_valid_i_1_n_0,
      Q => pps_valid,
      R => reset
    );
\second_count[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF2FFF2F2F2F2"
    )
        port map (
      I0 => pps_sync2,
      I1 => pps_prev,
      I2 => reset,
      I3 => pps_valid_i_2_n_0,
      I4 => second_count_reg(25),
      I5 => second_count_reg(26),
      O => \second_count[0]_i_1_n_0\
    );
\second_count[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => second_count_reg(0),
      O => \second_count[0]_i_3_n_0\
    );
\second_count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[0]_i_2_n_7\,
      Q => second_count_reg(0),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \second_count_reg[0]_i_2_n_0\,
      CO(2) => \second_count_reg[0]_i_2_n_1\,
      CO(1) => \second_count_reg[0]_i_2_n_2\,
      CO(0) => \second_count_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \second_count_reg[0]_i_2_n_4\,
      O(2) => \second_count_reg[0]_i_2_n_5\,
      O(1) => \second_count_reg[0]_i_2_n_6\,
      O(0) => \second_count_reg[0]_i_2_n_7\,
      S(3 downto 1) => second_count_reg(3 downto 1),
      S(0) => \second_count[0]_i_3_n_0\
    );
\second_count_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[8]_i_1_n_5\,
      Q => second_count_reg(10),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[8]_i_1_n_4\,
      Q => second_count_reg(11),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[12]_i_1_n_7\,
      Q => second_count_reg(12),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \second_count_reg[8]_i_1_n_0\,
      CO(3) => \second_count_reg[12]_i_1_n_0\,
      CO(2) => \second_count_reg[12]_i_1_n_1\,
      CO(1) => \second_count_reg[12]_i_1_n_2\,
      CO(0) => \second_count_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \second_count_reg[12]_i_1_n_4\,
      O(2) => \second_count_reg[12]_i_1_n_5\,
      O(1) => \second_count_reg[12]_i_1_n_6\,
      O(0) => \second_count_reg[12]_i_1_n_7\,
      S(3 downto 0) => second_count_reg(15 downto 12)
    );
\second_count_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[12]_i_1_n_6\,
      Q => second_count_reg(13),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[12]_i_1_n_5\,
      Q => second_count_reg(14),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[12]_i_1_n_4\,
      Q => second_count_reg(15),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[16]_i_1_n_7\,
      Q => second_count_reg(16),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \second_count_reg[12]_i_1_n_0\,
      CO(3) => \second_count_reg[16]_i_1_n_0\,
      CO(2) => \second_count_reg[16]_i_1_n_1\,
      CO(1) => \second_count_reg[16]_i_1_n_2\,
      CO(0) => \second_count_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \second_count_reg[16]_i_1_n_4\,
      O(2) => \second_count_reg[16]_i_1_n_5\,
      O(1) => \second_count_reg[16]_i_1_n_6\,
      O(0) => \second_count_reg[16]_i_1_n_7\,
      S(3 downto 0) => second_count_reg(19 downto 16)
    );
\second_count_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[16]_i_1_n_6\,
      Q => second_count_reg(17),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[16]_i_1_n_5\,
      Q => second_count_reg(18),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[16]_i_1_n_4\,
      Q => second_count_reg(19),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[0]_i_2_n_6\,
      Q => second_count_reg(1),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[20]_i_1_n_7\,
      Q => second_count_reg(20),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \second_count_reg[16]_i_1_n_0\,
      CO(3) => \second_count_reg[20]_i_1_n_0\,
      CO(2) => \second_count_reg[20]_i_1_n_1\,
      CO(1) => \second_count_reg[20]_i_1_n_2\,
      CO(0) => \second_count_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \second_count_reg[20]_i_1_n_4\,
      O(2) => \second_count_reg[20]_i_1_n_5\,
      O(1) => \second_count_reg[20]_i_1_n_6\,
      O(0) => \second_count_reg[20]_i_1_n_7\,
      S(3 downto 0) => second_count_reg(23 downto 20)
    );
\second_count_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[20]_i_1_n_6\,
      Q => second_count_reg(21),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[20]_i_1_n_5\,
      Q => second_count_reg(22),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[20]_i_1_n_4\,
      Q => second_count_reg(23),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[24]_i_1_n_7\,
      Q => second_count_reg(24),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \second_count_reg[20]_i_1_n_0\,
      CO(3 downto 2) => \NLW_second_count_reg[24]_i_1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \second_count_reg[24]_i_1_n_2\,
      CO(0) => \second_count_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_second_count_reg[24]_i_1_O_UNCONNECTED\(3),
      O(2) => \second_count_reg[24]_i_1_n_5\,
      O(1) => \second_count_reg[24]_i_1_n_6\,
      O(0) => \second_count_reg[24]_i_1_n_7\,
      S(3) => '0',
      S(2 downto 0) => second_count_reg(26 downto 24)
    );
\second_count_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[24]_i_1_n_6\,
      Q => second_count_reg(25),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[24]_i_1_n_5\,
      Q => second_count_reg(26),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[0]_i_2_n_5\,
      Q => second_count_reg(2),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[0]_i_2_n_4\,
      Q => second_count_reg(3),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[4]_i_1_n_7\,
      Q => second_count_reg(4),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \second_count_reg[0]_i_2_n_0\,
      CO(3) => \second_count_reg[4]_i_1_n_0\,
      CO(2) => \second_count_reg[4]_i_1_n_1\,
      CO(1) => \second_count_reg[4]_i_1_n_2\,
      CO(0) => \second_count_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \second_count_reg[4]_i_1_n_4\,
      O(2) => \second_count_reg[4]_i_1_n_5\,
      O(1) => \second_count_reg[4]_i_1_n_6\,
      O(0) => \second_count_reg[4]_i_1_n_7\,
      S(3 downto 0) => second_count_reg(7 downto 4)
    );
\second_count_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[4]_i_1_n_6\,
      Q => second_count_reg(5),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[4]_i_1_n_5\,
      Q => second_count_reg(6),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[4]_i_1_n_4\,
      Q => second_count_reg(7),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[8]_i_1_n_7\,
      Q => second_count_reg(8),
      R => \second_count[0]_i_1_n_0\
    );
\second_count_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \second_count_reg[4]_i_1_n_0\,
      CO(3) => \second_count_reg[8]_i_1_n_0\,
      CO(2) => \second_count_reg[8]_i_1_n_1\,
      CO(1) => \second_count_reg[8]_i_1_n_2\,
      CO(0) => \second_count_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \second_count_reg[8]_i_1_n_4\,
      O(2) => \second_count_reg[8]_i_1_n_5\,
      O(1) => \second_count_reg[8]_i_1_n_6\,
      O(0) => \second_count_reg[8]_i_1_n_7\,
      S(3 downto 0) => second_count_reg(11 downto 8)
    );
\second_count_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => '1',
      D => \second_count_reg[8]_i_1_n_6\,
      Q => second_count_reg(9),
      R => \second_count[0]_i_1_n_0\
    );
\timeout_count[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => reset,
      I1 => pps_prev,
      I2 => pps_sync2,
      O => \timeout_count[0]_i_1_n_0\
    );
\timeout_count[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFBFFF"
    )
        port map (
      I0 => \timeout_count[0]_i_4_n_0\,
      I1 => timeout_count_reg(19),
      I2 => timeout_count_reg(18),
      I3 => timeout_count_reg(17),
      I4 => \timeout_count[0]_i_5_n_0\,
      I5 => \timeout_count[0]_i_6_n_0\,
      O => sel
    );
\timeout_count[0]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => timeout_count_reg(8),
      I1 => timeout_count_reg(9),
      I2 => timeout_count_reg(7),
      I3 => timeout_count_reg(10),
      O => \timeout_count[0]_i_4_n_0\
    );
\timeout_count[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF7FFFFFFF"
    )
        port map (
      I0 => timeout_count_reg(23),
      I1 => timeout_count_reg(16),
      I2 => timeout_count_reg(24),
      I3 => timeout_count_reg(27),
      I4 => timeout_count_reg(11),
      I5 => holdover_int_i_4_n_0,
      O => \timeout_count[0]_i_5_n_0\
    );
\timeout_count[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \timeout_count[0]_i_8_n_0\,
      I1 => \timeout_count[0]_i_9_n_0\,
      I2 => timeout_count_reg(5),
      I3 => timeout_count_reg(14),
      I4 => timeout_count_reg(15),
      I5 => timeout_count_reg(0),
      O => \timeout_count[0]_i_6_n_0\
    );
\timeout_count[0]_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => timeout_count_reg(0),
      O => \timeout_count[0]_i_7_n_0\
    );
\timeout_count[0]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => timeout_count_reg(12),
      I1 => timeout_count_reg(13),
      I2 => timeout_count_reg(6),
      I3 => timeout_count_reg(1),
      I4 => timeout_count_reg(22),
      I5 => timeout_count_reg(20),
      O => \timeout_count[0]_i_8_n_0\
    );
\timeout_count[0]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => timeout_count_reg(2),
      I1 => timeout_count_reg(21),
      I2 => timeout_count_reg(3),
      I3 => timeout_count_reg(4),
      O => \timeout_count[0]_i_9_n_0\
    );
\timeout_count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[0]_i_3_n_7\,
      Q => timeout_count_reg(0),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[0]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \timeout_count_reg[0]_i_3_n_0\,
      CO(2) => \timeout_count_reg[0]_i_3_n_1\,
      CO(1) => \timeout_count_reg[0]_i_3_n_2\,
      CO(0) => \timeout_count_reg[0]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \timeout_count_reg[0]_i_3_n_4\,
      O(2) => \timeout_count_reg[0]_i_3_n_5\,
      O(1) => \timeout_count_reg[0]_i_3_n_6\,
      O(0) => \timeout_count_reg[0]_i_3_n_7\,
      S(3 downto 1) => timeout_count_reg(3 downto 1),
      S(0) => \timeout_count[0]_i_7_n_0\
    );
\timeout_count_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[8]_i_1_n_5\,
      Q => timeout_count_reg(10),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[8]_i_1_n_4\,
      Q => timeout_count_reg(11),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[12]_i_1_n_7\,
      Q => timeout_count_reg(12),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timeout_count_reg[8]_i_1_n_0\,
      CO(3) => \timeout_count_reg[12]_i_1_n_0\,
      CO(2) => \timeout_count_reg[12]_i_1_n_1\,
      CO(1) => \timeout_count_reg[12]_i_1_n_2\,
      CO(0) => \timeout_count_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timeout_count_reg[12]_i_1_n_4\,
      O(2) => \timeout_count_reg[12]_i_1_n_5\,
      O(1) => \timeout_count_reg[12]_i_1_n_6\,
      O(0) => \timeout_count_reg[12]_i_1_n_7\,
      S(3 downto 0) => timeout_count_reg(15 downto 12)
    );
\timeout_count_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[12]_i_1_n_6\,
      Q => timeout_count_reg(13),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[12]_i_1_n_5\,
      Q => timeout_count_reg(14),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[12]_i_1_n_4\,
      Q => timeout_count_reg(15),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[16]_i_1_n_7\,
      Q => timeout_count_reg(16),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timeout_count_reg[12]_i_1_n_0\,
      CO(3) => \timeout_count_reg[16]_i_1_n_0\,
      CO(2) => \timeout_count_reg[16]_i_1_n_1\,
      CO(1) => \timeout_count_reg[16]_i_1_n_2\,
      CO(0) => \timeout_count_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timeout_count_reg[16]_i_1_n_4\,
      O(2) => \timeout_count_reg[16]_i_1_n_5\,
      O(1) => \timeout_count_reg[16]_i_1_n_6\,
      O(0) => \timeout_count_reg[16]_i_1_n_7\,
      S(3 downto 0) => timeout_count_reg(19 downto 16)
    );
\timeout_count_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[16]_i_1_n_6\,
      Q => timeout_count_reg(17),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[16]_i_1_n_5\,
      Q => timeout_count_reg(18),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[16]_i_1_n_4\,
      Q => timeout_count_reg(19),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[0]_i_3_n_6\,
      Q => timeout_count_reg(1),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[20]_i_1_n_7\,
      Q => timeout_count_reg(20),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timeout_count_reg[16]_i_1_n_0\,
      CO(3) => \timeout_count_reg[20]_i_1_n_0\,
      CO(2) => \timeout_count_reg[20]_i_1_n_1\,
      CO(1) => \timeout_count_reg[20]_i_1_n_2\,
      CO(0) => \timeout_count_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timeout_count_reg[20]_i_1_n_4\,
      O(2) => \timeout_count_reg[20]_i_1_n_5\,
      O(1) => \timeout_count_reg[20]_i_1_n_6\,
      O(0) => \timeout_count_reg[20]_i_1_n_7\,
      S(3 downto 0) => timeout_count_reg(23 downto 20)
    );
\timeout_count_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[20]_i_1_n_6\,
      Q => timeout_count_reg(21),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[20]_i_1_n_5\,
      Q => timeout_count_reg(22),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[20]_i_1_n_4\,
      Q => timeout_count_reg(23),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[24]_i_1_n_7\,
      Q => timeout_count_reg(24),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timeout_count_reg[20]_i_1_n_0\,
      CO(3) => \NLW_timeout_count_reg[24]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \timeout_count_reg[24]_i_1_n_1\,
      CO(1) => \timeout_count_reg[24]_i_1_n_2\,
      CO(0) => \timeout_count_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timeout_count_reg[24]_i_1_n_4\,
      O(2) => \timeout_count_reg[24]_i_1_n_5\,
      O(1) => \timeout_count_reg[24]_i_1_n_6\,
      O(0) => \timeout_count_reg[24]_i_1_n_7\,
      S(3 downto 0) => timeout_count_reg(27 downto 24)
    );
\timeout_count_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[24]_i_1_n_6\,
      Q => timeout_count_reg(25),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[24]_i_1_n_5\,
      Q => timeout_count_reg(26),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[24]_i_1_n_4\,
      Q => timeout_count_reg(27),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[0]_i_3_n_5\,
      Q => timeout_count_reg(2),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[0]_i_3_n_4\,
      Q => timeout_count_reg(3),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[4]_i_1_n_7\,
      Q => timeout_count_reg(4),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timeout_count_reg[0]_i_3_n_0\,
      CO(3) => \timeout_count_reg[4]_i_1_n_0\,
      CO(2) => \timeout_count_reg[4]_i_1_n_1\,
      CO(1) => \timeout_count_reg[4]_i_1_n_2\,
      CO(0) => \timeout_count_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timeout_count_reg[4]_i_1_n_4\,
      O(2) => \timeout_count_reg[4]_i_1_n_5\,
      O(1) => \timeout_count_reg[4]_i_1_n_6\,
      O(0) => \timeout_count_reg[4]_i_1_n_7\,
      S(3 downto 0) => timeout_count_reg(7 downto 4)
    );
\timeout_count_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[4]_i_1_n_6\,
      Q => timeout_count_reg(5),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[4]_i_1_n_5\,
      Q => timeout_count_reg(6),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[4]_i_1_n_4\,
      Q => timeout_count_reg(7),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[8]_i_1_n_7\,
      Q => timeout_count_reg(8),
      R => \timeout_count[0]_i_1_n_0\
    );
\timeout_count_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timeout_count_reg[4]_i_1_n_0\,
      CO(3) => \timeout_count_reg[8]_i_1_n_0\,
      CO(2) => \timeout_count_reg[8]_i_1_n_1\,
      CO(1) => \timeout_count_reg[8]_i_1_n_2\,
      CO(0) => \timeout_count_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \timeout_count_reg[8]_i_1_n_4\,
      O(2) => \timeout_count_reg[8]_i_1_n_5\,
      O(1) => \timeout_count_reg[8]_i_1_n_6\,
      O(0) => \timeout_count_reg[8]_i_1_n_7\,
      S(3 downto 0) => timeout_count_reg(11 downto 8)
    );
\timeout_count_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => sys_clk,
      CE => sel,
      D => \timeout_count_reg[8]_i_1_n_6\,
      Q => timeout_count_reg(9),
      R => \timeout_count[0]_i_1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity board_pps_capture_0_0 is
  port (
    sys_clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    pps_in : in STD_LOGIC;
    pps_valid : out STD_LOGIC;
    holdover : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of board_pps_capture_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of board_pps_capture_0_0 : entity is "board_pps_capture_0_0,pps_capture,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of board_pps_capture_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of board_pps_capture_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of board_pps_capture_0_0 : entity is "pps_capture,Vivado 2025.1.1";
end board_pps_capture_0_0;

architecture STRUCTURE of board_pps_capture_0_0 is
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
U0: entity work.board_pps_capture_0_0_pps_capture
     port map (
      holdover => holdover,
      pps_in => pps_in,
      pps_valid => pps_valid,
      reset => reset,
      sys_clk => sys_clk
    );
end STRUCTURE;
