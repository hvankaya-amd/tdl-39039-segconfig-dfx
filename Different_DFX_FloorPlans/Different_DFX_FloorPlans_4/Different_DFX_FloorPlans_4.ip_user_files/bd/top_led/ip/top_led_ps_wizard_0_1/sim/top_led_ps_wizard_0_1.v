// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:ip:ps_wizard:1.0
// IP Revision: 9

`timescale 1ns/1ps

(* DowngradeIPIdentifiedWarnings = "yes" *)
(* DONT_TOUCH = "true" *)
module top_led_ps_wizard_0_1 (
  pl0_ref_clk,
  pl0_resetn,
  fpd_axi_noc0_clk,
  fpd_axi_noc1_clk,
  fpd_axi_noc2_clk,
  fpd_axi_noc3_clk,
  fpd_axi_noc4_clk,
  fpd_axi_noc5_clk,
  fpd_axi_noc6_clk,
  fpd_axi_noc7_clk,
  lpd_axi_noc0_clk,
  pmc_axi_noc0_clk,
  FPD_AXI_NOC0_awid,
  FPD_AXI_NOC0_awaddr,
  FPD_AXI_NOC0_awlen,
  FPD_AXI_NOC0_awsize,
  FPD_AXI_NOC0_awburst,
  FPD_AXI_NOC0_awlock,
  FPD_AXI_NOC0_awcache,
  FPD_AXI_NOC0_awprot,
  FPD_AXI_NOC0_awvalid,
  FPD_AXI_NOC0_awuser,
  FPD_AXI_NOC0_awready,
  FPD_AXI_NOC0_wdata,
  FPD_AXI_NOC0_wstrb,
  FPD_AXI_NOC0_wuser,
  FPD_AXI_NOC0_wlast,
  FPD_AXI_NOC0_wvalid,
  FPD_AXI_NOC0_wready,
  FPD_AXI_NOC0_bid,
  FPD_AXI_NOC0_bresp,
  FPD_AXI_NOC0_bvalid,
  FPD_AXI_NOC0_bready,
  FPD_AXI_NOC0_arid,
  FPD_AXI_NOC0_araddr,
  FPD_AXI_NOC0_arlen,
  FPD_AXI_NOC0_arsize,
  FPD_AXI_NOC0_arburst,
  FPD_AXI_NOC0_arlock,
  FPD_AXI_NOC0_arcache,
  FPD_AXI_NOC0_arprot,
  FPD_AXI_NOC0_arvalid,
  FPD_AXI_NOC0_aruser,
  FPD_AXI_NOC0_arready,
  FPD_AXI_NOC0_rid,
  FPD_AXI_NOC0_rdata,
  FPD_AXI_NOC0_rresp,
  FPD_AXI_NOC0_rlast,
  FPD_AXI_NOC0_rvalid,
  FPD_AXI_NOC0_rready,
  FPD_AXI_NOC0_awqos,
  FPD_AXI_NOC0_arqos,
  FPD_AXI_NOC1_awid,
  FPD_AXI_NOC1_awaddr,
  FPD_AXI_NOC1_awlen,
  FPD_AXI_NOC1_awsize,
  FPD_AXI_NOC1_awburst,
  FPD_AXI_NOC1_awlock,
  FPD_AXI_NOC1_awcache,
  FPD_AXI_NOC1_awprot,
  FPD_AXI_NOC1_awvalid,
  FPD_AXI_NOC1_awuser,
  FPD_AXI_NOC1_awready,
  FPD_AXI_NOC1_wdata,
  FPD_AXI_NOC1_wstrb,
  FPD_AXI_NOC1_wuser,
  FPD_AXI_NOC1_wlast,
  FPD_AXI_NOC1_wvalid,
  FPD_AXI_NOC1_wready,
  FPD_AXI_NOC1_bid,
  FPD_AXI_NOC1_bresp,
  FPD_AXI_NOC1_bvalid,
  FPD_AXI_NOC1_bready,
  FPD_AXI_NOC1_arid,
  FPD_AXI_NOC1_araddr,
  FPD_AXI_NOC1_arlen,
  FPD_AXI_NOC1_arsize,
  FPD_AXI_NOC1_arburst,
  FPD_AXI_NOC1_arlock,
  FPD_AXI_NOC1_arcache,
  FPD_AXI_NOC1_arprot,
  FPD_AXI_NOC1_arvalid,
  FPD_AXI_NOC1_aruser,
  FPD_AXI_NOC1_arready,
  FPD_AXI_NOC1_rid,
  FPD_AXI_NOC1_rdata,
  FPD_AXI_NOC1_rresp,
  FPD_AXI_NOC1_rlast,
  FPD_AXI_NOC1_rvalid,
  FPD_AXI_NOC1_rready,
  FPD_AXI_NOC1_awqos,
  FPD_AXI_NOC1_arqos,
  FPD_AXI_NOC2_awid,
  FPD_AXI_NOC2_awaddr,
  FPD_AXI_NOC2_awlen,
  FPD_AXI_NOC2_awsize,
  FPD_AXI_NOC2_awburst,
  FPD_AXI_NOC2_awlock,
  FPD_AXI_NOC2_awcache,
  FPD_AXI_NOC2_awprot,
  FPD_AXI_NOC2_awvalid,
  FPD_AXI_NOC2_awuser,
  FPD_AXI_NOC2_awready,
  FPD_AXI_NOC2_wdata,
  FPD_AXI_NOC2_wstrb,
  FPD_AXI_NOC2_wuser,
  FPD_AXI_NOC2_wlast,
  FPD_AXI_NOC2_wvalid,
  FPD_AXI_NOC2_wready,
  FPD_AXI_NOC2_bid,
  FPD_AXI_NOC2_bresp,
  FPD_AXI_NOC2_bvalid,
  FPD_AXI_NOC2_bready,
  FPD_AXI_NOC2_arid,
  FPD_AXI_NOC2_araddr,
  FPD_AXI_NOC2_arlen,
  FPD_AXI_NOC2_arsize,
  FPD_AXI_NOC2_arburst,
  FPD_AXI_NOC2_arlock,
  FPD_AXI_NOC2_arcache,
  FPD_AXI_NOC2_arprot,
  FPD_AXI_NOC2_arvalid,
  FPD_AXI_NOC2_aruser,
  FPD_AXI_NOC2_arready,
  FPD_AXI_NOC2_rid,
  FPD_AXI_NOC2_rdata,
  FPD_AXI_NOC2_rresp,
  FPD_AXI_NOC2_rlast,
  FPD_AXI_NOC2_rvalid,
  FPD_AXI_NOC2_rready,
  FPD_AXI_NOC2_awqos,
  FPD_AXI_NOC2_arqos,
  FPD_AXI_NOC3_awid,
  FPD_AXI_NOC3_awaddr,
  FPD_AXI_NOC3_awlen,
  FPD_AXI_NOC3_awsize,
  FPD_AXI_NOC3_awburst,
  FPD_AXI_NOC3_awlock,
  FPD_AXI_NOC3_awcache,
  FPD_AXI_NOC3_awprot,
  FPD_AXI_NOC3_awvalid,
  FPD_AXI_NOC3_awuser,
  FPD_AXI_NOC3_awready,
  FPD_AXI_NOC3_wdata,
  FPD_AXI_NOC3_wstrb,
  FPD_AXI_NOC3_wuser,
  FPD_AXI_NOC3_wlast,
  FPD_AXI_NOC3_wvalid,
  FPD_AXI_NOC3_wready,
  FPD_AXI_NOC3_bid,
  FPD_AXI_NOC3_bresp,
  FPD_AXI_NOC3_bvalid,
  FPD_AXI_NOC3_bready,
  FPD_AXI_NOC3_arid,
  FPD_AXI_NOC3_araddr,
  FPD_AXI_NOC3_arlen,
  FPD_AXI_NOC3_arsize,
  FPD_AXI_NOC3_arburst,
  FPD_AXI_NOC3_arlock,
  FPD_AXI_NOC3_arcache,
  FPD_AXI_NOC3_arprot,
  FPD_AXI_NOC3_arvalid,
  FPD_AXI_NOC3_aruser,
  FPD_AXI_NOC3_arready,
  FPD_AXI_NOC3_rid,
  FPD_AXI_NOC3_rdata,
  FPD_AXI_NOC3_rresp,
  FPD_AXI_NOC3_rlast,
  FPD_AXI_NOC3_rvalid,
  FPD_AXI_NOC3_rready,
  FPD_AXI_NOC3_awqos,
  FPD_AXI_NOC3_arqos,
  FPD_AXI_NOC4_awid,
  FPD_AXI_NOC4_awaddr,
  FPD_AXI_NOC4_awlen,
  FPD_AXI_NOC4_awsize,
  FPD_AXI_NOC4_awburst,
  FPD_AXI_NOC4_awlock,
  FPD_AXI_NOC4_awcache,
  FPD_AXI_NOC4_awprot,
  FPD_AXI_NOC4_awvalid,
  FPD_AXI_NOC4_awuser,
  FPD_AXI_NOC4_awready,
  FPD_AXI_NOC4_wdata,
  FPD_AXI_NOC4_wstrb,
  FPD_AXI_NOC4_wuser,
  FPD_AXI_NOC4_wlast,
  FPD_AXI_NOC4_wvalid,
  FPD_AXI_NOC4_wready,
  FPD_AXI_NOC4_bid,
  FPD_AXI_NOC4_bresp,
  FPD_AXI_NOC4_bvalid,
  FPD_AXI_NOC4_bready,
  FPD_AXI_NOC4_arid,
  FPD_AXI_NOC4_araddr,
  FPD_AXI_NOC4_arlen,
  FPD_AXI_NOC4_arsize,
  FPD_AXI_NOC4_arburst,
  FPD_AXI_NOC4_arlock,
  FPD_AXI_NOC4_arcache,
  FPD_AXI_NOC4_arprot,
  FPD_AXI_NOC4_arvalid,
  FPD_AXI_NOC4_aruser,
  FPD_AXI_NOC4_arready,
  FPD_AXI_NOC4_rid,
  FPD_AXI_NOC4_rdata,
  FPD_AXI_NOC4_rresp,
  FPD_AXI_NOC4_rlast,
  FPD_AXI_NOC4_rvalid,
  FPD_AXI_NOC4_rready,
  FPD_AXI_NOC4_awqos,
  FPD_AXI_NOC4_arqos,
  FPD_AXI_NOC5_awid,
  FPD_AXI_NOC5_awaddr,
  FPD_AXI_NOC5_awlen,
  FPD_AXI_NOC5_awsize,
  FPD_AXI_NOC5_awburst,
  FPD_AXI_NOC5_awlock,
  FPD_AXI_NOC5_awcache,
  FPD_AXI_NOC5_awprot,
  FPD_AXI_NOC5_awvalid,
  FPD_AXI_NOC5_awuser,
  FPD_AXI_NOC5_awready,
  FPD_AXI_NOC5_wdata,
  FPD_AXI_NOC5_wstrb,
  FPD_AXI_NOC5_wuser,
  FPD_AXI_NOC5_wlast,
  FPD_AXI_NOC5_wvalid,
  FPD_AXI_NOC5_wready,
  FPD_AXI_NOC5_bid,
  FPD_AXI_NOC5_bresp,
  FPD_AXI_NOC5_bvalid,
  FPD_AXI_NOC5_bready,
  FPD_AXI_NOC5_arid,
  FPD_AXI_NOC5_araddr,
  FPD_AXI_NOC5_arlen,
  FPD_AXI_NOC5_arsize,
  FPD_AXI_NOC5_arburst,
  FPD_AXI_NOC5_arlock,
  FPD_AXI_NOC5_arcache,
  FPD_AXI_NOC5_arprot,
  FPD_AXI_NOC5_arvalid,
  FPD_AXI_NOC5_aruser,
  FPD_AXI_NOC5_arready,
  FPD_AXI_NOC5_rid,
  FPD_AXI_NOC5_rdata,
  FPD_AXI_NOC5_rresp,
  FPD_AXI_NOC5_rlast,
  FPD_AXI_NOC5_rvalid,
  FPD_AXI_NOC5_rready,
  FPD_AXI_NOC5_awqos,
  FPD_AXI_NOC5_arqos,
  FPD_AXI_NOC6_awid,
  FPD_AXI_NOC6_awaddr,
  FPD_AXI_NOC6_awlen,
  FPD_AXI_NOC6_awsize,
  FPD_AXI_NOC6_awburst,
  FPD_AXI_NOC6_awlock,
  FPD_AXI_NOC6_awcache,
  FPD_AXI_NOC6_awprot,
  FPD_AXI_NOC6_awvalid,
  FPD_AXI_NOC6_awuser,
  FPD_AXI_NOC6_awready,
  FPD_AXI_NOC6_wdata,
  FPD_AXI_NOC6_wstrb,
  FPD_AXI_NOC6_wuser,
  FPD_AXI_NOC6_wlast,
  FPD_AXI_NOC6_wvalid,
  FPD_AXI_NOC6_wready,
  FPD_AXI_NOC6_bid,
  FPD_AXI_NOC6_bresp,
  FPD_AXI_NOC6_bvalid,
  FPD_AXI_NOC6_bready,
  FPD_AXI_NOC6_arid,
  FPD_AXI_NOC6_araddr,
  FPD_AXI_NOC6_arlen,
  FPD_AXI_NOC6_arsize,
  FPD_AXI_NOC6_arburst,
  FPD_AXI_NOC6_arlock,
  FPD_AXI_NOC6_arcache,
  FPD_AXI_NOC6_arprot,
  FPD_AXI_NOC6_arvalid,
  FPD_AXI_NOC6_aruser,
  FPD_AXI_NOC6_arready,
  FPD_AXI_NOC6_rid,
  FPD_AXI_NOC6_rdata,
  FPD_AXI_NOC6_rresp,
  FPD_AXI_NOC6_rlast,
  FPD_AXI_NOC6_rvalid,
  FPD_AXI_NOC6_rready,
  FPD_AXI_NOC6_awqos,
  FPD_AXI_NOC6_arqos,
  FPD_AXI_NOC7_awid,
  FPD_AXI_NOC7_awaddr,
  FPD_AXI_NOC7_awlen,
  FPD_AXI_NOC7_awsize,
  FPD_AXI_NOC7_awburst,
  FPD_AXI_NOC7_awlock,
  FPD_AXI_NOC7_awcache,
  FPD_AXI_NOC7_awprot,
  FPD_AXI_NOC7_awvalid,
  FPD_AXI_NOC7_awuser,
  FPD_AXI_NOC7_awready,
  FPD_AXI_NOC7_wdata,
  FPD_AXI_NOC7_wstrb,
  FPD_AXI_NOC7_wuser,
  FPD_AXI_NOC7_wlast,
  FPD_AXI_NOC7_wvalid,
  FPD_AXI_NOC7_wready,
  FPD_AXI_NOC7_bid,
  FPD_AXI_NOC7_bresp,
  FPD_AXI_NOC7_bvalid,
  FPD_AXI_NOC7_bready,
  FPD_AXI_NOC7_arid,
  FPD_AXI_NOC7_araddr,
  FPD_AXI_NOC7_arlen,
  FPD_AXI_NOC7_arsize,
  FPD_AXI_NOC7_arburst,
  FPD_AXI_NOC7_arlock,
  FPD_AXI_NOC7_arcache,
  FPD_AXI_NOC7_arprot,
  FPD_AXI_NOC7_arvalid,
  FPD_AXI_NOC7_aruser,
  FPD_AXI_NOC7_arready,
  FPD_AXI_NOC7_rid,
  FPD_AXI_NOC7_rdata,
  FPD_AXI_NOC7_rresp,
  FPD_AXI_NOC7_rlast,
  FPD_AXI_NOC7_rvalid,
  FPD_AXI_NOC7_rready,
  FPD_AXI_NOC7_awqos,
  FPD_AXI_NOC7_arqos,
  LPD_AXI_NOC0_awid,
  LPD_AXI_NOC0_awaddr,
  LPD_AXI_NOC0_awlen,
  LPD_AXI_NOC0_awsize,
  LPD_AXI_NOC0_awburst,
  LPD_AXI_NOC0_awlock,
  LPD_AXI_NOC0_awcache,
  LPD_AXI_NOC0_awprot,
  LPD_AXI_NOC0_awvalid,
  LPD_AXI_NOC0_awuser,
  LPD_AXI_NOC0_awready,
  LPD_AXI_NOC0_wdata,
  LPD_AXI_NOC0_wstrb,
  LPD_AXI_NOC0_wlast,
  LPD_AXI_NOC0_wvalid,
  LPD_AXI_NOC0_wready,
  LPD_AXI_NOC0_bid,
  LPD_AXI_NOC0_bresp,
  LPD_AXI_NOC0_bvalid,
  LPD_AXI_NOC0_bready,
  LPD_AXI_NOC0_arid,
  LPD_AXI_NOC0_araddr,
  LPD_AXI_NOC0_arlen,
  LPD_AXI_NOC0_arsize,
  LPD_AXI_NOC0_arburst,
  LPD_AXI_NOC0_arlock,
  LPD_AXI_NOC0_arcache,
  LPD_AXI_NOC0_arprot,
  LPD_AXI_NOC0_arvalid,
  LPD_AXI_NOC0_aruser,
  LPD_AXI_NOC0_arready,
  LPD_AXI_NOC0_rid,
  LPD_AXI_NOC0_rdata,
  LPD_AXI_NOC0_rresp,
  LPD_AXI_NOC0_rlast,
  LPD_AXI_NOC0_rvalid,
  LPD_AXI_NOC0_rready,
  LPD_AXI_NOC0_awqos,
  LPD_AXI_NOC0_arqos,
  PMC_AXI_NOC0_araddr,
  PMC_AXI_NOC0_arburst,
  PMC_AXI_NOC0_arcache,
  PMC_AXI_NOC0_arid,
  PMC_AXI_NOC0_arlen,
  PMC_AXI_NOC0_arlock,
  PMC_AXI_NOC0_arprot,
  PMC_AXI_NOC0_arqos,
  PMC_AXI_NOC0_arregion,
  PMC_AXI_NOC0_arsize,
  PMC_AXI_NOC0_aruser,
  PMC_AXI_NOC0_arvalid,
  PMC_AXI_NOC0_awaddr,
  PMC_AXI_NOC0_awburst,
  PMC_AXI_NOC0_awcache,
  PMC_AXI_NOC0_awid,
  PMC_AXI_NOC0_awlen,
  PMC_AXI_NOC0_awlock,
  PMC_AXI_NOC0_awprot,
  PMC_AXI_NOC0_awqos,
  PMC_AXI_NOC0_awregion,
  PMC_AXI_NOC0_awsize,
  PMC_AXI_NOC0_awuser,
  PMC_AXI_NOC0_awvalid,
  PMC_AXI_NOC0_bready,
  PMC_AXI_NOC0_rready,
  PMC_AXI_NOC0_wdata,
  PMC_AXI_NOC0_wid,
  PMC_AXI_NOC0_wlast,
  PMC_AXI_NOC0_wstrb,
  PMC_AXI_NOC0_wuser,
  PMC_AXI_NOC0_wvalid,
  PMC_AXI_NOC0_arready,
  PMC_AXI_NOC0_awready,
  PMC_AXI_NOC0_bid,
  PMC_AXI_NOC0_bresp,
  PMC_AXI_NOC0_buser,
  PMC_AXI_NOC0_bvalid,
  PMC_AXI_NOC0_rdata,
  PMC_AXI_NOC0_rid,
  PMC_AXI_NOC0_rlast,
  PMC_AXI_NOC0_rresp,
  PMC_AXI_NOC0_ruser,
  PMC_AXI_NOC0_rvalid,
  PMC_AXI_NOC0_wready
);

(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.pl0_ref_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_pl0_ref_clk, INSERT_VIP 0" *)
output wire pl0_ref_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.pl0_resetn RST" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.pl0_resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
output wire pl0_resetn;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.fpd_axi_noc0_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.fpd_axi_noc0_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc0_clk, ASSOCIATED_BUSIF FPD_AXI_NOC0, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc0_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.fpd_axi_noc1_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.fpd_axi_noc1_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc1_clk, ASSOCIATED_BUSIF FPD_AXI_NOC1, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc1_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.fpd_axi_noc2_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.fpd_axi_noc2_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc2_clk, ASSOCIATED_BUSIF FPD_AXI_NOC2, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc2_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.fpd_axi_noc3_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.fpd_axi_noc3_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc3_clk, ASSOCIATED_BUSIF FPD_AXI_NOC3, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc3_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.fpd_axi_noc4_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.fpd_axi_noc4_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc4_clk, ASSOCIATED_BUSIF FPD_AXI_NOC4, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc4_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.fpd_axi_noc5_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.fpd_axi_noc5_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc5_clk, ASSOCIATED_BUSIF FPD_AXI_NOC5, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc5_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.fpd_axi_noc6_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.fpd_axi_noc6_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc6_clk, ASSOCIATED_BUSIF FPD_AXI_NOC6, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc6_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.fpd_axi_noc7_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.fpd_axi_noc7_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc7_clk, ASSOCIATED_BUSIF FPD_AXI_NOC7, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc7_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.lpd_axi_noc0_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.lpd_axi_noc0_clk, FREQ_HZ 874991272, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_lpd_axi_noc0_clk, ASSOCIATED_BUSIF LPD_AXI_NOC0, INSERT_VIP 0, PHYSICAL_CHANNEL PS_RPU_TO_NOC_NMU" *)
output wire lpd_axi_noc0_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.pmc_axi_noc0_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.pmc_axi_noc0_clk, FREQ_HZ 460000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_pmc_axi_noc0_clk, ASSOCIATED_BUSIF PMC_AXI_NOC0, INSERT_VIP 0, PHYSICAL_CHANNEL PS_PMC_TO_NOC_NMU" *)
output wire pmc_axi_noc0_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC0, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 933323975, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc0_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 0" *)
output wire [15 : 0] FPD_AXI_NOC0_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWADDR" *)
output wire [63 : 0] FPD_AXI_NOC0_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWLEN" *)
output wire [7 : 0] FPD_AXI_NOC0_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWSIZE" *)
output wire [2 : 0] FPD_AXI_NOC0_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWBURST" *)
output wire [1 : 0] FPD_AXI_NOC0_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWLOCK" *)
output wire FPD_AXI_NOC0_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWCACHE" *)
output wire [3 : 0] FPD_AXI_NOC0_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWPROT" *)
output wire [2 : 0] FPD_AXI_NOC0_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWVALID" *)
output wire FPD_AXI_NOC0_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWUSER" *)
output wire [15 : 0] FPD_AXI_NOC0_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWREADY" *)
input wire FPD_AXI_NOC0_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WDATA" *)
output wire [127 : 0] FPD_AXI_NOC0_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WSTRB" *)
output wire [15 : 0] FPD_AXI_NOC0_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WUSER" *)
output wire [15 : 0] FPD_AXI_NOC0_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WLAST" *)
output wire FPD_AXI_NOC0_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WVALID" *)
output wire FPD_AXI_NOC0_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WREADY" *)
input wire FPD_AXI_NOC0_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BID" *)
input wire [15 : 0] FPD_AXI_NOC0_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BRESP" *)
input wire [1 : 0] FPD_AXI_NOC0_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BVALID" *)
input wire FPD_AXI_NOC0_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BREADY" *)
output wire FPD_AXI_NOC0_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARID" *)
output wire [15 : 0] FPD_AXI_NOC0_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARADDR" *)
output wire [63 : 0] FPD_AXI_NOC0_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARLEN" *)
output wire [7 : 0] FPD_AXI_NOC0_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARSIZE" *)
output wire [2 : 0] FPD_AXI_NOC0_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARBURST" *)
output wire [1 : 0] FPD_AXI_NOC0_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARLOCK" *)
output wire FPD_AXI_NOC0_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARCACHE" *)
output wire [3 : 0] FPD_AXI_NOC0_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARPROT" *)
output wire [2 : 0] FPD_AXI_NOC0_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARVALID" *)
output wire FPD_AXI_NOC0_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARUSER" *)
output wire [15 : 0] FPD_AXI_NOC0_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARREADY" *)
input wire FPD_AXI_NOC0_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RID" *)
input wire [15 : 0] FPD_AXI_NOC0_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RDATA" *)
input wire [127 : 0] FPD_AXI_NOC0_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RRESP" *)
input wire [1 : 0] FPD_AXI_NOC0_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RLAST" *)
input wire FPD_AXI_NOC0_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RVALID" *)
input wire FPD_AXI_NOC0_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RREADY" *)
output wire FPD_AXI_NOC0_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWQOS" *)
output wire [3 : 0] FPD_AXI_NOC0_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARQOS" *)
output wire [3 : 0] FPD_AXI_NOC0_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC1, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 933323975, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc1_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 1" *)
output wire [15 : 0] FPD_AXI_NOC1_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWADDR" *)
output wire [63 : 0] FPD_AXI_NOC1_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWLEN" *)
output wire [7 : 0] FPD_AXI_NOC1_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWSIZE" *)
output wire [2 : 0] FPD_AXI_NOC1_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWBURST" *)
output wire [1 : 0] FPD_AXI_NOC1_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWLOCK" *)
output wire FPD_AXI_NOC1_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWCACHE" *)
output wire [3 : 0] FPD_AXI_NOC1_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWPROT" *)
output wire [2 : 0] FPD_AXI_NOC1_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWVALID" *)
output wire FPD_AXI_NOC1_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWUSER" *)
output wire [15 : 0] FPD_AXI_NOC1_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWREADY" *)
input wire FPD_AXI_NOC1_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WDATA" *)
output wire [127 : 0] FPD_AXI_NOC1_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WSTRB" *)
output wire [15 : 0] FPD_AXI_NOC1_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WUSER" *)
output wire [15 : 0] FPD_AXI_NOC1_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WLAST" *)
output wire FPD_AXI_NOC1_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WVALID" *)
output wire FPD_AXI_NOC1_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WREADY" *)
input wire FPD_AXI_NOC1_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BID" *)
input wire [15 : 0] FPD_AXI_NOC1_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BRESP" *)
input wire [1 : 0] FPD_AXI_NOC1_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BVALID" *)
input wire FPD_AXI_NOC1_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BREADY" *)
output wire FPD_AXI_NOC1_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARID" *)
output wire [15 : 0] FPD_AXI_NOC1_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARADDR" *)
output wire [63 : 0] FPD_AXI_NOC1_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARLEN" *)
output wire [7 : 0] FPD_AXI_NOC1_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARSIZE" *)
output wire [2 : 0] FPD_AXI_NOC1_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARBURST" *)
output wire [1 : 0] FPD_AXI_NOC1_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARLOCK" *)
output wire FPD_AXI_NOC1_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARCACHE" *)
output wire [3 : 0] FPD_AXI_NOC1_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARPROT" *)
output wire [2 : 0] FPD_AXI_NOC1_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARVALID" *)
output wire FPD_AXI_NOC1_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARUSER" *)
output wire [15 : 0] FPD_AXI_NOC1_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARREADY" *)
input wire FPD_AXI_NOC1_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RID" *)
input wire [15 : 0] FPD_AXI_NOC1_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RDATA" *)
input wire [127 : 0] FPD_AXI_NOC1_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RRESP" *)
input wire [1 : 0] FPD_AXI_NOC1_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RLAST" *)
input wire FPD_AXI_NOC1_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RVALID" *)
input wire FPD_AXI_NOC1_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RREADY" *)
output wire FPD_AXI_NOC1_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWQOS" *)
output wire [3 : 0] FPD_AXI_NOC1_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARQOS" *)
output wire [3 : 0] FPD_AXI_NOC1_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC2, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 933323975, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc2_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 2" *)
output wire [15 : 0] FPD_AXI_NOC2_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWADDR" *)
output wire [63 : 0] FPD_AXI_NOC2_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWLEN" *)
output wire [7 : 0] FPD_AXI_NOC2_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWSIZE" *)
output wire [2 : 0] FPD_AXI_NOC2_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWBURST" *)
output wire [1 : 0] FPD_AXI_NOC2_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWLOCK" *)
output wire FPD_AXI_NOC2_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWCACHE" *)
output wire [3 : 0] FPD_AXI_NOC2_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWPROT" *)
output wire [2 : 0] FPD_AXI_NOC2_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWVALID" *)
output wire FPD_AXI_NOC2_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWUSER" *)
output wire [15 : 0] FPD_AXI_NOC2_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWREADY" *)
input wire FPD_AXI_NOC2_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WDATA" *)
output wire [127 : 0] FPD_AXI_NOC2_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WSTRB" *)
output wire [15 : 0] FPD_AXI_NOC2_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WUSER" *)
output wire [15 : 0] FPD_AXI_NOC2_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WLAST" *)
output wire FPD_AXI_NOC2_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WVALID" *)
output wire FPD_AXI_NOC2_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WREADY" *)
input wire FPD_AXI_NOC2_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BID" *)
input wire [15 : 0] FPD_AXI_NOC2_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BRESP" *)
input wire [1 : 0] FPD_AXI_NOC2_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BVALID" *)
input wire FPD_AXI_NOC2_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BREADY" *)
output wire FPD_AXI_NOC2_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARID" *)
output wire [15 : 0] FPD_AXI_NOC2_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARADDR" *)
output wire [63 : 0] FPD_AXI_NOC2_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARLEN" *)
output wire [7 : 0] FPD_AXI_NOC2_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARSIZE" *)
output wire [2 : 0] FPD_AXI_NOC2_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARBURST" *)
output wire [1 : 0] FPD_AXI_NOC2_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARLOCK" *)
output wire FPD_AXI_NOC2_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARCACHE" *)
output wire [3 : 0] FPD_AXI_NOC2_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARPROT" *)
output wire [2 : 0] FPD_AXI_NOC2_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARVALID" *)
output wire FPD_AXI_NOC2_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARUSER" *)
output wire [15 : 0] FPD_AXI_NOC2_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARREADY" *)
input wire FPD_AXI_NOC2_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RID" *)
input wire [15 : 0] FPD_AXI_NOC2_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RDATA" *)
input wire [127 : 0] FPD_AXI_NOC2_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RRESP" *)
input wire [1 : 0] FPD_AXI_NOC2_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RLAST" *)
input wire FPD_AXI_NOC2_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RVALID" *)
input wire FPD_AXI_NOC2_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RREADY" *)
output wire FPD_AXI_NOC2_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWQOS" *)
output wire [3 : 0] FPD_AXI_NOC2_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARQOS" *)
output wire [3 : 0] FPD_AXI_NOC2_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC3, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 933323975, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc3_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 3" *)
output wire [15 : 0] FPD_AXI_NOC3_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWADDR" *)
output wire [63 : 0] FPD_AXI_NOC3_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWLEN" *)
output wire [7 : 0] FPD_AXI_NOC3_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWSIZE" *)
output wire [2 : 0] FPD_AXI_NOC3_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWBURST" *)
output wire [1 : 0] FPD_AXI_NOC3_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWLOCK" *)
output wire FPD_AXI_NOC3_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWCACHE" *)
output wire [3 : 0] FPD_AXI_NOC3_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWPROT" *)
output wire [2 : 0] FPD_AXI_NOC3_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWVALID" *)
output wire FPD_AXI_NOC3_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWUSER" *)
output wire [15 : 0] FPD_AXI_NOC3_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWREADY" *)
input wire FPD_AXI_NOC3_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WDATA" *)
output wire [127 : 0] FPD_AXI_NOC3_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WSTRB" *)
output wire [15 : 0] FPD_AXI_NOC3_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WUSER" *)
output wire [15 : 0] FPD_AXI_NOC3_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WLAST" *)
output wire FPD_AXI_NOC3_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WVALID" *)
output wire FPD_AXI_NOC3_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WREADY" *)
input wire FPD_AXI_NOC3_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BID" *)
input wire [15 : 0] FPD_AXI_NOC3_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BRESP" *)
input wire [1 : 0] FPD_AXI_NOC3_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BVALID" *)
input wire FPD_AXI_NOC3_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BREADY" *)
output wire FPD_AXI_NOC3_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARID" *)
output wire [15 : 0] FPD_AXI_NOC3_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARADDR" *)
output wire [63 : 0] FPD_AXI_NOC3_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARLEN" *)
output wire [7 : 0] FPD_AXI_NOC3_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARSIZE" *)
output wire [2 : 0] FPD_AXI_NOC3_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARBURST" *)
output wire [1 : 0] FPD_AXI_NOC3_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARLOCK" *)
output wire FPD_AXI_NOC3_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARCACHE" *)
output wire [3 : 0] FPD_AXI_NOC3_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARPROT" *)
output wire [2 : 0] FPD_AXI_NOC3_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARVALID" *)
output wire FPD_AXI_NOC3_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARUSER" *)
output wire [15 : 0] FPD_AXI_NOC3_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARREADY" *)
input wire FPD_AXI_NOC3_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RID" *)
input wire [15 : 0] FPD_AXI_NOC3_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RDATA" *)
input wire [127 : 0] FPD_AXI_NOC3_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RRESP" *)
input wire [1 : 0] FPD_AXI_NOC3_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RLAST" *)
input wire FPD_AXI_NOC3_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RVALID" *)
input wire FPD_AXI_NOC3_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RREADY" *)
output wire FPD_AXI_NOC3_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWQOS" *)
output wire [3 : 0] FPD_AXI_NOC3_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARQOS" *)
output wire [3 : 0] FPD_AXI_NOC3_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC4, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 933323975, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc4_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 4" *)
output wire [15 : 0] FPD_AXI_NOC4_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWADDR" *)
output wire [63 : 0] FPD_AXI_NOC4_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWLEN" *)
output wire [7 : 0] FPD_AXI_NOC4_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWSIZE" *)
output wire [2 : 0] FPD_AXI_NOC4_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWBURST" *)
output wire [1 : 0] FPD_AXI_NOC4_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWLOCK" *)
output wire FPD_AXI_NOC4_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWCACHE" *)
output wire [3 : 0] FPD_AXI_NOC4_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWPROT" *)
output wire [2 : 0] FPD_AXI_NOC4_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWVALID" *)
output wire FPD_AXI_NOC4_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWUSER" *)
output wire [15 : 0] FPD_AXI_NOC4_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWREADY" *)
input wire FPD_AXI_NOC4_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WDATA" *)
output wire [127 : 0] FPD_AXI_NOC4_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WSTRB" *)
output wire [15 : 0] FPD_AXI_NOC4_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WUSER" *)
output wire [15 : 0] FPD_AXI_NOC4_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WLAST" *)
output wire FPD_AXI_NOC4_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WVALID" *)
output wire FPD_AXI_NOC4_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WREADY" *)
input wire FPD_AXI_NOC4_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BID" *)
input wire [15 : 0] FPD_AXI_NOC4_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BRESP" *)
input wire [1 : 0] FPD_AXI_NOC4_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BVALID" *)
input wire FPD_AXI_NOC4_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BREADY" *)
output wire FPD_AXI_NOC4_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARID" *)
output wire [15 : 0] FPD_AXI_NOC4_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARADDR" *)
output wire [63 : 0] FPD_AXI_NOC4_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARLEN" *)
output wire [7 : 0] FPD_AXI_NOC4_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARSIZE" *)
output wire [2 : 0] FPD_AXI_NOC4_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARBURST" *)
output wire [1 : 0] FPD_AXI_NOC4_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARLOCK" *)
output wire FPD_AXI_NOC4_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARCACHE" *)
output wire [3 : 0] FPD_AXI_NOC4_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARPROT" *)
output wire [2 : 0] FPD_AXI_NOC4_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARVALID" *)
output wire FPD_AXI_NOC4_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARUSER" *)
output wire [15 : 0] FPD_AXI_NOC4_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARREADY" *)
input wire FPD_AXI_NOC4_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RID" *)
input wire [15 : 0] FPD_AXI_NOC4_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RDATA" *)
input wire [127 : 0] FPD_AXI_NOC4_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RRESP" *)
input wire [1 : 0] FPD_AXI_NOC4_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RLAST" *)
input wire FPD_AXI_NOC4_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RVALID" *)
input wire FPD_AXI_NOC4_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RREADY" *)
output wire FPD_AXI_NOC4_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWQOS" *)
output wire [3 : 0] FPD_AXI_NOC4_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARQOS" *)
output wire [3 : 0] FPD_AXI_NOC4_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC5, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 933323975, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc5_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 5" *)
output wire [15 : 0] FPD_AXI_NOC5_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWADDR" *)
output wire [63 : 0] FPD_AXI_NOC5_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWLEN" *)
output wire [7 : 0] FPD_AXI_NOC5_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWSIZE" *)
output wire [2 : 0] FPD_AXI_NOC5_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWBURST" *)
output wire [1 : 0] FPD_AXI_NOC5_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWLOCK" *)
output wire FPD_AXI_NOC5_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWCACHE" *)
output wire [3 : 0] FPD_AXI_NOC5_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWPROT" *)
output wire [2 : 0] FPD_AXI_NOC5_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWVALID" *)
output wire FPD_AXI_NOC5_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWUSER" *)
output wire [15 : 0] FPD_AXI_NOC5_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWREADY" *)
input wire FPD_AXI_NOC5_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WDATA" *)
output wire [127 : 0] FPD_AXI_NOC5_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WSTRB" *)
output wire [15 : 0] FPD_AXI_NOC5_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WUSER" *)
output wire [15 : 0] FPD_AXI_NOC5_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WLAST" *)
output wire FPD_AXI_NOC5_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WVALID" *)
output wire FPD_AXI_NOC5_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WREADY" *)
input wire FPD_AXI_NOC5_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BID" *)
input wire [15 : 0] FPD_AXI_NOC5_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BRESP" *)
input wire [1 : 0] FPD_AXI_NOC5_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BVALID" *)
input wire FPD_AXI_NOC5_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BREADY" *)
output wire FPD_AXI_NOC5_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARID" *)
output wire [15 : 0] FPD_AXI_NOC5_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARADDR" *)
output wire [63 : 0] FPD_AXI_NOC5_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARLEN" *)
output wire [7 : 0] FPD_AXI_NOC5_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARSIZE" *)
output wire [2 : 0] FPD_AXI_NOC5_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARBURST" *)
output wire [1 : 0] FPD_AXI_NOC5_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARLOCK" *)
output wire FPD_AXI_NOC5_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARCACHE" *)
output wire [3 : 0] FPD_AXI_NOC5_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARPROT" *)
output wire [2 : 0] FPD_AXI_NOC5_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARVALID" *)
output wire FPD_AXI_NOC5_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARUSER" *)
output wire [15 : 0] FPD_AXI_NOC5_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARREADY" *)
input wire FPD_AXI_NOC5_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RID" *)
input wire [15 : 0] FPD_AXI_NOC5_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RDATA" *)
input wire [127 : 0] FPD_AXI_NOC5_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RRESP" *)
input wire [1 : 0] FPD_AXI_NOC5_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RLAST" *)
input wire FPD_AXI_NOC5_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RVALID" *)
input wire FPD_AXI_NOC5_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RREADY" *)
output wire FPD_AXI_NOC5_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWQOS" *)
output wire [3 : 0] FPD_AXI_NOC5_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARQOS" *)
output wire [3 : 0] FPD_AXI_NOC5_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC6, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 933323975, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc6_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 6" *)
output wire [15 : 0] FPD_AXI_NOC6_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWADDR" *)
output wire [63 : 0] FPD_AXI_NOC6_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWLEN" *)
output wire [7 : 0] FPD_AXI_NOC6_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWSIZE" *)
output wire [2 : 0] FPD_AXI_NOC6_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWBURST" *)
output wire [1 : 0] FPD_AXI_NOC6_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWLOCK" *)
output wire FPD_AXI_NOC6_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWCACHE" *)
output wire [3 : 0] FPD_AXI_NOC6_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWPROT" *)
output wire [2 : 0] FPD_AXI_NOC6_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWVALID" *)
output wire FPD_AXI_NOC6_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWUSER" *)
output wire [15 : 0] FPD_AXI_NOC6_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWREADY" *)
input wire FPD_AXI_NOC6_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WDATA" *)
output wire [127 : 0] FPD_AXI_NOC6_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WSTRB" *)
output wire [15 : 0] FPD_AXI_NOC6_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WUSER" *)
output wire [15 : 0] FPD_AXI_NOC6_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WLAST" *)
output wire FPD_AXI_NOC6_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WVALID" *)
output wire FPD_AXI_NOC6_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WREADY" *)
input wire FPD_AXI_NOC6_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BID" *)
input wire [15 : 0] FPD_AXI_NOC6_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BRESP" *)
input wire [1 : 0] FPD_AXI_NOC6_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BVALID" *)
input wire FPD_AXI_NOC6_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BREADY" *)
output wire FPD_AXI_NOC6_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARID" *)
output wire [15 : 0] FPD_AXI_NOC6_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARADDR" *)
output wire [63 : 0] FPD_AXI_NOC6_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARLEN" *)
output wire [7 : 0] FPD_AXI_NOC6_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARSIZE" *)
output wire [2 : 0] FPD_AXI_NOC6_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARBURST" *)
output wire [1 : 0] FPD_AXI_NOC6_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARLOCK" *)
output wire FPD_AXI_NOC6_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARCACHE" *)
output wire [3 : 0] FPD_AXI_NOC6_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARPROT" *)
output wire [2 : 0] FPD_AXI_NOC6_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARVALID" *)
output wire FPD_AXI_NOC6_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARUSER" *)
output wire [15 : 0] FPD_AXI_NOC6_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARREADY" *)
input wire FPD_AXI_NOC6_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RID" *)
input wire [15 : 0] FPD_AXI_NOC6_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RDATA" *)
input wire [127 : 0] FPD_AXI_NOC6_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RRESP" *)
input wire [1 : 0] FPD_AXI_NOC6_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RLAST" *)
input wire FPD_AXI_NOC6_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RVALID" *)
input wire FPD_AXI_NOC6_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RREADY" *)
output wire FPD_AXI_NOC6_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWQOS" *)
output wire [3 : 0] FPD_AXI_NOC6_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARQOS" *)
output wire [3 : 0] FPD_AXI_NOC6_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC7, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 933323975, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc7_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 7" *)
output wire [15 : 0] FPD_AXI_NOC7_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWADDR" *)
output wire [63 : 0] FPD_AXI_NOC7_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWLEN" *)
output wire [7 : 0] FPD_AXI_NOC7_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWSIZE" *)
output wire [2 : 0] FPD_AXI_NOC7_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWBURST" *)
output wire [1 : 0] FPD_AXI_NOC7_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWLOCK" *)
output wire FPD_AXI_NOC7_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWCACHE" *)
output wire [3 : 0] FPD_AXI_NOC7_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWPROT" *)
output wire [2 : 0] FPD_AXI_NOC7_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWVALID" *)
output wire FPD_AXI_NOC7_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWUSER" *)
output wire [15 : 0] FPD_AXI_NOC7_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWREADY" *)
input wire FPD_AXI_NOC7_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WDATA" *)
output wire [127 : 0] FPD_AXI_NOC7_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WSTRB" *)
output wire [15 : 0] FPD_AXI_NOC7_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WUSER" *)
output wire [15 : 0] FPD_AXI_NOC7_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WLAST" *)
output wire FPD_AXI_NOC7_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WVALID" *)
output wire FPD_AXI_NOC7_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WREADY" *)
input wire FPD_AXI_NOC7_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BID" *)
input wire [15 : 0] FPD_AXI_NOC7_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BRESP" *)
input wire [1 : 0] FPD_AXI_NOC7_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BVALID" *)
input wire FPD_AXI_NOC7_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BREADY" *)
output wire FPD_AXI_NOC7_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARID" *)
output wire [15 : 0] FPD_AXI_NOC7_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARADDR" *)
output wire [63 : 0] FPD_AXI_NOC7_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARLEN" *)
output wire [7 : 0] FPD_AXI_NOC7_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARSIZE" *)
output wire [2 : 0] FPD_AXI_NOC7_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARBURST" *)
output wire [1 : 0] FPD_AXI_NOC7_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARLOCK" *)
output wire FPD_AXI_NOC7_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARCACHE" *)
output wire [3 : 0] FPD_AXI_NOC7_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARPROT" *)
output wire [2 : 0] FPD_AXI_NOC7_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARVALID" *)
output wire FPD_AXI_NOC7_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARUSER" *)
output wire [15 : 0] FPD_AXI_NOC7_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARREADY" *)
input wire FPD_AXI_NOC7_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RID" *)
input wire [15 : 0] FPD_AXI_NOC7_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RDATA" *)
input wire [127 : 0] FPD_AXI_NOC7_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RRESP" *)
input wire [1 : 0] FPD_AXI_NOC7_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RLAST" *)
input wire FPD_AXI_NOC7_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RVALID" *)
input wire FPD_AXI_NOC7_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RREADY" *)
output wire FPD_AXI_NOC7_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWQOS" *)
output wire [3 : 0] FPD_AXI_NOC7_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARQOS" *)
output wire [3 : 0] FPD_AXI_NOC7_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME LPD_AXI_NOC0, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 874991272, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_lpd_axi_noc0_clk, NUM_READ_THREA\
DS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_rpu, PHYSICAL_CHANNEL PS_RPU_TO_NOC_NMU, INDEX 0" *)
output wire [15 : 0] LPD_AXI_NOC0_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWADDR" *)
output wire [63 : 0] LPD_AXI_NOC0_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWLEN" *)
output wire [7 : 0] LPD_AXI_NOC0_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWSIZE" *)
output wire [2 : 0] LPD_AXI_NOC0_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWBURST" *)
output wire [1 : 0] LPD_AXI_NOC0_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWLOCK" *)
output wire LPD_AXI_NOC0_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWCACHE" *)
output wire [3 : 0] LPD_AXI_NOC0_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWPROT" *)
output wire [2 : 0] LPD_AXI_NOC0_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWVALID" *)
output wire LPD_AXI_NOC0_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWUSER" *)
output wire [15 : 0] LPD_AXI_NOC0_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWREADY" *)
input wire LPD_AXI_NOC0_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WDATA" *)
output wire [127 : 0] LPD_AXI_NOC0_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WSTRB" *)
output wire [15 : 0] LPD_AXI_NOC0_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WLAST" *)
output wire LPD_AXI_NOC0_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WVALID" *)
output wire LPD_AXI_NOC0_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WREADY" *)
input wire LPD_AXI_NOC0_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BID" *)
input wire [15 : 0] LPD_AXI_NOC0_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BRESP" *)
input wire [1 : 0] LPD_AXI_NOC0_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BVALID" *)
input wire LPD_AXI_NOC0_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BREADY" *)
output wire LPD_AXI_NOC0_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARID" *)
output wire [15 : 0] LPD_AXI_NOC0_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARADDR" *)
output wire [63 : 0] LPD_AXI_NOC0_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARLEN" *)
output wire [7 : 0] LPD_AXI_NOC0_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARSIZE" *)
output wire [2 : 0] LPD_AXI_NOC0_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARBURST" *)
output wire [1 : 0] LPD_AXI_NOC0_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARLOCK" *)
output wire LPD_AXI_NOC0_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARCACHE" *)
output wire [3 : 0] LPD_AXI_NOC0_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARPROT" *)
output wire [2 : 0] LPD_AXI_NOC0_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARVALID" *)
output wire LPD_AXI_NOC0_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARUSER" *)
output wire [15 : 0] LPD_AXI_NOC0_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARREADY" *)
input wire LPD_AXI_NOC0_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RID" *)
input wire [15 : 0] LPD_AXI_NOC0_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RDATA" *)
input wire [127 : 0] LPD_AXI_NOC0_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RRESP" *)
input wire [1 : 0] LPD_AXI_NOC0_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RLAST" *)
input wire LPD_AXI_NOC0_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RVALID" *)
input wire LPD_AXI_NOC0_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RREADY" *)
output wire LPD_AXI_NOC0_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWQOS" *)
output wire [3 : 0] LPD_AXI_NOC0_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARQOS" *)
output wire [3 : 0] LPD_AXI_NOC0_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARADDR" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME PMC_AXI_NOC0, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 460000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 16, BUSER_WIDTH 16, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_pmc_axi_noc0_clk, NUM_READ_TH\
READS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_pmc, PHYSICAL_CHANNEL PS_PMC_TO_NOC_NMU, INDEX 0" *)
output wire [63 : 0] PMC_AXI_NOC0_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARBURST" *)
output wire [1 : 0] PMC_AXI_NOC0_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARCACHE" *)
output wire [3 : 0] PMC_AXI_NOC0_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARID" *)
output wire [15 : 0] PMC_AXI_NOC0_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARLEN" *)
output wire [7 : 0] PMC_AXI_NOC0_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARLOCK" *)
output wire PMC_AXI_NOC0_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARPROT" *)
output wire [2 : 0] PMC_AXI_NOC0_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARQOS" *)
output wire [3 : 0] PMC_AXI_NOC0_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARREGION" *)
output wire [3 : 0] PMC_AXI_NOC0_arregion;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARSIZE" *)
output wire [2 : 0] PMC_AXI_NOC0_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARUSER" *)
output wire [15 : 0] PMC_AXI_NOC0_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARVALID" *)
output wire PMC_AXI_NOC0_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWADDR" *)
output wire [63 : 0] PMC_AXI_NOC0_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWBURST" *)
output wire [1 : 0] PMC_AXI_NOC0_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWCACHE" *)
output wire [3 : 0] PMC_AXI_NOC0_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWID" *)
output wire [15 : 0] PMC_AXI_NOC0_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWLEN" *)
output wire [7 : 0] PMC_AXI_NOC0_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWLOCK" *)
output wire PMC_AXI_NOC0_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWPROT" *)
output wire [2 : 0] PMC_AXI_NOC0_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWQOS" *)
output wire [3 : 0] PMC_AXI_NOC0_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWREGION" *)
output wire [3 : 0] PMC_AXI_NOC0_awregion;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWSIZE" *)
output wire [2 : 0] PMC_AXI_NOC0_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWUSER" *)
output wire [15 : 0] PMC_AXI_NOC0_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWVALID" *)
output wire PMC_AXI_NOC0_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BREADY" *)
output wire PMC_AXI_NOC0_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RREADY" *)
output wire PMC_AXI_NOC0_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WDATA" *)
output wire [127 : 0] PMC_AXI_NOC0_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WID" *)
output wire [15 : 0] PMC_AXI_NOC0_wid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WLAST" *)
output wire PMC_AXI_NOC0_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WSTRB" *)
output wire [15 : 0] PMC_AXI_NOC0_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WUSER" *)
output wire [15 : 0] PMC_AXI_NOC0_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WVALID" *)
output wire PMC_AXI_NOC0_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARREADY" *)
input wire PMC_AXI_NOC0_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWREADY" *)
input wire PMC_AXI_NOC0_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BID" *)
input wire [15 : 0] PMC_AXI_NOC0_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BRESP" *)
input wire [1 : 0] PMC_AXI_NOC0_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BUSER" *)
input wire [15 : 0] PMC_AXI_NOC0_buser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BVALID" *)
input wire PMC_AXI_NOC0_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RDATA" *)
input wire [127 : 0] PMC_AXI_NOC0_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RID" *)
input wire [15 : 0] PMC_AXI_NOC0_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RLAST" *)
input wire PMC_AXI_NOC0_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RRESP" *)
input wire [1 : 0] PMC_AXI_NOC0_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RUSER" *)
input wire [15 : 0] PMC_AXI_NOC0_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RVALID" *)
input wire PMC_AXI_NOC0_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WREADY" *)
input wire PMC_AXI_NOC0_wready;

  bd_7f7a inst (
    .pl0_ref_clk(pl0_ref_clk),
    .pl0_resetn(pl0_resetn),
    .fpd_axi_noc0_clk(fpd_axi_noc0_clk),
    .fpd_axi_noc1_clk(fpd_axi_noc1_clk),
    .fpd_axi_noc2_clk(fpd_axi_noc2_clk),
    .fpd_axi_noc3_clk(fpd_axi_noc3_clk),
    .fpd_axi_noc4_clk(fpd_axi_noc4_clk),
    .fpd_axi_noc5_clk(fpd_axi_noc5_clk),
    .fpd_axi_noc6_clk(fpd_axi_noc6_clk),
    .fpd_axi_noc7_clk(fpd_axi_noc7_clk),
    .lpd_axi_noc0_clk(lpd_axi_noc0_clk),
    .pmc_axi_noc0_clk(pmc_axi_noc0_clk),
    .FPD_AXI_NOC0_awid(FPD_AXI_NOC0_awid),
    .FPD_AXI_NOC0_awaddr(FPD_AXI_NOC0_awaddr),
    .FPD_AXI_NOC0_awlen(FPD_AXI_NOC0_awlen),
    .FPD_AXI_NOC0_awsize(FPD_AXI_NOC0_awsize),
    .FPD_AXI_NOC0_awburst(FPD_AXI_NOC0_awburst),
    .FPD_AXI_NOC0_awlock(FPD_AXI_NOC0_awlock),
    .FPD_AXI_NOC0_awcache(FPD_AXI_NOC0_awcache),
    .FPD_AXI_NOC0_awprot(FPD_AXI_NOC0_awprot),
    .FPD_AXI_NOC0_awvalid(FPD_AXI_NOC0_awvalid),
    .FPD_AXI_NOC0_awuser(FPD_AXI_NOC0_awuser),
    .FPD_AXI_NOC0_awready(FPD_AXI_NOC0_awready),
    .FPD_AXI_NOC0_wdata(FPD_AXI_NOC0_wdata),
    .FPD_AXI_NOC0_wstrb(FPD_AXI_NOC0_wstrb),
    .FPD_AXI_NOC0_wuser(FPD_AXI_NOC0_wuser),
    .FPD_AXI_NOC0_wlast(FPD_AXI_NOC0_wlast),
    .FPD_AXI_NOC0_wvalid(FPD_AXI_NOC0_wvalid),
    .FPD_AXI_NOC0_wready(FPD_AXI_NOC0_wready),
    .FPD_AXI_NOC0_bid(FPD_AXI_NOC0_bid),
    .FPD_AXI_NOC0_bresp(FPD_AXI_NOC0_bresp),
    .FPD_AXI_NOC0_bvalid(FPD_AXI_NOC0_bvalid),
    .FPD_AXI_NOC0_bready(FPD_AXI_NOC0_bready),
    .FPD_AXI_NOC0_arid(FPD_AXI_NOC0_arid),
    .FPD_AXI_NOC0_araddr(FPD_AXI_NOC0_araddr),
    .FPD_AXI_NOC0_arlen(FPD_AXI_NOC0_arlen),
    .FPD_AXI_NOC0_arsize(FPD_AXI_NOC0_arsize),
    .FPD_AXI_NOC0_arburst(FPD_AXI_NOC0_arburst),
    .FPD_AXI_NOC0_arlock(FPD_AXI_NOC0_arlock),
    .FPD_AXI_NOC0_arcache(FPD_AXI_NOC0_arcache),
    .FPD_AXI_NOC0_arprot(FPD_AXI_NOC0_arprot),
    .FPD_AXI_NOC0_arvalid(FPD_AXI_NOC0_arvalid),
    .FPD_AXI_NOC0_aruser(FPD_AXI_NOC0_aruser),
    .FPD_AXI_NOC0_arready(FPD_AXI_NOC0_arready),
    .FPD_AXI_NOC0_rid(FPD_AXI_NOC0_rid),
    .FPD_AXI_NOC0_rdata(FPD_AXI_NOC0_rdata),
    .FPD_AXI_NOC0_rresp(FPD_AXI_NOC0_rresp),
    .FPD_AXI_NOC0_rlast(FPD_AXI_NOC0_rlast),
    .FPD_AXI_NOC0_rvalid(FPD_AXI_NOC0_rvalid),
    .FPD_AXI_NOC0_rready(FPD_AXI_NOC0_rready),
    .FPD_AXI_NOC0_awqos(FPD_AXI_NOC0_awqos),
    .FPD_AXI_NOC0_arqos(FPD_AXI_NOC0_arqos),
    .FPD_AXI_NOC1_awid(FPD_AXI_NOC1_awid),
    .FPD_AXI_NOC1_awaddr(FPD_AXI_NOC1_awaddr),
    .FPD_AXI_NOC1_awlen(FPD_AXI_NOC1_awlen),
    .FPD_AXI_NOC1_awsize(FPD_AXI_NOC1_awsize),
    .FPD_AXI_NOC1_awburst(FPD_AXI_NOC1_awburst),
    .FPD_AXI_NOC1_awlock(FPD_AXI_NOC1_awlock),
    .FPD_AXI_NOC1_awcache(FPD_AXI_NOC1_awcache),
    .FPD_AXI_NOC1_awprot(FPD_AXI_NOC1_awprot),
    .FPD_AXI_NOC1_awvalid(FPD_AXI_NOC1_awvalid),
    .FPD_AXI_NOC1_awuser(FPD_AXI_NOC1_awuser),
    .FPD_AXI_NOC1_awready(FPD_AXI_NOC1_awready),
    .FPD_AXI_NOC1_wdata(FPD_AXI_NOC1_wdata),
    .FPD_AXI_NOC1_wstrb(FPD_AXI_NOC1_wstrb),
    .FPD_AXI_NOC1_wuser(FPD_AXI_NOC1_wuser),
    .FPD_AXI_NOC1_wlast(FPD_AXI_NOC1_wlast),
    .FPD_AXI_NOC1_wvalid(FPD_AXI_NOC1_wvalid),
    .FPD_AXI_NOC1_wready(FPD_AXI_NOC1_wready),
    .FPD_AXI_NOC1_bid(FPD_AXI_NOC1_bid),
    .FPD_AXI_NOC1_bresp(FPD_AXI_NOC1_bresp),
    .FPD_AXI_NOC1_bvalid(FPD_AXI_NOC1_bvalid),
    .FPD_AXI_NOC1_bready(FPD_AXI_NOC1_bready),
    .FPD_AXI_NOC1_arid(FPD_AXI_NOC1_arid),
    .FPD_AXI_NOC1_araddr(FPD_AXI_NOC1_araddr),
    .FPD_AXI_NOC1_arlen(FPD_AXI_NOC1_arlen),
    .FPD_AXI_NOC1_arsize(FPD_AXI_NOC1_arsize),
    .FPD_AXI_NOC1_arburst(FPD_AXI_NOC1_arburst),
    .FPD_AXI_NOC1_arlock(FPD_AXI_NOC1_arlock),
    .FPD_AXI_NOC1_arcache(FPD_AXI_NOC1_arcache),
    .FPD_AXI_NOC1_arprot(FPD_AXI_NOC1_arprot),
    .FPD_AXI_NOC1_arvalid(FPD_AXI_NOC1_arvalid),
    .FPD_AXI_NOC1_aruser(FPD_AXI_NOC1_aruser),
    .FPD_AXI_NOC1_arready(FPD_AXI_NOC1_arready),
    .FPD_AXI_NOC1_rid(FPD_AXI_NOC1_rid),
    .FPD_AXI_NOC1_rdata(FPD_AXI_NOC1_rdata),
    .FPD_AXI_NOC1_rresp(FPD_AXI_NOC1_rresp),
    .FPD_AXI_NOC1_rlast(FPD_AXI_NOC1_rlast),
    .FPD_AXI_NOC1_rvalid(FPD_AXI_NOC1_rvalid),
    .FPD_AXI_NOC1_rready(FPD_AXI_NOC1_rready),
    .FPD_AXI_NOC1_awqos(FPD_AXI_NOC1_awqos),
    .FPD_AXI_NOC1_arqos(FPD_AXI_NOC1_arqos),
    .FPD_AXI_NOC2_awid(FPD_AXI_NOC2_awid),
    .FPD_AXI_NOC2_awaddr(FPD_AXI_NOC2_awaddr),
    .FPD_AXI_NOC2_awlen(FPD_AXI_NOC2_awlen),
    .FPD_AXI_NOC2_awsize(FPD_AXI_NOC2_awsize),
    .FPD_AXI_NOC2_awburst(FPD_AXI_NOC2_awburst),
    .FPD_AXI_NOC2_awlock(FPD_AXI_NOC2_awlock),
    .FPD_AXI_NOC2_awcache(FPD_AXI_NOC2_awcache),
    .FPD_AXI_NOC2_awprot(FPD_AXI_NOC2_awprot),
    .FPD_AXI_NOC2_awvalid(FPD_AXI_NOC2_awvalid),
    .FPD_AXI_NOC2_awuser(FPD_AXI_NOC2_awuser),
    .FPD_AXI_NOC2_awready(FPD_AXI_NOC2_awready),
    .FPD_AXI_NOC2_wdata(FPD_AXI_NOC2_wdata),
    .FPD_AXI_NOC2_wstrb(FPD_AXI_NOC2_wstrb),
    .FPD_AXI_NOC2_wuser(FPD_AXI_NOC2_wuser),
    .FPD_AXI_NOC2_wlast(FPD_AXI_NOC2_wlast),
    .FPD_AXI_NOC2_wvalid(FPD_AXI_NOC2_wvalid),
    .FPD_AXI_NOC2_wready(FPD_AXI_NOC2_wready),
    .FPD_AXI_NOC2_bid(FPD_AXI_NOC2_bid),
    .FPD_AXI_NOC2_bresp(FPD_AXI_NOC2_bresp),
    .FPD_AXI_NOC2_bvalid(FPD_AXI_NOC2_bvalid),
    .FPD_AXI_NOC2_bready(FPD_AXI_NOC2_bready),
    .FPD_AXI_NOC2_arid(FPD_AXI_NOC2_arid),
    .FPD_AXI_NOC2_araddr(FPD_AXI_NOC2_araddr),
    .FPD_AXI_NOC2_arlen(FPD_AXI_NOC2_arlen),
    .FPD_AXI_NOC2_arsize(FPD_AXI_NOC2_arsize),
    .FPD_AXI_NOC2_arburst(FPD_AXI_NOC2_arburst),
    .FPD_AXI_NOC2_arlock(FPD_AXI_NOC2_arlock),
    .FPD_AXI_NOC2_arcache(FPD_AXI_NOC2_arcache),
    .FPD_AXI_NOC2_arprot(FPD_AXI_NOC2_arprot),
    .FPD_AXI_NOC2_arvalid(FPD_AXI_NOC2_arvalid),
    .FPD_AXI_NOC2_aruser(FPD_AXI_NOC2_aruser),
    .FPD_AXI_NOC2_arready(FPD_AXI_NOC2_arready),
    .FPD_AXI_NOC2_rid(FPD_AXI_NOC2_rid),
    .FPD_AXI_NOC2_rdata(FPD_AXI_NOC2_rdata),
    .FPD_AXI_NOC2_rresp(FPD_AXI_NOC2_rresp),
    .FPD_AXI_NOC2_rlast(FPD_AXI_NOC2_rlast),
    .FPD_AXI_NOC2_rvalid(FPD_AXI_NOC2_rvalid),
    .FPD_AXI_NOC2_rready(FPD_AXI_NOC2_rready),
    .FPD_AXI_NOC2_awqos(FPD_AXI_NOC2_awqos),
    .FPD_AXI_NOC2_arqos(FPD_AXI_NOC2_arqos),
    .FPD_AXI_NOC3_awid(FPD_AXI_NOC3_awid),
    .FPD_AXI_NOC3_awaddr(FPD_AXI_NOC3_awaddr),
    .FPD_AXI_NOC3_awlen(FPD_AXI_NOC3_awlen),
    .FPD_AXI_NOC3_awsize(FPD_AXI_NOC3_awsize),
    .FPD_AXI_NOC3_awburst(FPD_AXI_NOC3_awburst),
    .FPD_AXI_NOC3_awlock(FPD_AXI_NOC3_awlock),
    .FPD_AXI_NOC3_awcache(FPD_AXI_NOC3_awcache),
    .FPD_AXI_NOC3_awprot(FPD_AXI_NOC3_awprot),
    .FPD_AXI_NOC3_awvalid(FPD_AXI_NOC3_awvalid),
    .FPD_AXI_NOC3_awuser(FPD_AXI_NOC3_awuser),
    .FPD_AXI_NOC3_awready(FPD_AXI_NOC3_awready),
    .FPD_AXI_NOC3_wdata(FPD_AXI_NOC3_wdata),
    .FPD_AXI_NOC3_wstrb(FPD_AXI_NOC3_wstrb),
    .FPD_AXI_NOC3_wuser(FPD_AXI_NOC3_wuser),
    .FPD_AXI_NOC3_wlast(FPD_AXI_NOC3_wlast),
    .FPD_AXI_NOC3_wvalid(FPD_AXI_NOC3_wvalid),
    .FPD_AXI_NOC3_wready(FPD_AXI_NOC3_wready),
    .FPD_AXI_NOC3_bid(FPD_AXI_NOC3_bid),
    .FPD_AXI_NOC3_bresp(FPD_AXI_NOC3_bresp),
    .FPD_AXI_NOC3_bvalid(FPD_AXI_NOC3_bvalid),
    .FPD_AXI_NOC3_bready(FPD_AXI_NOC3_bready),
    .FPD_AXI_NOC3_arid(FPD_AXI_NOC3_arid),
    .FPD_AXI_NOC3_araddr(FPD_AXI_NOC3_araddr),
    .FPD_AXI_NOC3_arlen(FPD_AXI_NOC3_arlen),
    .FPD_AXI_NOC3_arsize(FPD_AXI_NOC3_arsize),
    .FPD_AXI_NOC3_arburst(FPD_AXI_NOC3_arburst),
    .FPD_AXI_NOC3_arlock(FPD_AXI_NOC3_arlock),
    .FPD_AXI_NOC3_arcache(FPD_AXI_NOC3_arcache),
    .FPD_AXI_NOC3_arprot(FPD_AXI_NOC3_arprot),
    .FPD_AXI_NOC3_arvalid(FPD_AXI_NOC3_arvalid),
    .FPD_AXI_NOC3_aruser(FPD_AXI_NOC3_aruser),
    .FPD_AXI_NOC3_arready(FPD_AXI_NOC3_arready),
    .FPD_AXI_NOC3_rid(FPD_AXI_NOC3_rid),
    .FPD_AXI_NOC3_rdata(FPD_AXI_NOC3_rdata),
    .FPD_AXI_NOC3_rresp(FPD_AXI_NOC3_rresp),
    .FPD_AXI_NOC3_rlast(FPD_AXI_NOC3_rlast),
    .FPD_AXI_NOC3_rvalid(FPD_AXI_NOC3_rvalid),
    .FPD_AXI_NOC3_rready(FPD_AXI_NOC3_rready),
    .FPD_AXI_NOC3_awqos(FPD_AXI_NOC3_awqos),
    .FPD_AXI_NOC3_arqos(FPD_AXI_NOC3_arqos),
    .FPD_AXI_NOC4_awid(FPD_AXI_NOC4_awid),
    .FPD_AXI_NOC4_awaddr(FPD_AXI_NOC4_awaddr),
    .FPD_AXI_NOC4_awlen(FPD_AXI_NOC4_awlen),
    .FPD_AXI_NOC4_awsize(FPD_AXI_NOC4_awsize),
    .FPD_AXI_NOC4_awburst(FPD_AXI_NOC4_awburst),
    .FPD_AXI_NOC4_awlock(FPD_AXI_NOC4_awlock),
    .FPD_AXI_NOC4_awcache(FPD_AXI_NOC4_awcache),
    .FPD_AXI_NOC4_awprot(FPD_AXI_NOC4_awprot),
    .FPD_AXI_NOC4_awvalid(FPD_AXI_NOC4_awvalid),
    .FPD_AXI_NOC4_awuser(FPD_AXI_NOC4_awuser),
    .FPD_AXI_NOC4_awready(FPD_AXI_NOC4_awready),
    .FPD_AXI_NOC4_wdata(FPD_AXI_NOC4_wdata),
    .FPD_AXI_NOC4_wstrb(FPD_AXI_NOC4_wstrb),
    .FPD_AXI_NOC4_wuser(FPD_AXI_NOC4_wuser),
    .FPD_AXI_NOC4_wlast(FPD_AXI_NOC4_wlast),
    .FPD_AXI_NOC4_wvalid(FPD_AXI_NOC4_wvalid),
    .FPD_AXI_NOC4_wready(FPD_AXI_NOC4_wready),
    .FPD_AXI_NOC4_bid(FPD_AXI_NOC4_bid),
    .FPD_AXI_NOC4_bresp(FPD_AXI_NOC4_bresp),
    .FPD_AXI_NOC4_bvalid(FPD_AXI_NOC4_bvalid),
    .FPD_AXI_NOC4_bready(FPD_AXI_NOC4_bready),
    .FPD_AXI_NOC4_arid(FPD_AXI_NOC4_arid),
    .FPD_AXI_NOC4_araddr(FPD_AXI_NOC4_araddr),
    .FPD_AXI_NOC4_arlen(FPD_AXI_NOC4_arlen),
    .FPD_AXI_NOC4_arsize(FPD_AXI_NOC4_arsize),
    .FPD_AXI_NOC4_arburst(FPD_AXI_NOC4_arburst),
    .FPD_AXI_NOC4_arlock(FPD_AXI_NOC4_arlock),
    .FPD_AXI_NOC4_arcache(FPD_AXI_NOC4_arcache),
    .FPD_AXI_NOC4_arprot(FPD_AXI_NOC4_arprot),
    .FPD_AXI_NOC4_arvalid(FPD_AXI_NOC4_arvalid),
    .FPD_AXI_NOC4_aruser(FPD_AXI_NOC4_aruser),
    .FPD_AXI_NOC4_arready(FPD_AXI_NOC4_arready),
    .FPD_AXI_NOC4_rid(FPD_AXI_NOC4_rid),
    .FPD_AXI_NOC4_rdata(FPD_AXI_NOC4_rdata),
    .FPD_AXI_NOC4_rresp(FPD_AXI_NOC4_rresp),
    .FPD_AXI_NOC4_rlast(FPD_AXI_NOC4_rlast),
    .FPD_AXI_NOC4_rvalid(FPD_AXI_NOC4_rvalid),
    .FPD_AXI_NOC4_rready(FPD_AXI_NOC4_rready),
    .FPD_AXI_NOC4_awqos(FPD_AXI_NOC4_awqos),
    .FPD_AXI_NOC4_arqos(FPD_AXI_NOC4_arqos),
    .FPD_AXI_NOC5_awid(FPD_AXI_NOC5_awid),
    .FPD_AXI_NOC5_awaddr(FPD_AXI_NOC5_awaddr),
    .FPD_AXI_NOC5_awlen(FPD_AXI_NOC5_awlen),
    .FPD_AXI_NOC5_awsize(FPD_AXI_NOC5_awsize),
    .FPD_AXI_NOC5_awburst(FPD_AXI_NOC5_awburst),
    .FPD_AXI_NOC5_awlock(FPD_AXI_NOC5_awlock),
    .FPD_AXI_NOC5_awcache(FPD_AXI_NOC5_awcache),
    .FPD_AXI_NOC5_awprot(FPD_AXI_NOC5_awprot),
    .FPD_AXI_NOC5_awvalid(FPD_AXI_NOC5_awvalid),
    .FPD_AXI_NOC5_awuser(FPD_AXI_NOC5_awuser),
    .FPD_AXI_NOC5_awready(FPD_AXI_NOC5_awready),
    .FPD_AXI_NOC5_wdata(FPD_AXI_NOC5_wdata),
    .FPD_AXI_NOC5_wstrb(FPD_AXI_NOC5_wstrb),
    .FPD_AXI_NOC5_wuser(FPD_AXI_NOC5_wuser),
    .FPD_AXI_NOC5_wlast(FPD_AXI_NOC5_wlast),
    .FPD_AXI_NOC5_wvalid(FPD_AXI_NOC5_wvalid),
    .FPD_AXI_NOC5_wready(FPD_AXI_NOC5_wready),
    .FPD_AXI_NOC5_bid(FPD_AXI_NOC5_bid),
    .FPD_AXI_NOC5_bresp(FPD_AXI_NOC5_bresp),
    .FPD_AXI_NOC5_bvalid(FPD_AXI_NOC5_bvalid),
    .FPD_AXI_NOC5_bready(FPD_AXI_NOC5_bready),
    .FPD_AXI_NOC5_arid(FPD_AXI_NOC5_arid),
    .FPD_AXI_NOC5_araddr(FPD_AXI_NOC5_araddr),
    .FPD_AXI_NOC5_arlen(FPD_AXI_NOC5_arlen),
    .FPD_AXI_NOC5_arsize(FPD_AXI_NOC5_arsize),
    .FPD_AXI_NOC5_arburst(FPD_AXI_NOC5_arburst),
    .FPD_AXI_NOC5_arlock(FPD_AXI_NOC5_arlock),
    .FPD_AXI_NOC5_arcache(FPD_AXI_NOC5_arcache),
    .FPD_AXI_NOC5_arprot(FPD_AXI_NOC5_arprot),
    .FPD_AXI_NOC5_arvalid(FPD_AXI_NOC5_arvalid),
    .FPD_AXI_NOC5_aruser(FPD_AXI_NOC5_aruser),
    .FPD_AXI_NOC5_arready(FPD_AXI_NOC5_arready),
    .FPD_AXI_NOC5_rid(FPD_AXI_NOC5_rid),
    .FPD_AXI_NOC5_rdata(FPD_AXI_NOC5_rdata),
    .FPD_AXI_NOC5_rresp(FPD_AXI_NOC5_rresp),
    .FPD_AXI_NOC5_rlast(FPD_AXI_NOC5_rlast),
    .FPD_AXI_NOC5_rvalid(FPD_AXI_NOC5_rvalid),
    .FPD_AXI_NOC5_rready(FPD_AXI_NOC5_rready),
    .FPD_AXI_NOC5_awqos(FPD_AXI_NOC5_awqos),
    .FPD_AXI_NOC5_arqos(FPD_AXI_NOC5_arqos),
    .FPD_AXI_NOC6_awid(FPD_AXI_NOC6_awid),
    .FPD_AXI_NOC6_awaddr(FPD_AXI_NOC6_awaddr),
    .FPD_AXI_NOC6_awlen(FPD_AXI_NOC6_awlen),
    .FPD_AXI_NOC6_awsize(FPD_AXI_NOC6_awsize),
    .FPD_AXI_NOC6_awburst(FPD_AXI_NOC6_awburst),
    .FPD_AXI_NOC6_awlock(FPD_AXI_NOC6_awlock),
    .FPD_AXI_NOC6_awcache(FPD_AXI_NOC6_awcache),
    .FPD_AXI_NOC6_awprot(FPD_AXI_NOC6_awprot),
    .FPD_AXI_NOC6_awvalid(FPD_AXI_NOC6_awvalid),
    .FPD_AXI_NOC6_awuser(FPD_AXI_NOC6_awuser),
    .FPD_AXI_NOC6_awready(FPD_AXI_NOC6_awready),
    .FPD_AXI_NOC6_wdata(FPD_AXI_NOC6_wdata),
    .FPD_AXI_NOC6_wstrb(FPD_AXI_NOC6_wstrb),
    .FPD_AXI_NOC6_wuser(FPD_AXI_NOC6_wuser),
    .FPD_AXI_NOC6_wlast(FPD_AXI_NOC6_wlast),
    .FPD_AXI_NOC6_wvalid(FPD_AXI_NOC6_wvalid),
    .FPD_AXI_NOC6_wready(FPD_AXI_NOC6_wready),
    .FPD_AXI_NOC6_bid(FPD_AXI_NOC6_bid),
    .FPD_AXI_NOC6_bresp(FPD_AXI_NOC6_bresp),
    .FPD_AXI_NOC6_bvalid(FPD_AXI_NOC6_bvalid),
    .FPD_AXI_NOC6_bready(FPD_AXI_NOC6_bready),
    .FPD_AXI_NOC6_arid(FPD_AXI_NOC6_arid),
    .FPD_AXI_NOC6_araddr(FPD_AXI_NOC6_araddr),
    .FPD_AXI_NOC6_arlen(FPD_AXI_NOC6_arlen),
    .FPD_AXI_NOC6_arsize(FPD_AXI_NOC6_arsize),
    .FPD_AXI_NOC6_arburst(FPD_AXI_NOC6_arburst),
    .FPD_AXI_NOC6_arlock(FPD_AXI_NOC6_arlock),
    .FPD_AXI_NOC6_arcache(FPD_AXI_NOC6_arcache),
    .FPD_AXI_NOC6_arprot(FPD_AXI_NOC6_arprot),
    .FPD_AXI_NOC6_arvalid(FPD_AXI_NOC6_arvalid),
    .FPD_AXI_NOC6_aruser(FPD_AXI_NOC6_aruser),
    .FPD_AXI_NOC6_arready(FPD_AXI_NOC6_arready),
    .FPD_AXI_NOC6_rid(FPD_AXI_NOC6_rid),
    .FPD_AXI_NOC6_rdata(FPD_AXI_NOC6_rdata),
    .FPD_AXI_NOC6_rresp(FPD_AXI_NOC6_rresp),
    .FPD_AXI_NOC6_rlast(FPD_AXI_NOC6_rlast),
    .FPD_AXI_NOC6_rvalid(FPD_AXI_NOC6_rvalid),
    .FPD_AXI_NOC6_rready(FPD_AXI_NOC6_rready),
    .FPD_AXI_NOC6_awqos(FPD_AXI_NOC6_awqos),
    .FPD_AXI_NOC6_arqos(FPD_AXI_NOC6_arqos),
    .FPD_AXI_NOC7_awid(FPD_AXI_NOC7_awid),
    .FPD_AXI_NOC7_awaddr(FPD_AXI_NOC7_awaddr),
    .FPD_AXI_NOC7_awlen(FPD_AXI_NOC7_awlen),
    .FPD_AXI_NOC7_awsize(FPD_AXI_NOC7_awsize),
    .FPD_AXI_NOC7_awburst(FPD_AXI_NOC7_awburst),
    .FPD_AXI_NOC7_awlock(FPD_AXI_NOC7_awlock),
    .FPD_AXI_NOC7_awcache(FPD_AXI_NOC7_awcache),
    .FPD_AXI_NOC7_awprot(FPD_AXI_NOC7_awprot),
    .FPD_AXI_NOC7_awvalid(FPD_AXI_NOC7_awvalid),
    .FPD_AXI_NOC7_awuser(FPD_AXI_NOC7_awuser),
    .FPD_AXI_NOC7_awready(FPD_AXI_NOC7_awready),
    .FPD_AXI_NOC7_wdata(FPD_AXI_NOC7_wdata),
    .FPD_AXI_NOC7_wstrb(FPD_AXI_NOC7_wstrb),
    .FPD_AXI_NOC7_wuser(FPD_AXI_NOC7_wuser),
    .FPD_AXI_NOC7_wlast(FPD_AXI_NOC7_wlast),
    .FPD_AXI_NOC7_wvalid(FPD_AXI_NOC7_wvalid),
    .FPD_AXI_NOC7_wready(FPD_AXI_NOC7_wready),
    .FPD_AXI_NOC7_bid(FPD_AXI_NOC7_bid),
    .FPD_AXI_NOC7_bresp(FPD_AXI_NOC7_bresp),
    .FPD_AXI_NOC7_bvalid(FPD_AXI_NOC7_bvalid),
    .FPD_AXI_NOC7_bready(FPD_AXI_NOC7_bready),
    .FPD_AXI_NOC7_arid(FPD_AXI_NOC7_arid),
    .FPD_AXI_NOC7_araddr(FPD_AXI_NOC7_araddr),
    .FPD_AXI_NOC7_arlen(FPD_AXI_NOC7_arlen),
    .FPD_AXI_NOC7_arsize(FPD_AXI_NOC7_arsize),
    .FPD_AXI_NOC7_arburst(FPD_AXI_NOC7_arburst),
    .FPD_AXI_NOC7_arlock(FPD_AXI_NOC7_arlock),
    .FPD_AXI_NOC7_arcache(FPD_AXI_NOC7_arcache),
    .FPD_AXI_NOC7_arprot(FPD_AXI_NOC7_arprot),
    .FPD_AXI_NOC7_arvalid(FPD_AXI_NOC7_arvalid),
    .FPD_AXI_NOC7_aruser(FPD_AXI_NOC7_aruser),
    .FPD_AXI_NOC7_arready(FPD_AXI_NOC7_arready),
    .FPD_AXI_NOC7_rid(FPD_AXI_NOC7_rid),
    .FPD_AXI_NOC7_rdata(FPD_AXI_NOC7_rdata),
    .FPD_AXI_NOC7_rresp(FPD_AXI_NOC7_rresp),
    .FPD_AXI_NOC7_rlast(FPD_AXI_NOC7_rlast),
    .FPD_AXI_NOC7_rvalid(FPD_AXI_NOC7_rvalid),
    .FPD_AXI_NOC7_rready(FPD_AXI_NOC7_rready),
    .FPD_AXI_NOC7_awqos(FPD_AXI_NOC7_awqos),
    .FPD_AXI_NOC7_arqos(FPD_AXI_NOC7_arqos),
    .LPD_AXI_NOC0_awid(LPD_AXI_NOC0_awid),
    .LPD_AXI_NOC0_awaddr(LPD_AXI_NOC0_awaddr),
    .LPD_AXI_NOC0_awlen(LPD_AXI_NOC0_awlen),
    .LPD_AXI_NOC0_awsize(LPD_AXI_NOC0_awsize),
    .LPD_AXI_NOC0_awburst(LPD_AXI_NOC0_awburst),
    .LPD_AXI_NOC0_awlock(LPD_AXI_NOC0_awlock),
    .LPD_AXI_NOC0_awcache(LPD_AXI_NOC0_awcache),
    .LPD_AXI_NOC0_awprot(LPD_AXI_NOC0_awprot),
    .LPD_AXI_NOC0_awvalid(LPD_AXI_NOC0_awvalid),
    .LPD_AXI_NOC0_awuser(LPD_AXI_NOC0_awuser),
    .LPD_AXI_NOC0_awready(LPD_AXI_NOC0_awready),
    .LPD_AXI_NOC0_wdata(LPD_AXI_NOC0_wdata),
    .LPD_AXI_NOC0_wstrb(LPD_AXI_NOC0_wstrb),
    .LPD_AXI_NOC0_wlast(LPD_AXI_NOC0_wlast),
    .LPD_AXI_NOC0_wvalid(LPD_AXI_NOC0_wvalid),
    .LPD_AXI_NOC0_wready(LPD_AXI_NOC0_wready),
    .LPD_AXI_NOC0_bid(LPD_AXI_NOC0_bid),
    .LPD_AXI_NOC0_bresp(LPD_AXI_NOC0_bresp),
    .LPD_AXI_NOC0_bvalid(LPD_AXI_NOC0_bvalid),
    .LPD_AXI_NOC0_bready(LPD_AXI_NOC0_bready),
    .LPD_AXI_NOC0_arid(LPD_AXI_NOC0_arid),
    .LPD_AXI_NOC0_araddr(LPD_AXI_NOC0_araddr),
    .LPD_AXI_NOC0_arlen(LPD_AXI_NOC0_arlen),
    .LPD_AXI_NOC0_arsize(LPD_AXI_NOC0_arsize),
    .LPD_AXI_NOC0_arburst(LPD_AXI_NOC0_arburst),
    .LPD_AXI_NOC0_arlock(LPD_AXI_NOC0_arlock),
    .LPD_AXI_NOC0_arcache(LPD_AXI_NOC0_arcache),
    .LPD_AXI_NOC0_arprot(LPD_AXI_NOC0_arprot),
    .LPD_AXI_NOC0_arvalid(LPD_AXI_NOC0_arvalid),
    .LPD_AXI_NOC0_aruser(LPD_AXI_NOC0_aruser),
    .LPD_AXI_NOC0_arready(LPD_AXI_NOC0_arready),
    .LPD_AXI_NOC0_rid(LPD_AXI_NOC0_rid),
    .LPD_AXI_NOC0_rdata(LPD_AXI_NOC0_rdata),
    .LPD_AXI_NOC0_rresp(LPD_AXI_NOC0_rresp),
    .LPD_AXI_NOC0_rlast(LPD_AXI_NOC0_rlast),
    .LPD_AXI_NOC0_rvalid(LPD_AXI_NOC0_rvalid),
    .LPD_AXI_NOC0_rready(LPD_AXI_NOC0_rready),
    .LPD_AXI_NOC0_awqos(LPD_AXI_NOC0_awqos),
    .LPD_AXI_NOC0_arqos(LPD_AXI_NOC0_arqos),
    .PMC_AXI_NOC0_araddr(PMC_AXI_NOC0_araddr),
    .PMC_AXI_NOC0_arburst(PMC_AXI_NOC0_arburst),
    .PMC_AXI_NOC0_arcache(PMC_AXI_NOC0_arcache),
    .PMC_AXI_NOC0_arid(PMC_AXI_NOC0_arid),
    .PMC_AXI_NOC0_arlen(PMC_AXI_NOC0_arlen),
    .PMC_AXI_NOC0_arlock(PMC_AXI_NOC0_arlock),
    .PMC_AXI_NOC0_arprot(PMC_AXI_NOC0_arprot),
    .PMC_AXI_NOC0_arqos(PMC_AXI_NOC0_arqos),
    .PMC_AXI_NOC0_arregion(PMC_AXI_NOC0_arregion),
    .PMC_AXI_NOC0_arsize(PMC_AXI_NOC0_arsize),
    .PMC_AXI_NOC0_aruser(PMC_AXI_NOC0_aruser),
    .PMC_AXI_NOC0_arvalid(PMC_AXI_NOC0_arvalid),
    .PMC_AXI_NOC0_awaddr(PMC_AXI_NOC0_awaddr),
    .PMC_AXI_NOC0_awburst(PMC_AXI_NOC0_awburst),
    .PMC_AXI_NOC0_awcache(PMC_AXI_NOC0_awcache),
    .PMC_AXI_NOC0_awid(PMC_AXI_NOC0_awid),
    .PMC_AXI_NOC0_awlen(PMC_AXI_NOC0_awlen),
    .PMC_AXI_NOC0_awlock(PMC_AXI_NOC0_awlock),
    .PMC_AXI_NOC0_awprot(PMC_AXI_NOC0_awprot),
    .PMC_AXI_NOC0_awqos(PMC_AXI_NOC0_awqos),
    .PMC_AXI_NOC0_awregion(PMC_AXI_NOC0_awregion),
    .PMC_AXI_NOC0_awsize(PMC_AXI_NOC0_awsize),
    .PMC_AXI_NOC0_awuser(PMC_AXI_NOC0_awuser),
    .PMC_AXI_NOC0_awvalid(PMC_AXI_NOC0_awvalid),
    .PMC_AXI_NOC0_bready(PMC_AXI_NOC0_bready),
    .PMC_AXI_NOC0_rready(PMC_AXI_NOC0_rready),
    .PMC_AXI_NOC0_wdata(PMC_AXI_NOC0_wdata),
    .PMC_AXI_NOC0_wid(PMC_AXI_NOC0_wid),
    .PMC_AXI_NOC0_wlast(PMC_AXI_NOC0_wlast),
    .PMC_AXI_NOC0_wstrb(PMC_AXI_NOC0_wstrb),
    .PMC_AXI_NOC0_wuser(PMC_AXI_NOC0_wuser),
    .PMC_AXI_NOC0_wvalid(PMC_AXI_NOC0_wvalid),
    .PMC_AXI_NOC0_arready(PMC_AXI_NOC0_arready),
    .PMC_AXI_NOC0_awready(PMC_AXI_NOC0_awready),
    .PMC_AXI_NOC0_bid(PMC_AXI_NOC0_bid),
    .PMC_AXI_NOC0_bresp(PMC_AXI_NOC0_bresp),
    .PMC_AXI_NOC0_buser(PMC_AXI_NOC0_buser),
    .PMC_AXI_NOC0_bvalid(PMC_AXI_NOC0_bvalid),
    .PMC_AXI_NOC0_rdata(PMC_AXI_NOC0_rdata),
    .PMC_AXI_NOC0_rid(PMC_AXI_NOC0_rid),
    .PMC_AXI_NOC0_rlast(PMC_AXI_NOC0_rlast),
    .PMC_AXI_NOC0_rresp(PMC_AXI_NOC0_rresp),
    .PMC_AXI_NOC0_ruser(PMC_AXI_NOC0_ruser),
    .PMC_AXI_NOC0_rvalid(PMC_AXI_NOC0_rvalid),
    .PMC_AXI_NOC0_wready(PMC_AXI_NOC0_wready)
  );
endmodule
