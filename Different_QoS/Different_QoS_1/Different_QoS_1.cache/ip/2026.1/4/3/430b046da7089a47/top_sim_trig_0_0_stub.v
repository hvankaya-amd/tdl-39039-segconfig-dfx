// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Mon Nov 23 02:19:13 2026
// Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ top_sim_trig_0_0_stub.v
// Design      : top_sim_trig_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc2ve3858-ssva2112-2MP-e-S
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CORE_GENERATION_INFO = "top_sim_trig_0_0,sim_trig_v1_0_18_16,{component_name=top_sim_trig_0_0,x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=sim_trig,x_ipVersion=1.0}" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(pclk, rst_n, trig_00, all_done_00, m_ready_0, 
  m_addr_strobe_0, m_read_data_0, m_write_strobe_0, m_read_strobe_0, m_address_0, 
  m_write_data_0)
/* synthesis syn_black_box black_box_pad_pin="rst_n,trig_00,all_done_00,m_ready_0,m_addr_strobe_0,m_read_data_0[31:0],m_write_strobe_0,m_read_strobe_0,m_address_0[29:0],m_write_data_0[31:0]" */
/* synthesis syn_force_seq_prim="pclk" */;
  input pclk /* synthesis syn_isclock = 1 */;
  input rst_n;
  output trig_00;
  input all_done_00;
  input m_ready_0;
  output m_addr_strobe_0;
  input [31:0]m_read_data_0;
  output m_write_strobe_0;
  output m_read_strobe_0;
  output [29:0]m_address_0;
  output [31:0]m_write_data_0;
endmodule
