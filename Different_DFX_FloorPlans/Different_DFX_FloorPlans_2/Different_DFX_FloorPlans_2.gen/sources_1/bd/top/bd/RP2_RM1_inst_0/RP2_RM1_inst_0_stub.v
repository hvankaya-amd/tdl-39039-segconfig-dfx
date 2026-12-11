// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Nov 10 22:34:29 2026
// Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode synth_stub
//               /group/bcapps/hvankaya/TDL-39039/Different_DFX_FloorPlans/Different_DFX_FloorPlans_2/Different_DFX_FloorPlans_2.gen/sources_1/bd/top/bd/RP2_RM1_inst_0/RP2_RM1_inst_0_stub.v
// Design      : RP2_RM1_inst_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc2ve3858-ssva2112-2MP-e-S
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CORE_GENERATION_INFO = "RP2_RM1_inst_0,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=RP2_RM1_inst_0,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "RP2_RM1_inst_0.hwdef" *) 
module RP2_RM1_inst_0(M00_INI_internoc, aclk0, core_ext_start, 
  core_ext_stop, s_axi_aresetn)
/* synthesis syn_black_box black_box_pad_pin="M00_INI_internoc[0:0],aclk0,core_ext_start,core_ext_stop,s_axi_aresetn" */;
  (* X_INTERFACE_INFO = "xilinx.com:interface:inimm:1.0 M00_INI INTERNOC" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_INI, ADDR_WIDTH 64, COMPUTED_STRATEGY driver, INI_STRATEGY driver" *) output [0:0]M00_INI_internoc;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK0, ASSOCIATED_RESET s_axi_aresetn, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk0;
  input core_ext_start;
  input core_ext_stop;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S_AXI_ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input s_axi_aresetn;
endmodule
