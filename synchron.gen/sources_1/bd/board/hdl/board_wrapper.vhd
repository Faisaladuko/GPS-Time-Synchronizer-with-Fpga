--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
--Date        : Sat Dec 13 23:53:20 2025
--Host        : DESKTOP-44QBMCF running 64-bit major release  (build 9200)
--Command     : generate_target board_wrapper.bd
--Design      : board_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity board_wrapper is
  port (
    pps_in : in STD_LOGIC;
    ppus_out : out STD_LOGIC;
    reset : in STD_LOGIC;
    sys_clk : in STD_LOGIC
  );
end board_wrapper;

architecture STRUCTURE of board_wrapper is
  component board is
  port (
    sys_clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    pps_in : in STD_LOGIC;
    ppus_out : out STD_LOGIC
  );
  end component board;
begin
board_i: component board
     port map (
      pps_in => pps_in,
      ppus_out => ppus_out,
      reset => reset,
      sys_clk => sys_clk
    );
end STRUCTURE;
