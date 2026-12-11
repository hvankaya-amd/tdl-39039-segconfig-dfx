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


//------------------------------------------------------------------------------------
// Filename:    top_led_ps_wizard_0_1_stub.sv
// Description: This HDL file is intended to be used with following simulators only:
//
//   Vivado Simulator (XSim)
//   Cadence Xcelium Simulator
//
//------------------------------------------------------------------------------------
`timescale 1ps/1ps

`ifdef XILINX_SIMULATOR

`ifndef XILINX_SIMULATOR_BITASBOOL
`define XILINX_SIMULATOR_BITASBOOL
typedef bit bit_as_bool;
`endif

(* SC_MODULE_EXPORT *)
module top_led_ps_wizard_0_1 (
  output bit_as_bool pl0_ref_clk,
  output bit_as_bool pl0_resetn,
  output bit_as_bool fpd_axi_noc0_clk,
  output bit_as_bool fpd_axi_noc1_clk,
  output bit_as_bool fpd_axi_noc2_clk,
  output bit_as_bool fpd_axi_noc3_clk,
  output bit_as_bool fpd_axi_noc4_clk,
  output bit_as_bool fpd_axi_noc5_clk,
  output bit_as_bool fpd_axi_noc6_clk,
  output bit_as_bool fpd_axi_noc7_clk,
  output bit_as_bool lpd_axi_noc0_clk,
  output bit_as_bool pmc_axi_noc0_clk,
  output bit [15 : 0] FPD_AXI_NOC0_awid,
  output bit [63 : 0] FPD_AXI_NOC0_awaddr,
  output bit [7 : 0] FPD_AXI_NOC0_awlen,
  output bit [2 : 0] FPD_AXI_NOC0_awsize,
  output bit [1 : 0] FPD_AXI_NOC0_awburst,
  output bit_as_bool FPD_AXI_NOC0_awlock,
  output bit [3 : 0] FPD_AXI_NOC0_awcache,
  output bit [2 : 0] FPD_AXI_NOC0_awprot,
  output bit_as_bool FPD_AXI_NOC0_awvalid,
  output bit [15 : 0] FPD_AXI_NOC0_awuser,
  input bit_as_bool FPD_AXI_NOC0_awready,
  output bit [127 : 0] FPD_AXI_NOC0_wdata,
  output bit [15 : 0] FPD_AXI_NOC0_wstrb,
  output bit [15 : 0] FPD_AXI_NOC0_wuser,
  output bit_as_bool FPD_AXI_NOC0_wlast,
  output bit_as_bool FPD_AXI_NOC0_wvalid,
  input bit_as_bool FPD_AXI_NOC0_wready,
  input bit [15 : 0] FPD_AXI_NOC0_bid,
  input bit [1 : 0] FPD_AXI_NOC0_bresp,
  input bit_as_bool FPD_AXI_NOC0_bvalid,
  output bit_as_bool FPD_AXI_NOC0_bready,
  output bit [15 : 0] FPD_AXI_NOC0_arid,
  output bit [63 : 0] FPD_AXI_NOC0_araddr,
  output bit [7 : 0] FPD_AXI_NOC0_arlen,
  output bit [2 : 0] FPD_AXI_NOC0_arsize,
  output bit [1 : 0] FPD_AXI_NOC0_arburst,
  output bit_as_bool FPD_AXI_NOC0_arlock,
  output bit [3 : 0] FPD_AXI_NOC0_arcache,
  output bit [2 : 0] FPD_AXI_NOC0_arprot,
  output bit_as_bool FPD_AXI_NOC0_arvalid,
  output bit [15 : 0] FPD_AXI_NOC0_aruser,
  input bit_as_bool FPD_AXI_NOC0_arready,
  input bit [15 : 0] FPD_AXI_NOC0_rid,
  input bit [127 : 0] FPD_AXI_NOC0_rdata,
  input bit [1 : 0] FPD_AXI_NOC0_rresp,
  input bit_as_bool FPD_AXI_NOC0_rlast,
  input bit_as_bool FPD_AXI_NOC0_rvalid,
  output bit_as_bool FPD_AXI_NOC0_rready,
  output bit [3 : 0] FPD_AXI_NOC0_awqos,
  output bit [3 : 0] FPD_AXI_NOC0_arqos,
  output bit [15 : 0] FPD_AXI_NOC1_awid,
  output bit [63 : 0] FPD_AXI_NOC1_awaddr,
  output bit [7 : 0] FPD_AXI_NOC1_awlen,
  output bit [2 : 0] FPD_AXI_NOC1_awsize,
  output bit [1 : 0] FPD_AXI_NOC1_awburst,
  output bit_as_bool FPD_AXI_NOC1_awlock,
  output bit [3 : 0] FPD_AXI_NOC1_awcache,
  output bit [2 : 0] FPD_AXI_NOC1_awprot,
  output bit_as_bool FPD_AXI_NOC1_awvalid,
  output bit [15 : 0] FPD_AXI_NOC1_awuser,
  input bit_as_bool FPD_AXI_NOC1_awready,
  output bit [127 : 0] FPD_AXI_NOC1_wdata,
  output bit [15 : 0] FPD_AXI_NOC1_wstrb,
  output bit [15 : 0] FPD_AXI_NOC1_wuser,
  output bit_as_bool FPD_AXI_NOC1_wlast,
  output bit_as_bool FPD_AXI_NOC1_wvalid,
  input bit_as_bool FPD_AXI_NOC1_wready,
  input bit [15 : 0] FPD_AXI_NOC1_bid,
  input bit [1 : 0] FPD_AXI_NOC1_bresp,
  input bit_as_bool FPD_AXI_NOC1_bvalid,
  output bit_as_bool FPD_AXI_NOC1_bready,
  output bit [15 : 0] FPD_AXI_NOC1_arid,
  output bit [63 : 0] FPD_AXI_NOC1_araddr,
  output bit [7 : 0] FPD_AXI_NOC1_arlen,
  output bit [2 : 0] FPD_AXI_NOC1_arsize,
  output bit [1 : 0] FPD_AXI_NOC1_arburst,
  output bit_as_bool FPD_AXI_NOC1_arlock,
  output bit [3 : 0] FPD_AXI_NOC1_arcache,
  output bit [2 : 0] FPD_AXI_NOC1_arprot,
  output bit_as_bool FPD_AXI_NOC1_arvalid,
  output bit [15 : 0] FPD_AXI_NOC1_aruser,
  input bit_as_bool FPD_AXI_NOC1_arready,
  input bit [15 : 0] FPD_AXI_NOC1_rid,
  input bit [127 : 0] FPD_AXI_NOC1_rdata,
  input bit [1 : 0] FPD_AXI_NOC1_rresp,
  input bit_as_bool FPD_AXI_NOC1_rlast,
  input bit_as_bool FPD_AXI_NOC1_rvalid,
  output bit_as_bool FPD_AXI_NOC1_rready,
  output bit [3 : 0] FPD_AXI_NOC1_awqos,
  output bit [3 : 0] FPD_AXI_NOC1_arqos,
  output bit [15 : 0] FPD_AXI_NOC2_awid,
  output bit [63 : 0] FPD_AXI_NOC2_awaddr,
  output bit [7 : 0] FPD_AXI_NOC2_awlen,
  output bit [2 : 0] FPD_AXI_NOC2_awsize,
  output bit [1 : 0] FPD_AXI_NOC2_awburst,
  output bit_as_bool FPD_AXI_NOC2_awlock,
  output bit [3 : 0] FPD_AXI_NOC2_awcache,
  output bit [2 : 0] FPD_AXI_NOC2_awprot,
  output bit_as_bool FPD_AXI_NOC2_awvalid,
  output bit [15 : 0] FPD_AXI_NOC2_awuser,
  input bit_as_bool FPD_AXI_NOC2_awready,
  output bit [127 : 0] FPD_AXI_NOC2_wdata,
  output bit [15 : 0] FPD_AXI_NOC2_wstrb,
  output bit [15 : 0] FPD_AXI_NOC2_wuser,
  output bit_as_bool FPD_AXI_NOC2_wlast,
  output bit_as_bool FPD_AXI_NOC2_wvalid,
  input bit_as_bool FPD_AXI_NOC2_wready,
  input bit [15 : 0] FPD_AXI_NOC2_bid,
  input bit [1 : 0] FPD_AXI_NOC2_bresp,
  input bit_as_bool FPD_AXI_NOC2_bvalid,
  output bit_as_bool FPD_AXI_NOC2_bready,
  output bit [15 : 0] FPD_AXI_NOC2_arid,
  output bit [63 : 0] FPD_AXI_NOC2_araddr,
  output bit [7 : 0] FPD_AXI_NOC2_arlen,
  output bit [2 : 0] FPD_AXI_NOC2_arsize,
  output bit [1 : 0] FPD_AXI_NOC2_arburst,
  output bit_as_bool FPD_AXI_NOC2_arlock,
  output bit [3 : 0] FPD_AXI_NOC2_arcache,
  output bit [2 : 0] FPD_AXI_NOC2_arprot,
  output bit_as_bool FPD_AXI_NOC2_arvalid,
  output bit [15 : 0] FPD_AXI_NOC2_aruser,
  input bit_as_bool FPD_AXI_NOC2_arready,
  input bit [15 : 0] FPD_AXI_NOC2_rid,
  input bit [127 : 0] FPD_AXI_NOC2_rdata,
  input bit [1 : 0] FPD_AXI_NOC2_rresp,
  input bit_as_bool FPD_AXI_NOC2_rlast,
  input bit_as_bool FPD_AXI_NOC2_rvalid,
  output bit_as_bool FPD_AXI_NOC2_rready,
  output bit [3 : 0] FPD_AXI_NOC2_awqos,
  output bit [3 : 0] FPD_AXI_NOC2_arqos,
  output bit [15 : 0] FPD_AXI_NOC3_awid,
  output bit [63 : 0] FPD_AXI_NOC3_awaddr,
  output bit [7 : 0] FPD_AXI_NOC3_awlen,
  output bit [2 : 0] FPD_AXI_NOC3_awsize,
  output bit [1 : 0] FPD_AXI_NOC3_awburst,
  output bit_as_bool FPD_AXI_NOC3_awlock,
  output bit [3 : 0] FPD_AXI_NOC3_awcache,
  output bit [2 : 0] FPD_AXI_NOC3_awprot,
  output bit_as_bool FPD_AXI_NOC3_awvalid,
  output bit [15 : 0] FPD_AXI_NOC3_awuser,
  input bit_as_bool FPD_AXI_NOC3_awready,
  output bit [127 : 0] FPD_AXI_NOC3_wdata,
  output bit [15 : 0] FPD_AXI_NOC3_wstrb,
  output bit [15 : 0] FPD_AXI_NOC3_wuser,
  output bit_as_bool FPD_AXI_NOC3_wlast,
  output bit_as_bool FPD_AXI_NOC3_wvalid,
  input bit_as_bool FPD_AXI_NOC3_wready,
  input bit [15 : 0] FPD_AXI_NOC3_bid,
  input bit [1 : 0] FPD_AXI_NOC3_bresp,
  input bit_as_bool FPD_AXI_NOC3_bvalid,
  output bit_as_bool FPD_AXI_NOC3_bready,
  output bit [15 : 0] FPD_AXI_NOC3_arid,
  output bit [63 : 0] FPD_AXI_NOC3_araddr,
  output bit [7 : 0] FPD_AXI_NOC3_arlen,
  output bit [2 : 0] FPD_AXI_NOC3_arsize,
  output bit [1 : 0] FPD_AXI_NOC3_arburst,
  output bit_as_bool FPD_AXI_NOC3_arlock,
  output bit [3 : 0] FPD_AXI_NOC3_arcache,
  output bit [2 : 0] FPD_AXI_NOC3_arprot,
  output bit_as_bool FPD_AXI_NOC3_arvalid,
  output bit [15 : 0] FPD_AXI_NOC3_aruser,
  input bit_as_bool FPD_AXI_NOC3_arready,
  input bit [15 : 0] FPD_AXI_NOC3_rid,
  input bit [127 : 0] FPD_AXI_NOC3_rdata,
  input bit [1 : 0] FPD_AXI_NOC3_rresp,
  input bit_as_bool FPD_AXI_NOC3_rlast,
  input bit_as_bool FPD_AXI_NOC3_rvalid,
  output bit_as_bool FPD_AXI_NOC3_rready,
  output bit [3 : 0] FPD_AXI_NOC3_awqos,
  output bit [3 : 0] FPD_AXI_NOC3_arqos,
  output bit [15 : 0] FPD_AXI_NOC4_awid,
  output bit [63 : 0] FPD_AXI_NOC4_awaddr,
  output bit [7 : 0] FPD_AXI_NOC4_awlen,
  output bit [2 : 0] FPD_AXI_NOC4_awsize,
  output bit [1 : 0] FPD_AXI_NOC4_awburst,
  output bit_as_bool FPD_AXI_NOC4_awlock,
  output bit [3 : 0] FPD_AXI_NOC4_awcache,
  output bit [2 : 0] FPD_AXI_NOC4_awprot,
  output bit_as_bool FPD_AXI_NOC4_awvalid,
  output bit [15 : 0] FPD_AXI_NOC4_awuser,
  input bit_as_bool FPD_AXI_NOC4_awready,
  output bit [127 : 0] FPD_AXI_NOC4_wdata,
  output bit [15 : 0] FPD_AXI_NOC4_wstrb,
  output bit [15 : 0] FPD_AXI_NOC4_wuser,
  output bit_as_bool FPD_AXI_NOC4_wlast,
  output bit_as_bool FPD_AXI_NOC4_wvalid,
  input bit_as_bool FPD_AXI_NOC4_wready,
  input bit [15 : 0] FPD_AXI_NOC4_bid,
  input bit [1 : 0] FPD_AXI_NOC4_bresp,
  input bit_as_bool FPD_AXI_NOC4_bvalid,
  output bit_as_bool FPD_AXI_NOC4_bready,
  output bit [15 : 0] FPD_AXI_NOC4_arid,
  output bit [63 : 0] FPD_AXI_NOC4_araddr,
  output bit [7 : 0] FPD_AXI_NOC4_arlen,
  output bit [2 : 0] FPD_AXI_NOC4_arsize,
  output bit [1 : 0] FPD_AXI_NOC4_arburst,
  output bit_as_bool FPD_AXI_NOC4_arlock,
  output bit [3 : 0] FPD_AXI_NOC4_arcache,
  output bit [2 : 0] FPD_AXI_NOC4_arprot,
  output bit_as_bool FPD_AXI_NOC4_arvalid,
  output bit [15 : 0] FPD_AXI_NOC4_aruser,
  input bit_as_bool FPD_AXI_NOC4_arready,
  input bit [15 : 0] FPD_AXI_NOC4_rid,
  input bit [127 : 0] FPD_AXI_NOC4_rdata,
  input bit [1 : 0] FPD_AXI_NOC4_rresp,
  input bit_as_bool FPD_AXI_NOC4_rlast,
  input bit_as_bool FPD_AXI_NOC4_rvalid,
  output bit_as_bool FPD_AXI_NOC4_rready,
  output bit [3 : 0] FPD_AXI_NOC4_awqos,
  output bit [3 : 0] FPD_AXI_NOC4_arqos,
  output bit [15 : 0] FPD_AXI_NOC5_awid,
  output bit [63 : 0] FPD_AXI_NOC5_awaddr,
  output bit [7 : 0] FPD_AXI_NOC5_awlen,
  output bit [2 : 0] FPD_AXI_NOC5_awsize,
  output bit [1 : 0] FPD_AXI_NOC5_awburst,
  output bit_as_bool FPD_AXI_NOC5_awlock,
  output bit [3 : 0] FPD_AXI_NOC5_awcache,
  output bit [2 : 0] FPD_AXI_NOC5_awprot,
  output bit_as_bool FPD_AXI_NOC5_awvalid,
  output bit [15 : 0] FPD_AXI_NOC5_awuser,
  input bit_as_bool FPD_AXI_NOC5_awready,
  output bit [127 : 0] FPD_AXI_NOC5_wdata,
  output bit [15 : 0] FPD_AXI_NOC5_wstrb,
  output bit [15 : 0] FPD_AXI_NOC5_wuser,
  output bit_as_bool FPD_AXI_NOC5_wlast,
  output bit_as_bool FPD_AXI_NOC5_wvalid,
  input bit_as_bool FPD_AXI_NOC5_wready,
  input bit [15 : 0] FPD_AXI_NOC5_bid,
  input bit [1 : 0] FPD_AXI_NOC5_bresp,
  input bit_as_bool FPD_AXI_NOC5_bvalid,
  output bit_as_bool FPD_AXI_NOC5_bready,
  output bit [15 : 0] FPD_AXI_NOC5_arid,
  output bit [63 : 0] FPD_AXI_NOC5_araddr,
  output bit [7 : 0] FPD_AXI_NOC5_arlen,
  output bit [2 : 0] FPD_AXI_NOC5_arsize,
  output bit [1 : 0] FPD_AXI_NOC5_arburst,
  output bit_as_bool FPD_AXI_NOC5_arlock,
  output bit [3 : 0] FPD_AXI_NOC5_arcache,
  output bit [2 : 0] FPD_AXI_NOC5_arprot,
  output bit_as_bool FPD_AXI_NOC5_arvalid,
  output bit [15 : 0] FPD_AXI_NOC5_aruser,
  input bit_as_bool FPD_AXI_NOC5_arready,
  input bit [15 : 0] FPD_AXI_NOC5_rid,
  input bit [127 : 0] FPD_AXI_NOC5_rdata,
  input bit [1 : 0] FPD_AXI_NOC5_rresp,
  input bit_as_bool FPD_AXI_NOC5_rlast,
  input bit_as_bool FPD_AXI_NOC5_rvalid,
  output bit_as_bool FPD_AXI_NOC5_rready,
  output bit [3 : 0] FPD_AXI_NOC5_awqos,
  output bit [3 : 0] FPD_AXI_NOC5_arqos,
  output bit [15 : 0] FPD_AXI_NOC6_awid,
  output bit [63 : 0] FPD_AXI_NOC6_awaddr,
  output bit [7 : 0] FPD_AXI_NOC6_awlen,
  output bit [2 : 0] FPD_AXI_NOC6_awsize,
  output bit [1 : 0] FPD_AXI_NOC6_awburst,
  output bit_as_bool FPD_AXI_NOC6_awlock,
  output bit [3 : 0] FPD_AXI_NOC6_awcache,
  output bit [2 : 0] FPD_AXI_NOC6_awprot,
  output bit_as_bool FPD_AXI_NOC6_awvalid,
  output bit [15 : 0] FPD_AXI_NOC6_awuser,
  input bit_as_bool FPD_AXI_NOC6_awready,
  output bit [127 : 0] FPD_AXI_NOC6_wdata,
  output bit [15 : 0] FPD_AXI_NOC6_wstrb,
  output bit [15 : 0] FPD_AXI_NOC6_wuser,
  output bit_as_bool FPD_AXI_NOC6_wlast,
  output bit_as_bool FPD_AXI_NOC6_wvalid,
  input bit_as_bool FPD_AXI_NOC6_wready,
  input bit [15 : 0] FPD_AXI_NOC6_bid,
  input bit [1 : 0] FPD_AXI_NOC6_bresp,
  input bit_as_bool FPD_AXI_NOC6_bvalid,
  output bit_as_bool FPD_AXI_NOC6_bready,
  output bit [15 : 0] FPD_AXI_NOC6_arid,
  output bit [63 : 0] FPD_AXI_NOC6_araddr,
  output bit [7 : 0] FPD_AXI_NOC6_arlen,
  output bit [2 : 0] FPD_AXI_NOC6_arsize,
  output bit [1 : 0] FPD_AXI_NOC6_arburst,
  output bit_as_bool FPD_AXI_NOC6_arlock,
  output bit [3 : 0] FPD_AXI_NOC6_arcache,
  output bit [2 : 0] FPD_AXI_NOC6_arprot,
  output bit_as_bool FPD_AXI_NOC6_arvalid,
  output bit [15 : 0] FPD_AXI_NOC6_aruser,
  input bit_as_bool FPD_AXI_NOC6_arready,
  input bit [15 : 0] FPD_AXI_NOC6_rid,
  input bit [127 : 0] FPD_AXI_NOC6_rdata,
  input bit [1 : 0] FPD_AXI_NOC6_rresp,
  input bit_as_bool FPD_AXI_NOC6_rlast,
  input bit_as_bool FPD_AXI_NOC6_rvalid,
  output bit_as_bool FPD_AXI_NOC6_rready,
  output bit [3 : 0] FPD_AXI_NOC6_awqos,
  output bit [3 : 0] FPD_AXI_NOC6_arqos,
  output bit [15 : 0] FPD_AXI_NOC7_awid,
  output bit [63 : 0] FPD_AXI_NOC7_awaddr,
  output bit [7 : 0] FPD_AXI_NOC7_awlen,
  output bit [2 : 0] FPD_AXI_NOC7_awsize,
  output bit [1 : 0] FPD_AXI_NOC7_awburst,
  output bit_as_bool FPD_AXI_NOC7_awlock,
  output bit [3 : 0] FPD_AXI_NOC7_awcache,
  output bit [2 : 0] FPD_AXI_NOC7_awprot,
  output bit_as_bool FPD_AXI_NOC7_awvalid,
  output bit [15 : 0] FPD_AXI_NOC7_awuser,
  input bit_as_bool FPD_AXI_NOC7_awready,
  output bit [127 : 0] FPD_AXI_NOC7_wdata,
  output bit [15 : 0] FPD_AXI_NOC7_wstrb,
  output bit [15 : 0] FPD_AXI_NOC7_wuser,
  output bit_as_bool FPD_AXI_NOC7_wlast,
  output bit_as_bool FPD_AXI_NOC7_wvalid,
  input bit_as_bool FPD_AXI_NOC7_wready,
  input bit [15 : 0] FPD_AXI_NOC7_bid,
  input bit [1 : 0] FPD_AXI_NOC7_bresp,
  input bit_as_bool FPD_AXI_NOC7_bvalid,
  output bit_as_bool FPD_AXI_NOC7_bready,
  output bit [15 : 0] FPD_AXI_NOC7_arid,
  output bit [63 : 0] FPD_AXI_NOC7_araddr,
  output bit [7 : 0] FPD_AXI_NOC7_arlen,
  output bit [2 : 0] FPD_AXI_NOC7_arsize,
  output bit [1 : 0] FPD_AXI_NOC7_arburst,
  output bit_as_bool FPD_AXI_NOC7_arlock,
  output bit [3 : 0] FPD_AXI_NOC7_arcache,
  output bit [2 : 0] FPD_AXI_NOC7_arprot,
  output bit_as_bool FPD_AXI_NOC7_arvalid,
  output bit [15 : 0] FPD_AXI_NOC7_aruser,
  input bit_as_bool FPD_AXI_NOC7_arready,
  input bit [15 : 0] FPD_AXI_NOC7_rid,
  input bit [127 : 0] FPD_AXI_NOC7_rdata,
  input bit [1 : 0] FPD_AXI_NOC7_rresp,
  input bit_as_bool FPD_AXI_NOC7_rlast,
  input bit_as_bool FPD_AXI_NOC7_rvalid,
  output bit_as_bool FPD_AXI_NOC7_rready,
  output bit [3 : 0] FPD_AXI_NOC7_awqos,
  output bit [3 : 0] FPD_AXI_NOC7_arqos,
  output bit [15 : 0] LPD_AXI_NOC0_awid,
  output bit [63 : 0] LPD_AXI_NOC0_awaddr,
  output bit [7 : 0] LPD_AXI_NOC0_awlen,
  output bit [2 : 0] LPD_AXI_NOC0_awsize,
  output bit [1 : 0] LPD_AXI_NOC0_awburst,
  output bit_as_bool LPD_AXI_NOC0_awlock,
  output bit [3 : 0] LPD_AXI_NOC0_awcache,
  output bit [2 : 0] LPD_AXI_NOC0_awprot,
  output bit_as_bool LPD_AXI_NOC0_awvalid,
  output bit [15 : 0] LPD_AXI_NOC0_awuser,
  input bit_as_bool LPD_AXI_NOC0_awready,
  output bit [127 : 0] LPD_AXI_NOC0_wdata,
  output bit [15 : 0] LPD_AXI_NOC0_wstrb,
  output bit_as_bool LPD_AXI_NOC0_wlast,
  output bit_as_bool LPD_AXI_NOC0_wvalid,
  input bit_as_bool LPD_AXI_NOC0_wready,
  input bit [15 : 0] LPD_AXI_NOC0_bid,
  input bit [1 : 0] LPD_AXI_NOC0_bresp,
  input bit_as_bool LPD_AXI_NOC0_bvalid,
  output bit_as_bool LPD_AXI_NOC0_bready,
  output bit [15 : 0] LPD_AXI_NOC0_arid,
  output bit [63 : 0] LPD_AXI_NOC0_araddr,
  output bit [7 : 0] LPD_AXI_NOC0_arlen,
  output bit [2 : 0] LPD_AXI_NOC0_arsize,
  output bit [1 : 0] LPD_AXI_NOC0_arburst,
  output bit_as_bool LPD_AXI_NOC0_arlock,
  output bit [3 : 0] LPD_AXI_NOC0_arcache,
  output bit [2 : 0] LPD_AXI_NOC0_arprot,
  output bit_as_bool LPD_AXI_NOC0_arvalid,
  output bit [15 : 0] LPD_AXI_NOC0_aruser,
  input bit_as_bool LPD_AXI_NOC0_arready,
  input bit [15 : 0] LPD_AXI_NOC0_rid,
  input bit [127 : 0] LPD_AXI_NOC0_rdata,
  input bit [1 : 0] LPD_AXI_NOC0_rresp,
  input bit_as_bool LPD_AXI_NOC0_rlast,
  input bit_as_bool LPD_AXI_NOC0_rvalid,
  output bit_as_bool LPD_AXI_NOC0_rready,
  output bit [3 : 0] LPD_AXI_NOC0_awqos,
  output bit [3 : 0] LPD_AXI_NOC0_arqos,
  output bit [63 : 0] PMC_AXI_NOC0_araddr,
  output bit [1 : 0] PMC_AXI_NOC0_arburst,
  output bit [3 : 0] PMC_AXI_NOC0_arcache,
  output bit [15 : 0] PMC_AXI_NOC0_arid,
  output bit [7 : 0] PMC_AXI_NOC0_arlen,
  output bit_as_bool PMC_AXI_NOC0_arlock,
  output bit [2 : 0] PMC_AXI_NOC0_arprot,
  output bit [3 : 0] PMC_AXI_NOC0_arqos,
  output bit [3 : 0] PMC_AXI_NOC0_arregion,
  output bit [2 : 0] PMC_AXI_NOC0_arsize,
  output bit [15 : 0] PMC_AXI_NOC0_aruser,
  output bit_as_bool PMC_AXI_NOC0_arvalid,
  output bit [63 : 0] PMC_AXI_NOC0_awaddr,
  output bit [1 : 0] PMC_AXI_NOC0_awburst,
  output bit [3 : 0] PMC_AXI_NOC0_awcache,
  output bit [15 : 0] PMC_AXI_NOC0_awid,
  output bit [7 : 0] PMC_AXI_NOC0_awlen,
  output bit_as_bool PMC_AXI_NOC0_awlock,
  output bit [2 : 0] PMC_AXI_NOC0_awprot,
  output bit [3 : 0] PMC_AXI_NOC0_awqos,
  output bit [3 : 0] PMC_AXI_NOC0_awregion,
  output bit [2 : 0] PMC_AXI_NOC0_awsize,
  output bit [15 : 0] PMC_AXI_NOC0_awuser,
  output bit_as_bool PMC_AXI_NOC0_awvalid,
  output bit_as_bool PMC_AXI_NOC0_bready,
  output bit_as_bool PMC_AXI_NOC0_rready,
  output bit [127 : 0] PMC_AXI_NOC0_wdata,
  output bit [15 : 0] PMC_AXI_NOC0_wid,
  output bit_as_bool PMC_AXI_NOC0_wlast,
  output bit [15 : 0] PMC_AXI_NOC0_wstrb,
  output bit [15 : 0] PMC_AXI_NOC0_wuser,
  output bit_as_bool PMC_AXI_NOC0_wvalid,
  input bit_as_bool PMC_AXI_NOC0_arready,
  input bit_as_bool PMC_AXI_NOC0_awready,
  input bit [15 : 0] PMC_AXI_NOC0_bid,
  input bit [1 : 0] PMC_AXI_NOC0_bresp,
  input bit [15 : 0] PMC_AXI_NOC0_buser,
  input bit_as_bool PMC_AXI_NOC0_bvalid,
  input bit [127 : 0] PMC_AXI_NOC0_rdata,
  input bit [15 : 0] PMC_AXI_NOC0_rid,
  input bit_as_bool PMC_AXI_NOC0_rlast,
  input bit [1 : 0] PMC_AXI_NOC0_rresp,
  input bit [15 : 0] PMC_AXI_NOC0_ruser,
  input bit_as_bool PMC_AXI_NOC0_rvalid,
  input bit_as_bool PMC_AXI_NOC0_wready
);
endmodule
`endif

