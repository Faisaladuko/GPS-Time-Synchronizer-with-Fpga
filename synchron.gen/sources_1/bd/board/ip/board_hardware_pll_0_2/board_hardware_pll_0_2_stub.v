// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Sat Dec 13 23:54:58 2025
// Host        : DESKTOP-44QBMCF running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/Faisal/synchron/synchron.gen/sources_1/bd/board/ip/board_hardware_pll_0_2/board_hardware_pll_0_2_stub.v
// Design      : board_hardware_pll_0_2
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "board_hardware_pll_0_2,hardware_pll,{}" *) (* core_generation_info = "board_hardware_pll_0_2,hardware_pll,{x_ipProduct=Vivado 2025.1.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=hardware_pll,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "hardware_pll,Vivado 2025.1.1" *) 
module board_hardware_pll_0_2(sys_clk, reset, pps_valid, current_time, 
  internal_pps, nco_msb, phase_error, nco_frequency)
/* synthesis syn_black_box black_box_pad_pin="reset,pps_valid,current_time[63:0],internal_pps,nco_msb,phase_error[31:0],nco_frequency[31:0]" */
/* synthesis syn_force_seq_prim="sys_clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 sys_clk CLK" *) (* x_interface_mode = "slave sys_clk" *) (* x_interface_parameter = "XIL_INTERFACENAME sys_clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input sys_clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 reset RST" *) (* x_interface_mode = "slave reset" *) (* x_interface_parameter = "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input reset;
  input pps_valid;
  output [63:0]current_time;
  output internal_pps;
  output nco_msb;
  output [31:0]phase_error;
  output [31:0]nco_frequency;
endmodule