`ifdef XCELIUM
(* XMSC_MODULE_EXPORT *)
module top_led_ps_wizard_0_1 (pl0_ref_clk,pl0_resetn,fpd_axi_noc0_clk,fpd_axi_noc1_clk,fpd_axi_noc2_clk,fpd_axi_noc3_clk,fpd_axi_noc4_clk,fpd_axi_noc5_clk,fpd_axi_noc6_clk,fpd_axi_noc7_clk,lpd_axi_noc0_clk,pmc_axi_noc0_clk,FPD_AXI_NOC0_awid,FPD_AXI_NOC0_awaddr,FPD_AXI_NOC0_awlen,FPD_AXI_NOC0_awsize,FPD_AXI_NOC0_awburst,FPD_AXI_NOC0_awlock,FPD_AXI_NOC0_awcache,FPD_AXI_NOC0_awprot,FPD_AXI_NOC0_awvalid,FPD_AXI_NOC0_awuser,FPD_AXI_NOC0_awready,FPD_AXI_NOC0_wdata,FPD_AXI_NOC0_wstrb,FPD_AXI_NOC0_wuser,FPD_AXI_NOC0_wlast,FPD_AXI_NOC0_wvalid,FPD_AXI_NOC0_wready,FPD_AXI_NOC0_bid,FPD_AXI_NOC0_bresp,FPD_AXI_NOC0_bvalid,FPD_AXI_NOC0_bready,FPD_AXI_NOC0_arid,FPD_AXI_NOC0_araddr,FPD_AXI_NOC0_arlen,FPD_AXI_NOC0_arsize,FPD_AXI_NOC0_arburst,FPD_AXI_NOC0_arlock,FPD_AXI_NOC0_arcache,FPD_AXI_NOC0_arprot,FPD_AXI_NOC0_arvalid,FPD_AXI_NOC0_aruser,FPD_AXI_NOC0_arready,FPD_AXI_NOC0_rid,FPD_AXI_NOC0_rdata,FPD_AXI_NOC0_rresp,FPD_AXI_NOC0_rlast,FPD_AXI_NOC0_rvalid,FPD_AXI_NOC0_rready,FPD_AXI_NOC0_awqos,FPD_AXI_NOC0_arqos,FPD_AXI_NOC1_awid,FPD_AXI_NOC1_awaddr,FPD_AXI_NOC1_awlen,FPD_AXI_NOC1_awsize,FPD_AXI_NOC1_awburst,FPD_AXI_NOC1_awlock,FPD_AXI_NOC1_awcache,FPD_AXI_NOC1_awprot,FPD_AXI_NOC1_awvalid,FPD_AXI_NOC1_awuser,FPD_AXI_NOC1_awready,FPD_AXI_NOC1_wdata,FPD_AXI_NOC1_wstrb,FPD_AXI_NOC1_wuser,FPD_AXI_NOC1_wlast,FPD_AXI_NOC1_wvalid,FPD_AXI_NOC1_wready,FPD_AXI_NOC1_bid,FPD_AXI_NOC1_bresp,FPD_AXI_NOC1_bvalid,FPD_AXI_NOC1_bready,FPD_AXI_NOC1_arid,FPD_AXI_NOC1_araddr,FPD_AXI_NOC1_arlen,FPD_AXI_NOC1_arsize,FPD_AXI_NOC1_arburst,FPD_AXI_NOC1_arlock,FPD_AXI_NOC1_arcache,FPD_AXI_NOC1_arprot,FPD_AXI_NOC1_arvalid,FPD_AXI_NOC1_aruser,FPD_AXI_NOC1_arready,FPD_AXI_NOC1_rid,FPD_AXI_NOC1_rdata,FPD_AXI_NOC1_rresp,FPD_AXI_NOC1_rlast,FPD_AXI_NOC1_rvalid,FPD_AXI_NOC1_rready,FPD_AXI_NOC1_awqos,FPD_AXI_NOC1_arqos,FPD_AXI_NOC2_awid,FPD_AXI_NOC2_awaddr,FPD_AXI_NOC2_awlen,FPD_AXI_NOC2_awsize,FPD_AXI_NOC2_awburst,FPD_AXI_NOC2_awlock,FPD_AXI_NOC2_awcache,FPD_AXI_NOC2_awprot,FPD_AXI_NOC2_awvalid,FPD_AXI_NOC2_awuser,FPD_AXI_NOC2_awready,FPD_AXI_NOC2_wdata,FPD_AXI_NOC2_wstrb,FPD_AXI_NOC2_wuser,FPD_AXI_NOC2_wlast,FPD_AXI_NOC2_wvalid,FPD_AXI_NOC2_wready,FPD_AXI_NOC2_bid,FPD_AXI_NOC2_bresp,FPD_AXI_NOC2_bvalid,FPD_AXI_NOC2_bready,FPD_AXI_NOC2_arid,FPD_AXI_NOC2_araddr,FPD_AXI_NOC2_arlen,FPD_AXI_NOC2_arsize,FPD_AXI_NOC2_arburst,FPD_AXI_NOC2_arlock,FPD_AXI_NOC2_arcache,FPD_AXI_NOC2_arprot,FPD_AXI_NOC2_arvalid,FPD_AXI_NOC2_aruser,FPD_AXI_NOC2_arready,FPD_AXI_NOC2_rid,FPD_AXI_NOC2_rdata,FPD_AXI_NOC2_rresp,FPD_AXI_NOC2_rlast,FPD_AXI_NOC2_rvalid,FPD_AXI_NOC2_rready,FPD_AXI_NOC2_awqos,FPD_AXI_NOC2_arqos,FPD_AXI_NOC3_awid,FPD_AXI_NOC3_awaddr,FPD_AXI_NOC3_awlen,FPD_AXI_NOC3_awsize,FPD_AXI_NOC3_awburst,FPD_AXI_NOC3_awlock,FPD_AXI_NOC3_awcache,FPD_AXI_NOC3_awprot,FPD_AXI_NOC3_awvalid,FPD_AXI_NOC3_awuser,FPD_AXI_NOC3_awready,FPD_AXI_NOC3_wdata,FPD_AXI_NOC3_wstrb,FPD_AXI_NOC3_wuser,FPD_AXI_NOC3_wlast,FPD_AXI_NOC3_wvalid,FPD_AXI_NOC3_wready,FPD_AXI_NOC3_bid,FPD_AXI_NOC3_bresp,FPD_AXI_NOC3_bvalid,FPD_AXI_NOC3_bready,FPD_AXI_NOC3_arid,FPD_AXI_NOC3_araddr,FPD_AXI_NOC3_arlen,FPD_AXI_NOC3_arsize,FPD_AXI_NOC3_arburst,FPD_AXI_NOC3_arlock,FPD_AXI_NOC3_arcache,FPD_AXI_NOC3_arprot,FPD_AXI_NOC3_arvalid,FPD_AXI_NOC3_aruser,FPD_AXI_NOC3_arready,FPD_AXI_NOC3_rid,FPD_AXI_NOC3_rdata,FPD_AXI_NOC3_rresp,FPD_AXI_NOC3_rlast,FPD_AXI_NOC3_rvalid,FPD_AXI_NOC3_rready,FPD_AXI_NOC3_awqos,FPD_AXI_NOC3_arqos,FPD_AXI_NOC4_awid,FPD_AXI_NOC4_awaddr,FPD_AXI_NOC4_awlen,FPD_AXI_NOC4_awsize,FPD_AXI_NOC4_awburst,FPD_AXI_NOC4_awlock,FPD_AXI_NOC4_awcache,FPD_AXI_NOC4_awprot,FPD_AXI_NOC4_awvalid,FPD_AXI_NOC4_awuser,FPD_AXI_NOC4_awready,FPD_AXI_NOC4_wdata,FPD_AXI_NOC4_wstrb,FPD_AXI_NOC4_wuser,FPD_AXI_NOC4_wlast,FPD_AXI_NOC4_wvalid,FPD_AXI_NOC4_wready,FPD_AXI_NOC4_bid,FPD_AXI_NOC4_bresp,FPD_AXI_NOC4_bvalid,FPD_AXI_NOC4_bready,FPD_AXI_NOC4_arid,FPD_AXI_NOC4_araddr,FPD_AXI_NOC4_arlen,FPD_AXI_NOC4_arsize,FPD_AXI_NOC4_arburst,FPD_AXI_NOC4_arlock,FPD_AXI_NOC4_arcache,FPD_AXI_NOC4_arprot,FPD_AXI_NOC4_arvalid,FPD_AXI_NOC4_aruser,FPD_AXI_NOC4_arready,FPD_AXI_NOC4_rid,FPD_AXI_NOC4_rdata,FPD_AXI_NOC4_rresp,FPD_AXI_NOC4_rlast,FPD_AXI_NOC4_rvalid,FPD_AXI_NOC4_rready,FPD_AXI_NOC4_awqos,FPD_AXI_NOC4_arqos,FPD_AXI_NOC5_awid,FPD_AXI_NOC5_awaddr,FPD_AXI_NOC5_awlen,FPD_AXI_NOC5_awsize,FPD_AXI_NOC5_awburst,FPD_AXI_NOC5_awlock,FPD_AXI_NOC5_awcache,FPD_AXI_NOC5_awprot,FPD_AXI_NOC5_awvalid,FPD_AXI_NOC5_awuser,FPD_AXI_NOC5_awready,FPD_AXI_NOC5_wdata,FPD_AXI_NOC5_wstrb,FPD_AXI_NOC5_wuser,FPD_AXI_NOC5_wlast,FPD_AXI_NOC5_wvalid,FPD_AXI_NOC5_wready,FPD_AXI_NOC5_bid,FPD_AXI_NOC5_bresp,FPD_AXI_NOC5_bvalid,FPD_AXI_NOC5_bready,FPD_AXI_NOC5_arid,FPD_AXI_NOC5_araddr,FPD_AXI_NOC5_arlen,FPD_AXI_NOC5_arsize,FPD_AXI_NOC5_arburst,FPD_AXI_NOC5_arlock,FPD_AXI_NOC5_arcache,FPD_AXI_NOC5_arprot,FPD_AXI_NOC5_arvalid,FPD_AXI_NOC5_aruser,FPD_AXI_NOC5_arready,FPD_AXI_NOC5_rid,FPD_AXI_NOC5_rdata,FPD_AXI_NOC5_rresp,FPD_AXI_NOC5_rlast,FPD_AXI_NOC5_rvalid,FPD_AXI_NOC5_rready,FPD_AXI_NOC5_awqos,FPD_AXI_NOC5_arqos,FPD_AXI_NOC6_awid,FPD_AXI_NOC6_awaddr,FPD_AXI_NOC6_awlen,FPD_AXI_NOC6_awsize,FPD_AXI_NOC6_awburst,FPD_AXI_NOC6_awlock,FPD_AXI_NOC6_awcache,FPD_AXI_NOC6_awprot,FPD_AXI_NOC6_awvalid,FPD_AXI_NOC6_awuser,FPD_AXI_NOC6_awready,FPD_AXI_NOC6_wdata,FPD_AXI_NOC6_wstrb,FPD_AXI_NOC6_wuser,FPD_AXI_NOC6_wlast,FPD_AXI_NOC6_wvalid,FPD_AXI_NOC6_wready,FPD_AXI_NOC6_bid,FPD_AXI_NOC6_bresp,FPD_AXI_NOC6_bvalid,FPD_AXI_NOC6_bready,FPD_AXI_NOC6_arid,FPD_AXI_NOC6_araddr,FPD_AXI_NOC6_arlen,FPD_AXI_NOC6_arsize,FPD_AXI_NOC6_arburst,FPD_AXI_NOC6_arlock,FPD_AXI_NOC6_arcache,FPD_AXI_NOC6_arprot,FPD_AXI_NOC6_arvalid,FPD_AXI_NOC6_aruser,FPD_AXI_NOC6_arready,FPD_AXI_NOC6_rid,FPD_AXI_NOC6_rdata,FPD_AXI_NOC6_rresp,FPD_AXI_NOC6_rlast,FPD_AXI_NOC6_rvalid,FPD_AXI_NOC6_rready,FPD_AXI_NOC6_awqos,FPD_AXI_NOC6_arqos,FPD_AXI_NOC7_awid,FPD_AXI_NOC7_awaddr,FPD_AXI_NOC7_awlen,FPD_AXI_NOC7_awsize,FPD_AXI_NOC7_awburst,FPD_AXI_NOC7_awlock,FPD_AXI_NOC7_awcache,FPD_AXI_NOC7_awprot,FPD_AXI_NOC7_awvalid,FPD_AXI_NOC7_awuser,FPD_AXI_NOC7_awready,FPD_AXI_NOC7_wdata,FPD_AXI_NOC7_wstrb,FPD_AXI_NOC7_wuser,FPD_AXI_NOC7_wlast,FPD_AXI_NOC7_wvalid,FPD_AXI_NOC7_wready,FPD_AXI_NOC7_bid,FPD_AXI_NOC7_bresp,FPD_AXI_NOC7_bvalid,FPD_AXI_NOC7_bready,FPD_AXI_NOC7_arid,FPD_AXI_NOC7_araddr,FPD_AXI_NOC7_arlen,FPD_AXI_NOC7_arsize,FPD_AXI_NOC7_arburst,FPD_AXI_NOC7_arlock,FPD_AXI_NOC7_arcache,FPD_AXI_NOC7_arprot,FPD_AXI_NOC7_arvalid,FPD_AXI_NOC7_aruser,FPD_AXI_NOC7_arready,FPD_AXI_NOC7_rid,FPD_AXI_NOC7_rdata,FPD_AXI_NOC7_rresp,FPD_AXI_NOC7_rlast,FPD_AXI_NOC7_rvalid,FPD_AXI_NOC7_rready,FPD_AXI_NOC7_awqos,FPD_AXI_NOC7_arqos,LPD_AXI_NOC0_awid,LPD_AXI_NOC0_awaddr,LPD_AXI_NOC0_awlen,LPD_AXI_NOC0_awsize,LPD_AXI_NOC0_awburst,LPD_AXI_NOC0_awlock,LPD_AXI_NOC0_awcache,LPD_AXI_NOC0_awprot,LPD_AXI_NOC0_awvalid,LPD_AXI_NOC0_awuser,LPD_AXI_NOC0_awready,LPD_AXI_NOC0_wdata,LPD_AXI_NOC0_wstrb,LPD_AXI_NOC0_wlast,LPD_AXI_NOC0_wvalid,LPD_AXI_NOC0_wready,LPD_AXI_NOC0_bid,LPD_AXI_NOC0_bresp,LPD_AXI_NOC0_bvalid,LPD_AXI_NOC0_bready,LPD_AXI_NOC0_arid,LPD_AXI_NOC0_araddr,LPD_AXI_NOC0_arlen,LPD_AXI_NOC0_arsize,LPD_AXI_NOC0_arburst,LPD_AXI_NOC0_arlock,LPD_AXI_NOC0_arcache,LPD_AXI_NOC0_arprot,LPD_AXI_NOC0_arvalid,LPD_AXI_NOC0_aruser,LPD_AXI_NOC0_arready,LPD_AXI_NOC0_rid,LPD_AXI_NOC0_rdata,LPD_AXI_NOC0_rresp,LPD_AXI_NOC0_rlast,LPD_AXI_NOC0_rvalid,LPD_AXI_NOC0_rready,LPD_AXI_NOC0_awqos,LPD_AXI_NOC0_arqos,PMC_AXI_NOC0_araddr,PMC_AXI_NOC0_arburst,PMC_AXI_NOC0_arcache,PMC_AXI_NOC0_arid,PMC_AXI_NOC0_arlen,PMC_AXI_NOC0_arlock,PMC_AXI_NOC0_arprot,PMC_AXI_NOC0_arqos,PMC_AXI_NOC0_arregion,PMC_AXI_NOC0_arsize,PMC_AXI_NOC0_aruser,PMC_AXI_NOC0_arvalid,PMC_AXI_NOC0_awaddr,PMC_AXI_NOC0_awburst,PMC_AXI_NOC0_awcache,PMC_AXI_NOC0_awid,PMC_AXI_NOC0_awlen,PMC_AXI_NOC0_awlock,PMC_AXI_NOC0_awprot,PMC_AXI_NOC0_awqos,PMC_AXI_NOC0_awregion,PMC_AXI_NOC0_awsize,PMC_AXI_NOC0_awuser,PMC_AXI_NOC0_awvalid,PMC_AXI_NOC0_bready,PMC_AXI_NOC0_rready,PMC_AXI_NOC0_wdata,PMC_AXI_NOC0_wid,PMC_AXI_NOC0_wlast,PMC_AXI_NOC0_wstrb,PMC_AXI_NOC0_wuser,PMC_AXI_NOC0_wvalid,PMC_AXI_NOC0_arready,PMC_AXI_NOC0_awready,PMC_AXI_NOC0_bid,PMC_AXI_NOC0_bresp,PMC_AXI_NOC0_buser,PMC_AXI_NOC0_bvalid,PMC_AXI_NOC0_rdata,PMC_AXI_NOC0_rid,PMC_AXI_NOC0_rlast,PMC_AXI_NOC0_rresp,PMC_AXI_NOC0_ruser,PMC_AXI_NOC0_rvalid,PMC_AXI_NOC0_wready)
(* integer foreign = "SystemC";
*);
  output wire pl0_ref_clk;
  output wire pl0_resetn;
  output wire fpd_axi_noc0_clk;
  output wire fpd_axi_noc1_clk;
  output wire fpd_axi_noc2_clk;
  output wire fpd_axi_noc3_clk;
  output wire fpd_axi_noc4_clk;
  output wire fpd_axi_noc5_clk;
  output wire fpd_axi_noc6_clk;
  output wire fpd_axi_noc7_clk;
  output wire lpd_axi_noc0_clk;
  output wire pmc_axi_noc0_clk;
  output wire [15 : 0] FPD_AXI_NOC0_awid;
  output wire [63 : 0] FPD_AXI_NOC0_awaddr;
  output wire [7 : 0] FPD_AXI_NOC0_awlen;
  output wire [2 : 0] FPD_AXI_NOC0_awsize;
  output wire [1 : 0] FPD_AXI_NOC0_awburst;
  output wire FPD_AXI_NOC0_awlock;
  output wire [3 : 0] FPD_AXI_NOC0_awcache;
  output wire [2 : 0] FPD_AXI_NOC0_awprot;
  output wire FPD_AXI_NOC0_awvalid;
  output wire [15 : 0] FPD_AXI_NOC0_awuser;
  input bit FPD_AXI_NOC0_awready;
  output wire [127 : 0] FPD_AXI_NOC0_wdata;
  output wire [15 : 0] FPD_AXI_NOC0_wstrb;
  output wire [15 : 0] FPD_AXI_NOC0_wuser;
  output wire FPD_AXI_NOC0_wlast;
  output wire FPD_AXI_NOC0_wvalid;
  input bit FPD_AXI_NOC0_wready;
  input bit [15 : 0] FPD_AXI_NOC0_bid;
  input bit [1 : 0] FPD_AXI_NOC0_bresp;
  input bit FPD_AXI_NOC0_bvalid;
  output wire FPD_AXI_NOC0_bready;
  output wire [15 : 0] FPD_AXI_NOC0_arid;
  output wire [63 : 0] FPD_AXI_NOC0_araddr;
  output wire [7 : 0] FPD_AXI_NOC0_arlen;
  output wire [2 : 0] FPD_AXI_NOC0_arsize;
  output wire [1 : 0] FPD_AXI_NOC0_arburst;
  output wire FPD_AXI_NOC0_arlock;
  output wire [3 : 0] FPD_AXI_NOC0_arcache;
  output wire [2 : 0] FPD_AXI_NOC0_arprot;
  output wire FPD_AXI_NOC0_arvalid;
  output wire [15 : 0] FPD_AXI_NOC0_aruser;
  input bit FPD_AXI_NOC0_arready;
  input bit [15 : 0] FPD_AXI_NOC0_rid;
  input bit [127 : 0] FPD_AXI_NOC0_rdata;
  input bit [1 : 0] FPD_AXI_NOC0_rresp;
  input bit FPD_AXI_NOC0_rlast;
  input bit FPD_AXI_NOC0_rvalid;
  output wire FPD_AXI_NOC0_rready;
  output wire [3 : 0] FPD_AXI_NOC0_awqos;
  output wire [3 : 0] FPD_AXI_NOC0_arqos;
  output wire [15 : 0] FPD_AXI_NOC1_awid;
  output wire [63 : 0] FPD_AXI_NOC1_awaddr;
  output wire [7 : 0] FPD_AXI_NOC1_awlen;
  output wire [2 : 0] FPD_AXI_NOC1_awsize;
  output wire [1 : 0] FPD_AXI_NOC1_awburst;
  output wire FPD_AXI_NOC1_awlock;
  output wire [3 : 0] FPD_AXI_NOC1_awcache;
  output wire [2 : 0] FPD_AXI_NOC1_awprot;
  output wire FPD_AXI_NOC1_awvalid;
  output wire [15 : 0] FPD_AXI_NOC1_awuser;
  input bit FPD_AXI_NOC1_awready;
  output wire [127 : 0] FPD_AXI_NOC1_wdata;
  output wire [15 : 0] FPD_AXI_NOC1_wstrb;
  output wire [15 : 0] FPD_AXI_NOC1_wuser;
  output wire FPD_AXI_NOC1_wlast;
  output wire FPD_AXI_NOC1_wvalid;
  input bit FPD_AXI_NOC1_wready;
  input bit [15 : 0] FPD_AXI_NOC1_bid;
  input bit [1 : 0] FPD_AXI_NOC1_bresp;
  input bit FPD_AXI_NOC1_bvalid;
  output wire FPD_AXI_NOC1_bready;
  output wire [15 : 0] FPD_AXI_NOC1_arid;
  output wire [63 : 0] FPD_AXI_NOC1_araddr;
  output wire [7 : 0] FPD_AXI_NOC1_arlen;
  output wire [2 : 0] FPD_AXI_NOC1_arsize;
  output wire [1 : 0] FPD_AXI_NOC1_arburst;
  output wire FPD_AXI_NOC1_arlock;
  output wire [3 : 0] FPD_AXI_NOC1_arcache;
  output wire [2 : 0] FPD_AXI_NOC1_arprot;
  output wire FPD_AXI_NOC1_arvalid;
  output wire [15 : 0] FPD_AXI_NOC1_aruser;
  input bit FPD_AXI_NOC1_arready;
  input bit [15 : 0] FPD_AXI_NOC1_rid;
  input bit [127 : 0] FPD_AXI_NOC1_rdata;
  input bit [1 : 0] FPD_AXI_NOC1_rresp;
  input bit FPD_AXI_NOC1_rlast;
  input bit FPD_AXI_NOC1_rvalid;
  output wire FPD_AXI_NOC1_rready;
  output wire [3 : 0] FPD_AXI_NOC1_awqos;
  output wire [3 : 0] FPD_AXI_NOC1_arqos;
  output wire [15 : 0] FPD_AXI_NOC2_awid;
  output wire [63 : 0] FPD_AXI_NOC2_awaddr;
  output wire [7 : 0] FPD_AXI_NOC2_awlen;
  output wire [2 : 0] FPD_AXI_NOC2_awsize;
  output wire [1 : 0] FPD_AXI_NOC2_awburst;
  output wire FPD_AXI_NOC2_awlock;
  output wire [3 : 0] FPD_AXI_NOC2_awcache;
  output wire [2 : 0] FPD_AXI_NOC2_awprot;
  output wire FPD_AXI_NOC2_awvalid;
  output wire [15 : 0] FPD_AXI_NOC2_awuser;
  input bit FPD_AXI_NOC2_awready;
  output wire [127 : 0] FPD_AXI_NOC2_wdata;
  output wire [15 : 0] FPD_AXI_NOC2_wstrb;
  output wire [15 : 0] FPD_AXI_NOC2_wuser;
  output wire FPD_AXI_NOC2_wlast;
  output wire FPD_AXI_NOC2_wvalid;
  input bit FPD_AXI_NOC2_wready;
  input bit [15 : 0] FPD_AXI_NOC2_bid;
  input bit [1 : 0] FPD_AXI_NOC2_bresp;
  input bit FPD_AXI_NOC2_bvalid;
  output wire FPD_AXI_NOC2_bready;
  output wire [15 : 0] FPD_AXI_NOC2_arid;
  output wire [63 : 0] FPD_AXI_NOC2_araddr;
  output wire [7 : 0] FPD_AXI_NOC2_arlen;
  output wire [2 : 0] FPD_AXI_NOC2_arsize;
  output wire [1 : 0] FPD_AXI_NOC2_arburst;
  output wire FPD_AXI_NOC2_arlock;
  output wire [3 : 0] FPD_AXI_NOC2_arcache;
  output wire [2 : 0] FPD_AXI_NOC2_arprot;
  output wire FPD_AXI_NOC2_arvalid;
  output wire [15 : 0] FPD_AXI_NOC2_aruser;
  input bit FPD_AXI_NOC2_arready;
  input bit [15 : 0] FPD_AXI_NOC2_rid;
  input bit [127 : 0] FPD_AXI_NOC2_rdata;
  input bit [1 : 0] FPD_AXI_NOC2_rresp;
  input bit FPD_AXI_NOC2_rlast;
  input bit FPD_AXI_NOC2_rvalid;
  output wire FPD_AXI_NOC2_rready;
  output wire [3 : 0] FPD_AXI_NOC2_awqos;
  output wire [3 : 0] FPD_AXI_NOC2_arqos;
  output wire [15 : 0] FPD_AXI_NOC3_awid;
  output wire [63 : 0] FPD_AXI_NOC3_awaddr;
  output wire [7 : 0] FPD_AXI_NOC3_awlen;
  output wire [2 : 0] FPD_AXI_NOC3_awsize;
  output wire [1 : 0] FPD_AXI_NOC3_awburst;
  output wire FPD_AXI_NOC3_awlock;
  output wire [3 : 0] FPD_AXI_NOC3_awcache;
  output wire [2 : 0] FPD_AXI_NOC3_awprot;
  output wire FPD_AXI_NOC3_awvalid;
  output wire [15 : 0] FPD_AXI_NOC3_awuser;
  input bit FPD_AXI_NOC3_awready;
  output wire [127 : 0] FPD_AXI_NOC3_wdata;
  output wire [15 : 0] FPD_AXI_NOC3_wstrb;
  output wire [15 : 0] FPD_AXI_NOC3_wuser;
  output wire FPD_AXI_NOC3_wlast;
  output wire FPD_AXI_NOC3_wvalid;
  input bit FPD_AXI_NOC3_wready;
  input bit [15 : 0] FPD_AXI_NOC3_bid;
  input bit [1 : 0] FPD_AXI_NOC3_bresp;
  input bit FPD_AXI_NOC3_bvalid;
  output wire FPD_AXI_NOC3_bready;
  output wire [15 : 0] FPD_AXI_NOC3_arid;
  output wire [63 : 0] FPD_AXI_NOC3_araddr;
  output wire [7 : 0] FPD_AXI_NOC3_arlen;
  output wire [2 : 0] FPD_AXI_NOC3_arsize;
  output wire [1 : 0] FPD_AXI_NOC3_arburst;
  output wire FPD_AXI_NOC3_arlock;
  output wire [3 : 0] FPD_AXI_NOC3_arcache;
  output wire [2 : 0] FPD_AXI_NOC3_arprot;
  output wire FPD_AXI_NOC3_arvalid;
  output wire [15 : 0] FPD_AXI_NOC3_aruser;
  input bit FPD_AXI_NOC3_arready;
  input bit [15 : 0] FPD_AXI_NOC3_rid;
  input bit [127 : 0] FPD_AXI_NOC3_rdata;
  input bit [1 : 0] FPD_AXI_NOC3_rresp;
  input bit FPD_AXI_NOC3_rlast;
  input bit FPD_AXI_NOC3_rvalid;
  output wire FPD_AXI_NOC3_rready;
  output wire [3 : 0] FPD_AXI_NOC3_awqos;
  output wire [3 : 0] FPD_AXI_NOC3_arqos;
  output wire [15 : 0] FPD_AXI_NOC4_awid;
  output wire [63 : 0] FPD_AXI_NOC4_awaddr;
  output wire [7 : 0] FPD_AXI_NOC4_awlen;
  output wire [2 : 0] FPD_AXI_NOC4_awsize;
  output wire [1 : 0] FPD_AXI_NOC4_awburst;
  output wire FPD_AXI_NOC4_awlock;
  output wire [3 : 0] FPD_AXI_NOC4_awcache;
  output wire [2 : 0] FPD_AXI_NOC4_awprot;
  output wire FPD_AXI_NOC4_awvalid;
  output wire [15 : 0] FPD_AXI_NOC4_awuser;
  input bit FPD_AXI_NOC4_awready;
  output wire [127 : 0] FPD_AXI_NOC4_wdata;
  output wire [15 : 0] FPD_AXI_NOC4_wstrb;
  output wire [15 : 0] FPD_AXI_NOC4_wuser;
  output wire FPD_AXI_NOC4_wlast;
  output wire FPD_AXI_NOC4_wvalid;
  input bit FPD_AXI_NOC4_wready;
  input bit [15 : 0] FPD_AXI_NOC4_bid;
  input bit [1 : 0] FPD_AXI_NOC4_bresp;
  input bit FPD_AXI_NOC4_bvalid;
  output wire FPD_AXI_NOC4_bready;
  output wire [15 : 0] FPD_AXI_NOC4_arid;
  output wire [63 : 0] FPD_AXI_NOC4_araddr;
  output wire [7 : 0] FPD_AXI_NOC4_arlen;
  output wire [2 : 0] FPD_AXI_NOC4_arsize;
  output wire [1 : 0] FPD_AXI_NOC4_arburst;
  output wire FPD_AXI_NOC4_arlock;
  output wire [3 : 0] FPD_AXI_NOC4_arcache;
  output wire [2 : 0] FPD_AXI_NOC4_arprot;
  output wire FPD_AXI_NOC4_arvalid;
  output wire [15 : 0] FPD_AXI_NOC4_aruser;
  input bit FPD_AXI_NOC4_arready;
  input bit [15 : 0] FPD_AXI_NOC4_rid;
  input bit [127 : 0] FPD_AXI_NOC4_rdata;
  input bit [1 : 0] FPD_AXI_NOC4_rresp;
  input bit FPD_AXI_NOC4_rlast;
  input bit FPD_AXI_NOC4_rvalid;
  output wire FPD_AXI_NOC4_rready;
  output wire [3 : 0] FPD_AXI_NOC4_awqos;
  output wire [3 : 0] FPD_AXI_NOC4_arqos;
  output wire [15 : 0] FPD_AXI_NOC5_awid;
  output wire [63 : 0] FPD_AXI_NOC5_awaddr;
  output wire [7 : 0] FPD_AXI_NOC5_awlen;
  output wire [2 : 0] FPD_AXI_NOC5_awsize;
  output wire [1 : 0] FPD_AXI_NOC5_awburst;
  output wire FPD_AXI_NOC5_awlock;
  output wire [3 : 0] FPD_AXI_NOC5_awcache;
  output wire [2 : 0] FPD_AXI_NOC5_awprot;
  output wire FPD_AXI_NOC5_awvalid;
  output wire [15 : 0] FPD_AXI_NOC5_awuser;
  input bit FPD_AXI_NOC5_awready;
  output wire [127 : 0] FPD_AXI_NOC5_wdata;
  output wire [15 : 0] FPD_AXI_NOC5_wstrb;
  output wire [15 : 0] FPD_AXI_NOC5_wuser;
  output wire FPD_AXI_NOC5_wlast;
  output wire FPD_AXI_NOC5_wvalid;
  input bit FPD_AXI_NOC5_wready;
  input bit [15 : 0] FPD_AXI_NOC5_bid;
  input bit [1 : 0] FPD_AXI_NOC5_bresp;
  input bit FPD_AXI_NOC5_bvalid;
  output wire FPD_AXI_NOC5_bready;
  output wire [15 : 0] FPD_AXI_NOC5_arid;
  output wire [63 : 0] FPD_AXI_NOC5_araddr;
  output wire [7 : 0] FPD_AXI_NOC5_arlen;
  output wire [2 : 0] FPD_AXI_NOC5_arsize;
  output wire [1 : 0] FPD_AXI_NOC5_arburst;
  output wire FPD_AXI_NOC5_arlock;
  output wire [3 : 0] FPD_AXI_NOC5_arcache;
  output wire [2 : 0] FPD_AXI_NOC5_arprot;
  output wire FPD_AXI_NOC5_arvalid;
  output wire [15 : 0] FPD_AXI_NOC5_aruser;
  input bit FPD_AXI_NOC5_arready;
  input bit [15 : 0] FPD_AXI_NOC5_rid;
  input bit [127 : 0] FPD_AXI_NOC5_rdata;
  input bit [1 : 0] FPD_AXI_NOC5_rresp;
  input bit FPD_AXI_NOC5_rlast;
  input bit FPD_AXI_NOC5_rvalid;
  output wire FPD_AXI_NOC5_rready;
  output wire [3 : 0] FPD_AXI_NOC5_awqos;
  output wire [3 : 0] FPD_AXI_NOC5_arqos;
  output wire [15 : 0] FPD_AXI_NOC6_awid;
  output wire [63 : 0] FPD_AXI_NOC6_awaddr;
  output wire [7 : 0] FPD_AXI_NOC6_awlen;
  output wire [2 : 0] FPD_AXI_NOC6_awsize;
  output wire [1 : 0] FPD_AXI_NOC6_awburst;
  output wire FPD_AXI_NOC6_awlock;
  output wire [3 : 0] FPD_AXI_NOC6_awcache;
  output wire [2 : 0] FPD_AXI_NOC6_awprot;
  output wire FPD_AXI_NOC6_awvalid;
  output wire [15 : 0] FPD_AXI_NOC6_awuser;
  input bit FPD_AXI_NOC6_awready;
  output wire [127 : 0] FPD_AXI_NOC6_wdata;
  output wire [15 : 0] FPD_AXI_NOC6_wstrb;
  output wire [15 : 0] FPD_AXI_NOC6_wuser;
  output wire FPD_AXI_NOC6_wlast;
  output wire FPD_AXI_NOC6_wvalid;
  input bit FPD_AXI_NOC6_wready;
  input bit [15 : 0] FPD_AXI_NOC6_bid;
  input bit [1 : 0] FPD_AXI_NOC6_bresp;
  input bit FPD_AXI_NOC6_bvalid;
  output wire FPD_AXI_NOC6_bready;
  output wire [15 : 0] FPD_AXI_NOC6_arid;
  output wire [63 : 0] FPD_AXI_NOC6_araddr;
  output wire [7 : 0] FPD_AXI_NOC6_arlen;
  output wire [2 : 0] FPD_AXI_NOC6_arsize;
  output wire [1 : 0] FPD_AXI_NOC6_arburst;
  output wire FPD_AXI_NOC6_arlock;
  output wire [3 : 0] FPD_AXI_NOC6_arcache;
  output wire [2 : 0] FPD_AXI_NOC6_arprot;
  output wire FPD_AXI_NOC6_arvalid;
  output wire [15 : 0] FPD_AXI_NOC6_aruser;
  input bit FPD_AXI_NOC6_arready;
  input bit [15 : 0] FPD_AXI_NOC6_rid;
  input bit [127 : 0] FPD_AXI_NOC6_rdata;
  input bit [1 : 0] FPD_AXI_NOC6_rresp;
  input bit FPD_AXI_NOC6_rlast;
  input bit FPD_AXI_NOC6_rvalid;
  output wire FPD_AXI_NOC6_rready;
  output wire [3 : 0] FPD_AXI_NOC6_awqos;
  output wire [3 : 0] FPD_AXI_NOC6_arqos;
  output wire [15 : 0] FPD_AXI_NOC7_awid;
  output wire [63 : 0] FPD_AXI_NOC7_awaddr;
  output wire [7 : 0] FPD_AXI_NOC7_awlen;
  output wire [2 : 0] FPD_AXI_NOC7_awsize;
  output wire [1 : 0] FPD_AXI_NOC7_awburst;
  output wire FPD_AXI_NOC7_awlock;
  output wire [3 : 0] FPD_AXI_NOC7_awcache;
  output wire [2 : 0] FPD_AXI_NOC7_awprot;
  output wire FPD_AXI_NOC7_awvalid;
  output wire [15 : 0] FPD_AXI_NOC7_awuser;
  input bit FPD_AXI_NOC7_awready;
  output wire [127 : 0] FPD_AXI_NOC7_wdata;
  output wire [15 : 0] FPD_AXI_NOC7_wstrb;
  output wire [15 : 0] FPD_AXI_NOC7_wuser;
  output wire FPD_AXI_NOC7_wlast;
  output wire FPD_AXI_NOC7_wvalid;
  input bit FPD_AXI_NOC7_wready;
  input bit [15 : 0] FPD_AXI_NOC7_bid;
  input bit [1 : 0] FPD_AXI_NOC7_bresp;
  input bit FPD_AXI_NOC7_bvalid;
  output wire FPD_AXI_NOC7_bready;
  output wire [15 : 0] FPD_AXI_NOC7_arid;
  output wire [63 : 0] FPD_AXI_NOC7_araddr;
  output wire [7 : 0] FPD_AXI_NOC7_arlen;
  output wire [2 : 0] FPD_AXI_NOC7_arsize;
  output wire [1 : 0] FPD_AXI_NOC7_arburst;
  output wire FPD_AXI_NOC7_arlock;
  output wire [3 : 0] FPD_AXI_NOC7_arcache;
  output wire [2 : 0] FPD_AXI_NOC7_arprot;
  output wire FPD_AXI_NOC7_arvalid;
  output wire [15 : 0] FPD_AXI_NOC7_aruser;
  input bit FPD_AXI_NOC7_arready;
  input bit [15 : 0] FPD_AXI_NOC7_rid;
  input bit [127 : 0] FPD_AXI_NOC7_rdata;
  input bit [1 : 0] FPD_AXI_NOC7_rresp;
  input bit FPD_AXI_NOC7_rlast;
  input bit FPD_AXI_NOC7_rvalid;
  output wire FPD_AXI_NOC7_rready;
  output wire [3 : 0] FPD_AXI_NOC7_awqos;
  output wire [3 : 0] FPD_AXI_NOC7_arqos;
  output wire [15 : 0] LPD_AXI_NOC0_awid;
  output wire [63 : 0] LPD_AXI_NOC0_awaddr;
  output wire [7 : 0] LPD_AXI_NOC0_awlen;
  output wire [2 : 0] LPD_AXI_NOC0_awsize;
  output wire [1 : 0] LPD_AXI_NOC0_awburst;
  output wire LPD_AXI_NOC0_awlock;
  output wire [3 : 0] LPD_AXI_NOC0_awcache;
  output wire [2 : 0] LPD_AXI_NOC0_awprot;
  output wire LPD_AXI_NOC0_awvalid;
  output wire [15 : 0] LPD_AXI_NOC0_awuser;
  input bit LPD_AXI_NOC0_awready;
  output wire [127 : 0] LPD_AXI_NOC0_wdata;
  output wire [15 : 0] LPD_AXI_NOC0_wstrb;
  output wire LPD_AXI_NOC0_wlast;
  output wire LPD_AXI_NOC0_wvalid;
  input bit LPD_AXI_NOC0_wready;
  input bit [15 : 0] LPD_AXI_NOC0_bid;
  input bit [1 : 0] LPD_AXI_NOC0_bresp;
  input bit LPD_AXI_NOC0_bvalid;
  output wire LPD_AXI_NOC0_bready;
  output wire [15 : 0] LPD_AXI_NOC0_arid;
  output wire [63 : 0] LPD_AXI_NOC0_araddr;
  output wire [7 : 0] LPD_AXI_NOC0_arlen;
  output wire [2 : 0] LPD_AXI_NOC0_arsize;
  output wire [1 : 0] LPD_AXI_NOC0_arburst;
  output wire LPD_AXI_NOC0_arlock;
  output wire [3 : 0] LPD_AXI_NOC0_arcache;
  output wire [2 : 0] LPD_AXI_NOC0_arprot;
  output wire LPD_AXI_NOC0_arvalid;
  output wire [15 : 0] LPD_AXI_NOC0_aruser;
  input bit LPD_AXI_NOC0_arready;
  input bit [15 : 0] LPD_AXI_NOC0_rid;
  input bit [127 : 0] LPD_AXI_NOC0_rdata;
  input bit [1 : 0] LPD_AXI_NOC0_rresp;
  input bit LPD_AXI_NOC0_rlast;
  input bit LPD_AXI_NOC0_rvalid;
  output wire LPD_AXI_NOC0_rready;
  output wire [3 : 0] LPD_AXI_NOC0_awqos;
  output wire [3 : 0] LPD_AXI_NOC0_arqos;
  output wire [63 : 0] PMC_AXI_NOC0_araddr;
  output wire [1 : 0] PMC_AXI_NOC0_arburst;
  output wire [3 : 0] PMC_AXI_NOC0_arcache;
  output wire [15 : 0] PMC_AXI_NOC0_arid;
  output wire [7 : 0] PMC_AXI_NOC0_arlen;
  output wire PMC_AXI_NOC0_arlock;
  output wire [2 : 0] PMC_AXI_NOC0_arprot;
  output wire [3 : 0] PMC_AXI_NOC0_arqos;
  output wire [3 : 0] PMC_AXI_NOC0_arregion;
  output wire [2 : 0] PMC_AXI_NOC0_arsize;
  output wire [15 : 0] PMC_AXI_NOC0_aruser;
  output wire PMC_AXI_NOC0_arvalid;
  output wire [63 : 0] PMC_AXI_NOC0_awaddr;
  output wire [1 : 0] PMC_AXI_NOC0_awburst;
  output wire [3 : 0] PMC_AXI_NOC0_awcache;
  output wire [15 : 0] PMC_AXI_NOC0_awid;
  output wire [7 : 0] PMC_AXI_NOC0_awlen;
  output wire PMC_AXI_NOC0_awlock;
  output wire [2 : 0] PMC_AXI_NOC0_awprot;
  output wire [3 : 0] PMC_AXI_NOC0_awqos;
  output wire [3 : 0] PMC_AXI_NOC0_awregion;
  output wire [2 : 0] PMC_AXI_NOC0_awsize;
  output wire [15 : 0] PMC_AXI_NOC0_awuser;
  output wire PMC_AXI_NOC0_awvalid;
  output wire PMC_AXI_NOC0_bready;
  output wire PMC_AXI_NOC0_rready;
  output wire [127 : 0] PMC_AXI_NOC0_wdata;
  output wire [15 : 0] PMC_AXI_NOC0_wid;
  output wire PMC_AXI_NOC0_wlast;
  output wire [15 : 0] PMC_AXI_NOC0_wstrb;
  output wire [15 : 0] PMC_AXI_NOC0_wuser;
  output wire PMC_AXI_NOC0_wvalid;
  input bit PMC_AXI_NOC0_arready;
  input bit PMC_AXI_NOC0_awready;
  input bit [15 : 0] PMC_AXI_NOC0_bid;
  input bit [1 : 0] PMC_AXI_NOC0_bresp;
  input bit [15 : 0] PMC_AXI_NOC0_buser;
  input bit PMC_AXI_NOC0_bvalid;
  input bit [127 : 0] PMC_AXI_NOC0_rdata;
  input bit [15 : 0] PMC_AXI_NOC0_rid;
  input bit PMC_AXI_NOC0_rlast;
  input bit [1 : 0] PMC_AXI_NOC0_rresp;
  input bit [15 : 0] PMC_AXI_NOC0_ruser;
  input bit PMC_AXI_NOC0_rvalid;
  input bit PMC_AXI_NOC0_wready;
endmodule
`endif
