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


#include "top_led_ps_wizard_0_1_sc.h"

#include "top_led_ps_wizard_0_1.h"

#include "ps_wizard_v1_0_9_tlm.h"

#include <map>
#include <string>





#ifdef XILINX_SIMULATOR
top_led_ps_wizard_0_1::top_led_ps_wizard_0_1(const sc_core::sc_module_name& nm) : top_led_ps_wizard_0_1_sc(nm), pl0_ref_clk("pl0_ref_clk"), pl0_resetn("pl0_resetn"), fpd_axi_noc0_clk("fpd_axi_noc0_clk"), fpd_axi_noc1_clk("fpd_axi_noc1_clk"), fpd_axi_noc2_clk("fpd_axi_noc2_clk"), fpd_axi_noc3_clk("fpd_axi_noc3_clk"), fpd_axi_noc4_clk("fpd_axi_noc4_clk"), fpd_axi_noc5_clk("fpd_axi_noc5_clk"), fpd_axi_noc6_clk("fpd_axi_noc6_clk"), fpd_axi_noc7_clk("fpd_axi_noc7_clk"), lpd_axi_noc0_clk("lpd_axi_noc0_clk"), pmc_axi_noc0_clk("pmc_axi_noc0_clk"), FPD_AXI_NOC0_awid("FPD_AXI_NOC0_awid"), FPD_AXI_NOC0_awaddr("FPD_AXI_NOC0_awaddr"), FPD_AXI_NOC0_awlen("FPD_AXI_NOC0_awlen"), FPD_AXI_NOC0_awsize("FPD_AXI_NOC0_awsize"), FPD_AXI_NOC0_awburst("FPD_AXI_NOC0_awburst"), FPD_AXI_NOC0_awlock("FPD_AXI_NOC0_awlock"), FPD_AXI_NOC0_awcache("FPD_AXI_NOC0_awcache"), FPD_AXI_NOC0_awprot("FPD_AXI_NOC0_awprot"), FPD_AXI_NOC0_awvalid("FPD_AXI_NOC0_awvalid"), FPD_AXI_NOC0_awuser("FPD_AXI_NOC0_awuser"), FPD_AXI_NOC0_awready("FPD_AXI_NOC0_awready"), FPD_AXI_NOC0_wdata("FPD_AXI_NOC0_wdata"), FPD_AXI_NOC0_wstrb("FPD_AXI_NOC0_wstrb"), FPD_AXI_NOC0_wuser("FPD_AXI_NOC0_wuser"), FPD_AXI_NOC0_wlast("FPD_AXI_NOC0_wlast"), FPD_AXI_NOC0_wvalid("FPD_AXI_NOC0_wvalid"), FPD_AXI_NOC0_wready("FPD_AXI_NOC0_wready"), FPD_AXI_NOC0_bid("FPD_AXI_NOC0_bid"), FPD_AXI_NOC0_bresp("FPD_AXI_NOC0_bresp"), FPD_AXI_NOC0_bvalid("FPD_AXI_NOC0_bvalid"), FPD_AXI_NOC0_bready("FPD_AXI_NOC0_bready"), FPD_AXI_NOC0_arid("FPD_AXI_NOC0_arid"), FPD_AXI_NOC0_araddr("FPD_AXI_NOC0_araddr"), FPD_AXI_NOC0_arlen("FPD_AXI_NOC0_arlen"), FPD_AXI_NOC0_arsize("FPD_AXI_NOC0_arsize"), FPD_AXI_NOC0_arburst("FPD_AXI_NOC0_arburst"), FPD_AXI_NOC0_arlock("FPD_AXI_NOC0_arlock"), FPD_AXI_NOC0_arcache("FPD_AXI_NOC0_arcache"), FPD_AXI_NOC0_arprot("FPD_AXI_NOC0_arprot"), FPD_AXI_NOC0_arvalid("FPD_AXI_NOC0_arvalid"), FPD_AXI_NOC0_aruser("FPD_AXI_NOC0_aruser"), FPD_AXI_NOC0_arready("FPD_AXI_NOC0_arready"), FPD_AXI_NOC0_rid("FPD_AXI_NOC0_rid"), FPD_AXI_NOC0_rdata("FPD_AXI_NOC0_rdata"), FPD_AXI_NOC0_rresp("FPD_AXI_NOC0_rresp"), FPD_AXI_NOC0_rlast("FPD_AXI_NOC0_rlast"), FPD_AXI_NOC0_rvalid("FPD_AXI_NOC0_rvalid"), FPD_AXI_NOC0_rready("FPD_AXI_NOC0_rready"), FPD_AXI_NOC0_awqos("FPD_AXI_NOC0_awqos"), FPD_AXI_NOC0_arqos("FPD_AXI_NOC0_arqos"), FPD_AXI_NOC1_awid("FPD_AXI_NOC1_awid"), FPD_AXI_NOC1_awaddr("FPD_AXI_NOC1_awaddr"), FPD_AXI_NOC1_awlen("FPD_AXI_NOC1_awlen"), FPD_AXI_NOC1_awsize("FPD_AXI_NOC1_awsize"), FPD_AXI_NOC1_awburst("FPD_AXI_NOC1_awburst"), FPD_AXI_NOC1_awlock("FPD_AXI_NOC1_awlock"), FPD_AXI_NOC1_awcache("FPD_AXI_NOC1_awcache"), FPD_AXI_NOC1_awprot("FPD_AXI_NOC1_awprot"), FPD_AXI_NOC1_awvalid("FPD_AXI_NOC1_awvalid"), FPD_AXI_NOC1_awuser("FPD_AXI_NOC1_awuser"), FPD_AXI_NOC1_awready("FPD_AXI_NOC1_awready"), FPD_AXI_NOC1_wdata("FPD_AXI_NOC1_wdata"), FPD_AXI_NOC1_wstrb("FPD_AXI_NOC1_wstrb"), FPD_AXI_NOC1_wuser("FPD_AXI_NOC1_wuser"), FPD_AXI_NOC1_wlast("FPD_AXI_NOC1_wlast"), FPD_AXI_NOC1_wvalid("FPD_AXI_NOC1_wvalid"), FPD_AXI_NOC1_wready("FPD_AXI_NOC1_wready"), FPD_AXI_NOC1_bid("FPD_AXI_NOC1_bid"), FPD_AXI_NOC1_bresp("FPD_AXI_NOC1_bresp"), FPD_AXI_NOC1_bvalid("FPD_AXI_NOC1_bvalid"), FPD_AXI_NOC1_bready("FPD_AXI_NOC1_bready"), FPD_AXI_NOC1_arid("FPD_AXI_NOC1_arid"), FPD_AXI_NOC1_araddr("FPD_AXI_NOC1_araddr"), FPD_AXI_NOC1_arlen("FPD_AXI_NOC1_arlen"), FPD_AXI_NOC1_arsize("FPD_AXI_NOC1_arsize"), FPD_AXI_NOC1_arburst("FPD_AXI_NOC1_arburst"), FPD_AXI_NOC1_arlock("FPD_AXI_NOC1_arlock"), FPD_AXI_NOC1_arcache("FPD_AXI_NOC1_arcache"), FPD_AXI_NOC1_arprot("FPD_AXI_NOC1_arprot"), FPD_AXI_NOC1_arvalid("FPD_AXI_NOC1_arvalid"), FPD_AXI_NOC1_aruser("FPD_AXI_NOC1_aruser"), FPD_AXI_NOC1_arready("FPD_AXI_NOC1_arready"), FPD_AXI_NOC1_rid("FPD_AXI_NOC1_rid"), FPD_AXI_NOC1_rdata("FPD_AXI_NOC1_rdata"), FPD_AXI_NOC1_rresp("FPD_AXI_NOC1_rresp"), FPD_AXI_NOC1_rlast("FPD_AXI_NOC1_rlast"), FPD_AXI_NOC1_rvalid("FPD_AXI_NOC1_rvalid"), FPD_AXI_NOC1_rready("FPD_AXI_NOC1_rready"), FPD_AXI_NOC1_awqos("FPD_AXI_NOC1_awqos"), FPD_AXI_NOC1_arqos("FPD_AXI_NOC1_arqos"), FPD_AXI_NOC2_awid("FPD_AXI_NOC2_awid"), FPD_AXI_NOC2_awaddr("FPD_AXI_NOC2_awaddr"), FPD_AXI_NOC2_awlen("FPD_AXI_NOC2_awlen"), FPD_AXI_NOC2_awsize("FPD_AXI_NOC2_awsize"), FPD_AXI_NOC2_awburst("FPD_AXI_NOC2_awburst"), FPD_AXI_NOC2_awlock("FPD_AXI_NOC2_awlock"), FPD_AXI_NOC2_awcache("FPD_AXI_NOC2_awcache"), FPD_AXI_NOC2_awprot("FPD_AXI_NOC2_awprot"), FPD_AXI_NOC2_awvalid("FPD_AXI_NOC2_awvalid"), FPD_AXI_NOC2_awuser("FPD_AXI_NOC2_awuser"), FPD_AXI_NOC2_awready("FPD_AXI_NOC2_awready"), FPD_AXI_NOC2_wdata("FPD_AXI_NOC2_wdata"), FPD_AXI_NOC2_wstrb("FPD_AXI_NOC2_wstrb"), FPD_AXI_NOC2_wuser("FPD_AXI_NOC2_wuser"), FPD_AXI_NOC2_wlast("FPD_AXI_NOC2_wlast"), FPD_AXI_NOC2_wvalid("FPD_AXI_NOC2_wvalid"), FPD_AXI_NOC2_wready("FPD_AXI_NOC2_wready"), FPD_AXI_NOC2_bid("FPD_AXI_NOC2_bid"), FPD_AXI_NOC2_bresp("FPD_AXI_NOC2_bresp"), FPD_AXI_NOC2_bvalid("FPD_AXI_NOC2_bvalid"), FPD_AXI_NOC2_bready("FPD_AXI_NOC2_bready"), FPD_AXI_NOC2_arid("FPD_AXI_NOC2_arid"), FPD_AXI_NOC2_araddr("FPD_AXI_NOC2_araddr"), FPD_AXI_NOC2_arlen("FPD_AXI_NOC2_arlen"), FPD_AXI_NOC2_arsize("FPD_AXI_NOC2_arsize"), FPD_AXI_NOC2_arburst("FPD_AXI_NOC2_arburst"), FPD_AXI_NOC2_arlock("FPD_AXI_NOC2_arlock"), FPD_AXI_NOC2_arcache("FPD_AXI_NOC2_arcache"), FPD_AXI_NOC2_arprot("FPD_AXI_NOC2_arprot"), FPD_AXI_NOC2_arvalid("FPD_AXI_NOC2_arvalid"), FPD_AXI_NOC2_aruser("FPD_AXI_NOC2_aruser"), FPD_AXI_NOC2_arready("FPD_AXI_NOC2_arready"), FPD_AXI_NOC2_rid("FPD_AXI_NOC2_rid"), FPD_AXI_NOC2_rdata("FPD_AXI_NOC2_rdata"), FPD_AXI_NOC2_rresp("FPD_AXI_NOC2_rresp"), FPD_AXI_NOC2_rlast("FPD_AXI_NOC2_rlast"), FPD_AXI_NOC2_rvalid("FPD_AXI_NOC2_rvalid"), FPD_AXI_NOC2_rready("FPD_AXI_NOC2_rready"), FPD_AXI_NOC2_awqos("FPD_AXI_NOC2_awqos"), FPD_AXI_NOC2_arqos("FPD_AXI_NOC2_arqos"), FPD_AXI_NOC3_awid("FPD_AXI_NOC3_awid"), FPD_AXI_NOC3_awaddr("FPD_AXI_NOC3_awaddr"), FPD_AXI_NOC3_awlen("FPD_AXI_NOC3_awlen"), FPD_AXI_NOC3_awsize("FPD_AXI_NOC3_awsize"), FPD_AXI_NOC3_awburst("FPD_AXI_NOC3_awburst"), FPD_AXI_NOC3_awlock("FPD_AXI_NOC3_awlock"), FPD_AXI_NOC3_awcache("FPD_AXI_NOC3_awcache"), FPD_AXI_NOC3_awprot("FPD_AXI_NOC3_awprot"), FPD_AXI_NOC3_awvalid("FPD_AXI_NOC3_awvalid"), FPD_AXI_NOC3_awuser("FPD_AXI_NOC3_awuser"), FPD_AXI_NOC3_awready("FPD_AXI_NOC3_awready"), FPD_AXI_NOC3_wdata("FPD_AXI_NOC3_wdata"), FPD_AXI_NOC3_wstrb("FPD_AXI_NOC3_wstrb"), FPD_AXI_NOC3_wuser("FPD_AXI_NOC3_wuser"), FPD_AXI_NOC3_wlast("FPD_AXI_NOC3_wlast"), FPD_AXI_NOC3_wvalid("FPD_AXI_NOC3_wvalid"), FPD_AXI_NOC3_wready("FPD_AXI_NOC3_wready"), FPD_AXI_NOC3_bid("FPD_AXI_NOC3_bid"), FPD_AXI_NOC3_bresp("FPD_AXI_NOC3_bresp"), FPD_AXI_NOC3_bvalid("FPD_AXI_NOC3_bvalid"), FPD_AXI_NOC3_bready("FPD_AXI_NOC3_bready"), FPD_AXI_NOC3_arid("FPD_AXI_NOC3_arid"), FPD_AXI_NOC3_araddr("FPD_AXI_NOC3_araddr"), FPD_AXI_NOC3_arlen("FPD_AXI_NOC3_arlen"), FPD_AXI_NOC3_arsize("FPD_AXI_NOC3_arsize"), FPD_AXI_NOC3_arburst("FPD_AXI_NOC3_arburst"), FPD_AXI_NOC3_arlock("FPD_AXI_NOC3_arlock"), FPD_AXI_NOC3_arcache("FPD_AXI_NOC3_arcache"), FPD_AXI_NOC3_arprot("FPD_AXI_NOC3_arprot"), FPD_AXI_NOC3_arvalid("FPD_AXI_NOC3_arvalid"), FPD_AXI_NOC3_aruser("FPD_AXI_NOC3_aruser"), FPD_AXI_NOC3_arready("FPD_AXI_NOC3_arready"), FPD_AXI_NOC3_rid("FPD_AXI_NOC3_rid"), FPD_AXI_NOC3_rdata("FPD_AXI_NOC3_rdata"), FPD_AXI_NOC3_rresp("FPD_AXI_NOC3_rresp"), FPD_AXI_NOC3_rlast("FPD_AXI_NOC3_rlast"), FPD_AXI_NOC3_rvalid("FPD_AXI_NOC3_rvalid"), FPD_AXI_NOC3_rready("FPD_AXI_NOC3_rready"), FPD_AXI_NOC3_awqos("FPD_AXI_NOC3_awqos"), FPD_AXI_NOC3_arqos("FPD_AXI_NOC3_arqos"), FPD_AXI_NOC4_awid("FPD_AXI_NOC4_awid"), FPD_AXI_NOC4_awaddr("FPD_AXI_NOC4_awaddr"), FPD_AXI_NOC4_awlen("FPD_AXI_NOC4_awlen"), FPD_AXI_NOC4_awsize("FPD_AXI_NOC4_awsize"), FPD_AXI_NOC4_awburst("FPD_AXI_NOC4_awburst"), FPD_AXI_NOC4_awlock("FPD_AXI_NOC4_awlock"), FPD_AXI_NOC4_awcache("FPD_AXI_NOC4_awcache"), FPD_AXI_NOC4_awprot("FPD_AXI_NOC4_awprot"), FPD_AXI_NOC4_awvalid("FPD_AXI_NOC4_awvalid"), FPD_AXI_NOC4_awuser("FPD_AXI_NOC4_awuser"), FPD_AXI_NOC4_awready("FPD_AXI_NOC4_awready"), FPD_AXI_NOC4_wdata("FPD_AXI_NOC4_wdata"), FPD_AXI_NOC4_wstrb("FPD_AXI_NOC4_wstrb"), FPD_AXI_NOC4_wuser("FPD_AXI_NOC4_wuser"), FPD_AXI_NOC4_wlast("FPD_AXI_NOC4_wlast"), FPD_AXI_NOC4_wvalid("FPD_AXI_NOC4_wvalid"), FPD_AXI_NOC4_wready("FPD_AXI_NOC4_wready"), FPD_AXI_NOC4_bid("FPD_AXI_NOC4_bid"), FPD_AXI_NOC4_bresp("FPD_AXI_NOC4_bresp"), FPD_AXI_NOC4_bvalid("FPD_AXI_NOC4_bvalid"), FPD_AXI_NOC4_bready("FPD_AXI_NOC4_bready"), FPD_AXI_NOC4_arid("FPD_AXI_NOC4_arid"), FPD_AXI_NOC4_araddr("FPD_AXI_NOC4_araddr"), FPD_AXI_NOC4_arlen("FPD_AXI_NOC4_arlen"), FPD_AXI_NOC4_arsize("FPD_AXI_NOC4_arsize"), FPD_AXI_NOC4_arburst("FPD_AXI_NOC4_arburst"), FPD_AXI_NOC4_arlock("FPD_AXI_NOC4_arlock"), FPD_AXI_NOC4_arcache("FPD_AXI_NOC4_arcache"), FPD_AXI_NOC4_arprot("FPD_AXI_NOC4_arprot"), FPD_AXI_NOC4_arvalid("FPD_AXI_NOC4_arvalid"), FPD_AXI_NOC4_aruser("FPD_AXI_NOC4_aruser"), FPD_AXI_NOC4_arready("FPD_AXI_NOC4_arready"), FPD_AXI_NOC4_rid("FPD_AXI_NOC4_rid"), FPD_AXI_NOC4_rdata("FPD_AXI_NOC4_rdata"), FPD_AXI_NOC4_rresp("FPD_AXI_NOC4_rresp"), FPD_AXI_NOC4_rlast("FPD_AXI_NOC4_rlast"), FPD_AXI_NOC4_rvalid("FPD_AXI_NOC4_rvalid"), FPD_AXI_NOC4_rready("FPD_AXI_NOC4_rready"), FPD_AXI_NOC4_awqos("FPD_AXI_NOC4_awqos"), FPD_AXI_NOC4_arqos("FPD_AXI_NOC4_arqos"), FPD_AXI_NOC5_awid("FPD_AXI_NOC5_awid"), FPD_AXI_NOC5_awaddr("FPD_AXI_NOC5_awaddr"), FPD_AXI_NOC5_awlen("FPD_AXI_NOC5_awlen"), FPD_AXI_NOC5_awsize("FPD_AXI_NOC5_awsize"), FPD_AXI_NOC5_awburst("FPD_AXI_NOC5_awburst"), FPD_AXI_NOC5_awlock("FPD_AXI_NOC5_awlock"), FPD_AXI_NOC5_awcache("FPD_AXI_NOC5_awcache"), FPD_AXI_NOC5_awprot("FPD_AXI_NOC5_awprot"), FPD_AXI_NOC5_awvalid("FPD_AXI_NOC5_awvalid"), FPD_AXI_NOC5_awuser("FPD_AXI_NOC5_awuser"), FPD_AXI_NOC5_awready("FPD_AXI_NOC5_awready"), FPD_AXI_NOC5_wdata("FPD_AXI_NOC5_wdata"), FPD_AXI_NOC5_wstrb("FPD_AXI_NOC5_wstrb"), FPD_AXI_NOC5_wuser("FPD_AXI_NOC5_wuser"), FPD_AXI_NOC5_wlast("FPD_AXI_NOC5_wlast"), FPD_AXI_NOC5_wvalid("FPD_AXI_NOC5_wvalid"), FPD_AXI_NOC5_wready("FPD_AXI_NOC5_wready"), FPD_AXI_NOC5_bid("FPD_AXI_NOC5_bid"), FPD_AXI_NOC5_bresp("FPD_AXI_NOC5_bresp"), FPD_AXI_NOC5_bvalid("FPD_AXI_NOC5_bvalid"), FPD_AXI_NOC5_bready("FPD_AXI_NOC5_bready"), FPD_AXI_NOC5_arid("FPD_AXI_NOC5_arid"), FPD_AXI_NOC5_araddr("FPD_AXI_NOC5_araddr"), FPD_AXI_NOC5_arlen("FPD_AXI_NOC5_arlen"), FPD_AXI_NOC5_arsize("FPD_AXI_NOC5_arsize"), FPD_AXI_NOC5_arburst("FPD_AXI_NOC5_arburst"), FPD_AXI_NOC5_arlock("FPD_AXI_NOC5_arlock"), FPD_AXI_NOC5_arcache("FPD_AXI_NOC5_arcache"), FPD_AXI_NOC5_arprot("FPD_AXI_NOC5_arprot"), FPD_AXI_NOC5_arvalid("FPD_AXI_NOC5_arvalid"), FPD_AXI_NOC5_aruser("FPD_AXI_NOC5_aruser"), FPD_AXI_NOC5_arready("FPD_AXI_NOC5_arready"), FPD_AXI_NOC5_rid("FPD_AXI_NOC5_rid"), FPD_AXI_NOC5_rdata("FPD_AXI_NOC5_rdata"), FPD_AXI_NOC5_rresp("FPD_AXI_NOC5_rresp"), FPD_AXI_NOC5_rlast("FPD_AXI_NOC5_rlast"), FPD_AXI_NOC5_rvalid("FPD_AXI_NOC5_rvalid"), FPD_AXI_NOC5_rready("FPD_AXI_NOC5_rready"), FPD_AXI_NOC5_awqos("FPD_AXI_NOC5_awqos"), FPD_AXI_NOC5_arqos("FPD_AXI_NOC5_arqos"), FPD_AXI_NOC6_awid("FPD_AXI_NOC6_awid"), FPD_AXI_NOC6_awaddr("FPD_AXI_NOC6_awaddr"), FPD_AXI_NOC6_awlen("FPD_AXI_NOC6_awlen"), FPD_AXI_NOC6_awsize("FPD_AXI_NOC6_awsize"), FPD_AXI_NOC6_awburst("FPD_AXI_NOC6_awburst"), FPD_AXI_NOC6_awlock("FPD_AXI_NOC6_awlock"), FPD_AXI_NOC6_awcache("FPD_AXI_NOC6_awcache"), FPD_AXI_NOC6_awprot("FPD_AXI_NOC6_awprot"), FPD_AXI_NOC6_awvalid("FPD_AXI_NOC6_awvalid"), FPD_AXI_NOC6_awuser("FPD_AXI_NOC6_awuser"), FPD_AXI_NOC6_awready("FPD_AXI_NOC6_awready"), FPD_AXI_NOC6_wdata("FPD_AXI_NOC6_wdata"), FPD_AXI_NOC6_wstrb("FPD_AXI_NOC6_wstrb"), FPD_AXI_NOC6_wuser("FPD_AXI_NOC6_wuser"), FPD_AXI_NOC6_wlast("FPD_AXI_NOC6_wlast"), FPD_AXI_NOC6_wvalid("FPD_AXI_NOC6_wvalid"), FPD_AXI_NOC6_wready("FPD_AXI_NOC6_wready"), FPD_AXI_NOC6_bid("FPD_AXI_NOC6_bid"), FPD_AXI_NOC6_bresp("FPD_AXI_NOC6_bresp"), FPD_AXI_NOC6_bvalid("FPD_AXI_NOC6_bvalid"), FPD_AXI_NOC6_bready("FPD_AXI_NOC6_bready"), FPD_AXI_NOC6_arid("FPD_AXI_NOC6_arid"), FPD_AXI_NOC6_araddr("FPD_AXI_NOC6_araddr"), FPD_AXI_NOC6_arlen("FPD_AXI_NOC6_arlen"), FPD_AXI_NOC6_arsize("FPD_AXI_NOC6_arsize"), FPD_AXI_NOC6_arburst("FPD_AXI_NOC6_arburst"), FPD_AXI_NOC6_arlock("FPD_AXI_NOC6_arlock"), FPD_AXI_NOC6_arcache("FPD_AXI_NOC6_arcache"), FPD_AXI_NOC6_arprot("FPD_AXI_NOC6_arprot"), FPD_AXI_NOC6_arvalid("FPD_AXI_NOC6_arvalid"), FPD_AXI_NOC6_aruser("FPD_AXI_NOC6_aruser"), FPD_AXI_NOC6_arready("FPD_AXI_NOC6_arready"), FPD_AXI_NOC6_rid("FPD_AXI_NOC6_rid"), FPD_AXI_NOC6_rdata("FPD_AXI_NOC6_rdata"), FPD_AXI_NOC6_rresp("FPD_AXI_NOC6_rresp"), FPD_AXI_NOC6_rlast("FPD_AXI_NOC6_rlast"), FPD_AXI_NOC6_rvalid("FPD_AXI_NOC6_rvalid"), FPD_AXI_NOC6_rready("FPD_AXI_NOC6_rready"), FPD_AXI_NOC6_awqos("FPD_AXI_NOC6_awqos"), FPD_AXI_NOC6_arqos("FPD_AXI_NOC6_arqos"), FPD_AXI_NOC7_awid("FPD_AXI_NOC7_awid"), FPD_AXI_NOC7_awaddr("FPD_AXI_NOC7_awaddr"), FPD_AXI_NOC7_awlen("FPD_AXI_NOC7_awlen"), FPD_AXI_NOC7_awsize("FPD_AXI_NOC7_awsize"), FPD_AXI_NOC7_awburst("FPD_AXI_NOC7_awburst"), FPD_AXI_NOC7_awlock("FPD_AXI_NOC7_awlock"), FPD_AXI_NOC7_awcache("FPD_AXI_NOC7_awcache"), FPD_AXI_NOC7_awprot("FPD_AXI_NOC7_awprot"), FPD_AXI_NOC7_awvalid("FPD_AXI_NOC7_awvalid"), FPD_AXI_NOC7_awuser("FPD_AXI_NOC7_awuser"), FPD_AXI_NOC7_awready("FPD_AXI_NOC7_awready"), FPD_AXI_NOC7_wdata("FPD_AXI_NOC7_wdata"), FPD_AXI_NOC7_wstrb("FPD_AXI_NOC7_wstrb"), FPD_AXI_NOC7_wuser("FPD_AXI_NOC7_wuser"), FPD_AXI_NOC7_wlast("FPD_AXI_NOC7_wlast"), FPD_AXI_NOC7_wvalid("FPD_AXI_NOC7_wvalid"), FPD_AXI_NOC7_wready("FPD_AXI_NOC7_wready"), FPD_AXI_NOC7_bid("FPD_AXI_NOC7_bid"), FPD_AXI_NOC7_bresp("FPD_AXI_NOC7_bresp"), FPD_AXI_NOC7_bvalid("FPD_AXI_NOC7_bvalid"), FPD_AXI_NOC7_bready("FPD_AXI_NOC7_bready"), FPD_AXI_NOC7_arid("FPD_AXI_NOC7_arid"), FPD_AXI_NOC7_araddr("FPD_AXI_NOC7_araddr"), FPD_AXI_NOC7_arlen("FPD_AXI_NOC7_arlen"), FPD_AXI_NOC7_arsize("FPD_AXI_NOC7_arsize"), FPD_AXI_NOC7_arburst("FPD_AXI_NOC7_arburst"), FPD_AXI_NOC7_arlock("FPD_AXI_NOC7_arlock"), FPD_AXI_NOC7_arcache("FPD_AXI_NOC7_arcache"), FPD_AXI_NOC7_arprot("FPD_AXI_NOC7_arprot"), FPD_AXI_NOC7_arvalid("FPD_AXI_NOC7_arvalid"), FPD_AXI_NOC7_aruser("FPD_AXI_NOC7_aruser"), FPD_AXI_NOC7_arready("FPD_AXI_NOC7_arready"), FPD_AXI_NOC7_rid("FPD_AXI_NOC7_rid"), FPD_AXI_NOC7_rdata("FPD_AXI_NOC7_rdata"), FPD_AXI_NOC7_rresp("FPD_AXI_NOC7_rresp"), FPD_AXI_NOC7_rlast("FPD_AXI_NOC7_rlast"), FPD_AXI_NOC7_rvalid("FPD_AXI_NOC7_rvalid"), FPD_AXI_NOC7_rready("FPD_AXI_NOC7_rready"), FPD_AXI_NOC7_awqos("FPD_AXI_NOC7_awqos"), FPD_AXI_NOC7_arqos("FPD_AXI_NOC7_arqos"), LPD_AXI_NOC0_awid("LPD_AXI_NOC0_awid"), LPD_AXI_NOC0_awaddr("LPD_AXI_NOC0_awaddr"), LPD_AXI_NOC0_awlen("LPD_AXI_NOC0_awlen"), LPD_AXI_NOC0_awsize("LPD_AXI_NOC0_awsize"), LPD_AXI_NOC0_awburst("LPD_AXI_NOC0_awburst"), LPD_AXI_NOC0_awlock("LPD_AXI_NOC0_awlock"), LPD_AXI_NOC0_awcache("LPD_AXI_NOC0_awcache"), LPD_AXI_NOC0_awprot("LPD_AXI_NOC0_awprot"), LPD_AXI_NOC0_awvalid("LPD_AXI_NOC0_awvalid"), LPD_AXI_NOC0_awuser("LPD_AXI_NOC0_awuser"), LPD_AXI_NOC0_awready("LPD_AXI_NOC0_awready"), LPD_AXI_NOC0_wdata("LPD_AXI_NOC0_wdata"), LPD_AXI_NOC0_wstrb("LPD_AXI_NOC0_wstrb"), LPD_AXI_NOC0_wlast("LPD_AXI_NOC0_wlast"), LPD_AXI_NOC0_wvalid("LPD_AXI_NOC0_wvalid"), LPD_AXI_NOC0_wready("LPD_AXI_NOC0_wready"), LPD_AXI_NOC0_bid("LPD_AXI_NOC0_bid"), LPD_AXI_NOC0_bresp("LPD_AXI_NOC0_bresp"), LPD_AXI_NOC0_bvalid("LPD_AXI_NOC0_bvalid"), LPD_AXI_NOC0_bready("LPD_AXI_NOC0_bready"), LPD_AXI_NOC0_arid("LPD_AXI_NOC0_arid"), LPD_AXI_NOC0_araddr("LPD_AXI_NOC0_araddr"), LPD_AXI_NOC0_arlen("LPD_AXI_NOC0_arlen"), LPD_AXI_NOC0_arsize("LPD_AXI_NOC0_arsize"), LPD_AXI_NOC0_arburst("LPD_AXI_NOC0_arburst"), LPD_AXI_NOC0_arlock("LPD_AXI_NOC0_arlock"), LPD_AXI_NOC0_arcache("LPD_AXI_NOC0_arcache"), LPD_AXI_NOC0_arprot("LPD_AXI_NOC0_arprot"), LPD_AXI_NOC0_arvalid("LPD_AXI_NOC0_arvalid"), LPD_AXI_NOC0_aruser("LPD_AXI_NOC0_aruser"), LPD_AXI_NOC0_arready("LPD_AXI_NOC0_arready"), LPD_AXI_NOC0_rid("LPD_AXI_NOC0_rid"), LPD_AXI_NOC0_rdata("LPD_AXI_NOC0_rdata"), LPD_AXI_NOC0_rresp("LPD_AXI_NOC0_rresp"), LPD_AXI_NOC0_rlast("LPD_AXI_NOC0_rlast"), LPD_AXI_NOC0_rvalid("LPD_AXI_NOC0_rvalid"), LPD_AXI_NOC0_rready("LPD_AXI_NOC0_rready"), LPD_AXI_NOC0_awqos("LPD_AXI_NOC0_awqos"), LPD_AXI_NOC0_arqos("LPD_AXI_NOC0_arqos"), PMC_AXI_NOC0_araddr("PMC_AXI_NOC0_araddr"), PMC_AXI_NOC0_arburst("PMC_AXI_NOC0_arburst"), PMC_AXI_NOC0_arcache("PMC_AXI_NOC0_arcache"), PMC_AXI_NOC0_arid("PMC_AXI_NOC0_arid"), PMC_AXI_NOC0_arlen("PMC_AXI_NOC0_arlen"), PMC_AXI_NOC0_arlock("PMC_AXI_NOC0_arlock"), PMC_AXI_NOC0_arprot("PMC_AXI_NOC0_arprot"), PMC_AXI_NOC0_arqos("PMC_AXI_NOC0_arqos"), PMC_AXI_NOC0_arregion("PMC_AXI_NOC0_arregion"), PMC_AXI_NOC0_arsize("PMC_AXI_NOC0_arsize"), PMC_AXI_NOC0_aruser("PMC_AXI_NOC0_aruser"), PMC_AXI_NOC0_arvalid("PMC_AXI_NOC0_arvalid"), PMC_AXI_NOC0_awaddr("PMC_AXI_NOC0_awaddr"), PMC_AXI_NOC0_awburst("PMC_AXI_NOC0_awburst"), PMC_AXI_NOC0_awcache("PMC_AXI_NOC0_awcache"), PMC_AXI_NOC0_awid("PMC_AXI_NOC0_awid"), PMC_AXI_NOC0_awlen("PMC_AXI_NOC0_awlen"), PMC_AXI_NOC0_awlock("PMC_AXI_NOC0_awlock"), PMC_AXI_NOC0_awprot("PMC_AXI_NOC0_awprot"), PMC_AXI_NOC0_awqos("PMC_AXI_NOC0_awqos"), PMC_AXI_NOC0_awregion("PMC_AXI_NOC0_awregion"), PMC_AXI_NOC0_awsize("PMC_AXI_NOC0_awsize"), PMC_AXI_NOC0_awuser("PMC_AXI_NOC0_awuser"), PMC_AXI_NOC0_awvalid("PMC_AXI_NOC0_awvalid"), PMC_AXI_NOC0_bready("PMC_AXI_NOC0_bready"), PMC_AXI_NOC0_rready("PMC_AXI_NOC0_rready"), PMC_AXI_NOC0_wdata("PMC_AXI_NOC0_wdata"), PMC_AXI_NOC0_wid("PMC_AXI_NOC0_wid"), PMC_AXI_NOC0_wlast("PMC_AXI_NOC0_wlast"), PMC_AXI_NOC0_wstrb("PMC_AXI_NOC0_wstrb"), PMC_AXI_NOC0_wuser("PMC_AXI_NOC0_wuser"), PMC_AXI_NOC0_wvalid("PMC_AXI_NOC0_wvalid"), PMC_AXI_NOC0_arready("PMC_AXI_NOC0_arready"), PMC_AXI_NOC0_awready("PMC_AXI_NOC0_awready"), PMC_AXI_NOC0_bid("PMC_AXI_NOC0_bid"), PMC_AXI_NOC0_bresp("PMC_AXI_NOC0_bresp"), PMC_AXI_NOC0_buser("PMC_AXI_NOC0_buser"), PMC_AXI_NOC0_bvalid("PMC_AXI_NOC0_bvalid"), PMC_AXI_NOC0_rdata("PMC_AXI_NOC0_rdata"), PMC_AXI_NOC0_rid("PMC_AXI_NOC0_rid"), PMC_AXI_NOC0_rlast("PMC_AXI_NOC0_rlast"), PMC_AXI_NOC0_rresp("PMC_AXI_NOC0_rresp"), PMC_AXI_NOC0_ruser("PMC_AXI_NOC0_ruser"), PMC_AXI_NOC0_rvalid("PMC_AXI_NOC0_rvalid"), PMC_AXI_NOC0_wready("PMC_AXI_NOC0_wready")
{

  // initialize pins
  mp_impl->pl0_ref_clk(pl0_ref_clk);
  mp_impl->pl0_resetn(pl0_resetn);
  mp_impl->fpd_axi_noc0_clk(fpd_axi_noc0_clk);
  mp_impl->fpd_axi_noc1_clk(fpd_axi_noc1_clk);
  mp_impl->fpd_axi_noc2_clk(fpd_axi_noc2_clk);
  mp_impl->fpd_axi_noc3_clk(fpd_axi_noc3_clk);
  mp_impl->fpd_axi_noc4_clk(fpd_axi_noc4_clk);
  mp_impl->fpd_axi_noc5_clk(fpd_axi_noc5_clk);
  mp_impl->fpd_axi_noc6_clk(fpd_axi_noc6_clk);
  mp_impl->fpd_axi_noc7_clk(fpd_axi_noc7_clk);
  mp_impl->lpd_axi_noc0_clk(lpd_axi_noc0_clk);
  mp_impl->pmc_axi_noc0_clk(pmc_axi_noc0_clk);

  // initialize transactors
  mp_FPD_AXI_NOC0_transactor = NULL;
  mp_FPD_AXI_NOC1_transactor = NULL;
  mp_FPD_AXI_NOC2_transactor = NULL;
  mp_FPD_AXI_NOC3_transactor = NULL;
  mp_FPD_AXI_NOC4_transactor = NULL;
  mp_FPD_AXI_NOC5_transactor = NULL;
  mp_FPD_AXI_NOC6_transactor = NULL;
  mp_FPD_AXI_NOC7_transactor = NULL;
  mp_LPD_AXI_NOC0_transactor = NULL;
  mp_PMC_AXI_NOC0_transactor = NULL;

  // initialize socket stubs

}

void top_led_ps_wizard_0_1::before_end_of_elaboration()
{
  // configure 'FPD_AXI_NOC0' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC0_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC0' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC0_transactor_param_props;
    FPD_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc0_clk");
    FPD_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_FPD_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC0_transactor", FPD_AXI_NOC0_transactor_param_props);

    // FPD_AXI_NOC0' transactor ports

    mp_FPD_AXI_NOC0_transactor->AWID(FPD_AXI_NOC0_awid);
    mp_FPD_AXI_NOC0_transactor->AWADDR(FPD_AXI_NOC0_awaddr);
    mp_FPD_AXI_NOC0_transactor->AWLEN(FPD_AXI_NOC0_awlen);
    mp_FPD_AXI_NOC0_transactor->AWSIZE(FPD_AXI_NOC0_awsize);
    mp_FPD_AXI_NOC0_transactor->AWBURST(FPD_AXI_NOC0_awburst);
    mp_FPD_AXI_NOC0_transactor->AWLOCK(FPD_AXI_NOC0_awlock);
    mp_FPD_AXI_NOC0_transactor->AWCACHE(FPD_AXI_NOC0_awcache);
    mp_FPD_AXI_NOC0_transactor->AWPROT(FPD_AXI_NOC0_awprot);
    mp_FPD_AXI_NOC0_transactor->AWVALID(FPD_AXI_NOC0_awvalid);
    mp_FPD_AXI_NOC0_transactor->AWUSER(FPD_AXI_NOC0_awuser);
    mp_FPD_AXI_NOC0_transactor->AWREADY(FPD_AXI_NOC0_awready);
    mp_FPD_AXI_NOC0_transactor->WDATA(FPD_AXI_NOC0_wdata);
    mp_FPD_AXI_NOC0_transactor->WSTRB(FPD_AXI_NOC0_wstrb);
    mp_FPD_AXI_NOC0_transactor->WUSER(FPD_AXI_NOC0_wuser);
    mp_FPD_AXI_NOC0_transactor->WLAST(FPD_AXI_NOC0_wlast);
    mp_FPD_AXI_NOC0_transactor->WVALID(FPD_AXI_NOC0_wvalid);
    mp_FPD_AXI_NOC0_transactor->WREADY(FPD_AXI_NOC0_wready);
    mp_FPD_AXI_NOC0_transactor->BID(FPD_AXI_NOC0_bid);
    mp_FPD_AXI_NOC0_transactor->BRESP(FPD_AXI_NOC0_bresp);
    mp_FPD_AXI_NOC0_transactor->BVALID(FPD_AXI_NOC0_bvalid);
    mp_FPD_AXI_NOC0_transactor->BREADY(FPD_AXI_NOC0_bready);
    mp_FPD_AXI_NOC0_transactor->ARID(FPD_AXI_NOC0_arid);
    mp_FPD_AXI_NOC0_transactor->ARADDR(FPD_AXI_NOC0_araddr);
    mp_FPD_AXI_NOC0_transactor->ARLEN(FPD_AXI_NOC0_arlen);
    mp_FPD_AXI_NOC0_transactor->ARSIZE(FPD_AXI_NOC0_arsize);
    mp_FPD_AXI_NOC0_transactor->ARBURST(FPD_AXI_NOC0_arburst);
    mp_FPD_AXI_NOC0_transactor->ARLOCK(FPD_AXI_NOC0_arlock);
    mp_FPD_AXI_NOC0_transactor->ARCACHE(FPD_AXI_NOC0_arcache);
    mp_FPD_AXI_NOC0_transactor->ARPROT(FPD_AXI_NOC0_arprot);
    mp_FPD_AXI_NOC0_transactor->ARVALID(FPD_AXI_NOC0_arvalid);
    mp_FPD_AXI_NOC0_transactor->ARUSER(FPD_AXI_NOC0_aruser);
    mp_FPD_AXI_NOC0_transactor->ARREADY(FPD_AXI_NOC0_arready);
    mp_FPD_AXI_NOC0_transactor->RID(FPD_AXI_NOC0_rid);
    mp_FPD_AXI_NOC0_transactor->RDATA(FPD_AXI_NOC0_rdata);
    mp_FPD_AXI_NOC0_transactor->RRESP(FPD_AXI_NOC0_rresp);
    mp_FPD_AXI_NOC0_transactor->RLAST(FPD_AXI_NOC0_rlast);
    mp_FPD_AXI_NOC0_transactor->RVALID(FPD_AXI_NOC0_rvalid);
    mp_FPD_AXI_NOC0_transactor->RREADY(FPD_AXI_NOC0_rready);
    mp_FPD_AXI_NOC0_transactor->AWQOS(FPD_AXI_NOC0_awqos);
    mp_FPD_AXI_NOC0_transactor->ARQOS(FPD_AXI_NOC0_arqos);
    mp_FPD_AXI_NOC0_transactor->CLK(fpd_axi_noc0_clk);
    mp_FPD_AXI_NOC0_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC0' transactor sockets

    mp_impl->FPD_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC0_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC0_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC1' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC1_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC1' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC1_transactor_param_props;
    FPD_AXI_NOC1_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC1_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC1_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC1_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC1_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC1_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC1_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc1_clk");
    FPD_AXI_NOC1_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC1_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC1_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC1_transactor_param_props.addString("INDEX", "1");

    mp_FPD_AXI_NOC1_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC1_transactor", FPD_AXI_NOC1_transactor_param_props);

    // FPD_AXI_NOC1' transactor ports

    mp_FPD_AXI_NOC1_transactor->AWID(FPD_AXI_NOC1_awid);
    mp_FPD_AXI_NOC1_transactor->AWADDR(FPD_AXI_NOC1_awaddr);
    mp_FPD_AXI_NOC1_transactor->AWLEN(FPD_AXI_NOC1_awlen);
    mp_FPD_AXI_NOC1_transactor->AWSIZE(FPD_AXI_NOC1_awsize);
    mp_FPD_AXI_NOC1_transactor->AWBURST(FPD_AXI_NOC1_awburst);
    mp_FPD_AXI_NOC1_transactor->AWLOCK(FPD_AXI_NOC1_awlock);
    mp_FPD_AXI_NOC1_transactor->AWCACHE(FPD_AXI_NOC1_awcache);
    mp_FPD_AXI_NOC1_transactor->AWPROT(FPD_AXI_NOC1_awprot);
    mp_FPD_AXI_NOC1_transactor->AWVALID(FPD_AXI_NOC1_awvalid);
    mp_FPD_AXI_NOC1_transactor->AWUSER(FPD_AXI_NOC1_awuser);
    mp_FPD_AXI_NOC1_transactor->AWREADY(FPD_AXI_NOC1_awready);
    mp_FPD_AXI_NOC1_transactor->WDATA(FPD_AXI_NOC1_wdata);
    mp_FPD_AXI_NOC1_transactor->WSTRB(FPD_AXI_NOC1_wstrb);
    mp_FPD_AXI_NOC1_transactor->WUSER(FPD_AXI_NOC1_wuser);
    mp_FPD_AXI_NOC1_transactor->WLAST(FPD_AXI_NOC1_wlast);
    mp_FPD_AXI_NOC1_transactor->WVALID(FPD_AXI_NOC1_wvalid);
    mp_FPD_AXI_NOC1_transactor->WREADY(FPD_AXI_NOC1_wready);
    mp_FPD_AXI_NOC1_transactor->BID(FPD_AXI_NOC1_bid);
    mp_FPD_AXI_NOC1_transactor->BRESP(FPD_AXI_NOC1_bresp);
    mp_FPD_AXI_NOC1_transactor->BVALID(FPD_AXI_NOC1_bvalid);
    mp_FPD_AXI_NOC1_transactor->BREADY(FPD_AXI_NOC1_bready);
    mp_FPD_AXI_NOC1_transactor->ARID(FPD_AXI_NOC1_arid);
    mp_FPD_AXI_NOC1_transactor->ARADDR(FPD_AXI_NOC1_araddr);
    mp_FPD_AXI_NOC1_transactor->ARLEN(FPD_AXI_NOC1_arlen);
    mp_FPD_AXI_NOC1_transactor->ARSIZE(FPD_AXI_NOC1_arsize);
    mp_FPD_AXI_NOC1_transactor->ARBURST(FPD_AXI_NOC1_arburst);
    mp_FPD_AXI_NOC1_transactor->ARLOCK(FPD_AXI_NOC1_arlock);
    mp_FPD_AXI_NOC1_transactor->ARCACHE(FPD_AXI_NOC1_arcache);
    mp_FPD_AXI_NOC1_transactor->ARPROT(FPD_AXI_NOC1_arprot);
    mp_FPD_AXI_NOC1_transactor->ARVALID(FPD_AXI_NOC1_arvalid);
    mp_FPD_AXI_NOC1_transactor->ARUSER(FPD_AXI_NOC1_aruser);
    mp_FPD_AXI_NOC1_transactor->ARREADY(FPD_AXI_NOC1_arready);
    mp_FPD_AXI_NOC1_transactor->RID(FPD_AXI_NOC1_rid);
    mp_FPD_AXI_NOC1_transactor->RDATA(FPD_AXI_NOC1_rdata);
    mp_FPD_AXI_NOC1_transactor->RRESP(FPD_AXI_NOC1_rresp);
    mp_FPD_AXI_NOC1_transactor->RLAST(FPD_AXI_NOC1_rlast);
    mp_FPD_AXI_NOC1_transactor->RVALID(FPD_AXI_NOC1_rvalid);
    mp_FPD_AXI_NOC1_transactor->RREADY(FPD_AXI_NOC1_rready);
    mp_FPD_AXI_NOC1_transactor->AWQOS(FPD_AXI_NOC1_awqos);
    mp_FPD_AXI_NOC1_transactor->ARQOS(FPD_AXI_NOC1_arqos);
    mp_FPD_AXI_NOC1_transactor->CLK(fpd_axi_noc1_clk);
    mp_FPD_AXI_NOC1_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC1' transactor sockets

    mp_impl->FPD_AXI_NOC1_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC1_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC1_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC1_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC2' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC2_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC2' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC2_transactor_param_props;
    FPD_AXI_NOC2_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC2_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC2_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC2_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC2_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC2_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC2_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc2_clk");
    FPD_AXI_NOC2_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC2_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC2_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC2_transactor_param_props.addString("INDEX", "2");

    mp_FPD_AXI_NOC2_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC2_transactor", FPD_AXI_NOC2_transactor_param_props);

    // FPD_AXI_NOC2' transactor ports

    mp_FPD_AXI_NOC2_transactor->AWID(FPD_AXI_NOC2_awid);
    mp_FPD_AXI_NOC2_transactor->AWADDR(FPD_AXI_NOC2_awaddr);
    mp_FPD_AXI_NOC2_transactor->AWLEN(FPD_AXI_NOC2_awlen);
    mp_FPD_AXI_NOC2_transactor->AWSIZE(FPD_AXI_NOC2_awsize);
    mp_FPD_AXI_NOC2_transactor->AWBURST(FPD_AXI_NOC2_awburst);
    mp_FPD_AXI_NOC2_transactor->AWLOCK(FPD_AXI_NOC2_awlock);
    mp_FPD_AXI_NOC2_transactor->AWCACHE(FPD_AXI_NOC2_awcache);
    mp_FPD_AXI_NOC2_transactor->AWPROT(FPD_AXI_NOC2_awprot);
    mp_FPD_AXI_NOC2_transactor->AWVALID(FPD_AXI_NOC2_awvalid);
    mp_FPD_AXI_NOC2_transactor->AWUSER(FPD_AXI_NOC2_awuser);
    mp_FPD_AXI_NOC2_transactor->AWREADY(FPD_AXI_NOC2_awready);
    mp_FPD_AXI_NOC2_transactor->WDATA(FPD_AXI_NOC2_wdata);
    mp_FPD_AXI_NOC2_transactor->WSTRB(FPD_AXI_NOC2_wstrb);
    mp_FPD_AXI_NOC2_transactor->WUSER(FPD_AXI_NOC2_wuser);
    mp_FPD_AXI_NOC2_transactor->WLAST(FPD_AXI_NOC2_wlast);
    mp_FPD_AXI_NOC2_transactor->WVALID(FPD_AXI_NOC2_wvalid);
    mp_FPD_AXI_NOC2_transactor->WREADY(FPD_AXI_NOC2_wready);
    mp_FPD_AXI_NOC2_transactor->BID(FPD_AXI_NOC2_bid);
    mp_FPD_AXI_NOC2_transactor->BRESP(FPD_AXI_NOC2_bresp);
    mp_FPD_AXI_NOC2_transactor->BVALID(FPD_AXI_NOC2_bvalid);
    mp_FPD_AXI_NOC2_transactor->BREADY(FPD_AXI_NOC2_bready);
    mp_FPD_AXI_NOC2_transactor->ARID(FPD_AXI_NOC2_arid);
    mp_FPD_AXI_NOC2_transactor->ARADDR(FPD_AXI_NOC2_araddr);
    mp_FPD_AXI_NOC2_transactor->ARLEN(FPD_AXI_NOC2_arlen);
    mp_FPD_AXI_NOC2_transactor->ARSIZE(FPD_AXI_NOC2_arsize);
    mp_FPD_AXI_NOC2_transactor->ARBURST(FPD_AXI_NOC2_arburst);
    mp_FPD_AXI_NOC2_transactor->ARLOCK(FPD_AXI_NOC2_arlock);
    mp_FPD_AXI_NOC2_transactor->ARCACHE(FPD_AXI_NOC2_arcache);
    mp_FPD_AXI_NOC2_transactor->ARPROT(FPD_AXI_NOC2_arprot);
    mp_FPD_AXI_NOC2_transactor->ARVALID(FPD_AXI_NOC2_arvalid);
    mp_FPD_AXI_NOC2_transactor->ARUSER(FPD_AXI_NOC2_aruser);
    mp_FPD_AXI_NOC2_transactor->ARREADY(FPD_AXI_NOC2_arready);
    mp_FPD_AXI_NOC2_transactor->RID(FPD_AXI_NOC2_rid);
    mp_FPD_AXI_NOC2_transactor->RDATA(FPD_AXI_NOC2_rdata);
    mp_FPD_AXI_NOC2_transactor->RRESP(FPD_AXI_NOC2_rresp);
    mp_FPD_AXI_NOC2_transactor->RLAST(FPD_AXI_NOC2_rlast);
    mp_FPD_AXI_NOC2_transactor->RVALID(FPD_AXI_NOC2_rvalid);
    mp_FPD_AXI_NOC2_transactor->RREADY(FPD_AXI_NOC2_rready);
    mp_FPD_AXI_NOC2_transactor->AWQOS(FPD_AXI_NOC2_awqos);
    mp_FPD_AXI_NOC2_transactor->ARQOS(FPD_AXI_NOC2_arqos);
    mp_FPD_AXI_NOC2_transactor->CLK(fpd_axi_noc2_clk);
    mp_FPD_AXI_NOC2_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC2' transactor sockets

    mp_impl->FPD_AXI_NOC2_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC2_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC2_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC2_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC3' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC3_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC3' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC3_transactor_param_props;
    FPD_AXI_NOC3_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC3_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC3_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC3_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC3_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC3_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC3_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc3_clk");
    FPD_AXI_NOC3_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC3_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC3_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC3_transactor_param_props.addString("INDEX", "3");

    mp_FPD_AXI_NOC3_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC3_transactor", FPD_AXI_NOC3_transactor_param_props);

    // FPD_AXI_NOC3' transactor ports

    mp_FPD_AXI_NOC3_transactor->AWID(FPD_AXI_NOC3_awid);
    mp_FPD_AXI_NOC3_transactor->AWADDR(FPD_AXI_NOC3_awaddr);
    mp_FPD_AXI_NOC3_transactor->AWLEN(FPD_AXI_NOC3_awlen);
    mp_FPD_AXI_NOC3_transactor->AWSIZE(FPD_AXI_NOC3_awsize);
    mp_FPD_AXI_NOC3_transactor->AWBURST(FPD_AXI_NOC3_awburst);
    mp_FPD_AXI_NOC3_transactor->AWLOCK(FPD_AXI_NOC3_awlock);
    mp_FPD_AXI_NOC3_transactor->AWCACHE(FPD_AXI_NOC3_awcache);
    mp_FPD_AXI_NOC3_transactor->AWPROT(FPD_AXI_NOC3_awprot);
    mp_FPD_AXI_NOC3_transactor->AWVALID(FPD_AXI_NOC3_awvalid);
    mp_FPD_AXI_NOC3_transactor->AWUSER(FPD_AXI_NOC3_awuser);
    mp_FPD_AXI_NOC3_transactor->AWREADY(FPD_AXI_NOC3_awready);
    mp_FPD_AXI_NOC3_transactor->WDATA(FPD_AXI_NOC3_wdata);
    mp_FPD_AXI_NOC3_transactor->WSTRB(FPD_AXI_NOC3_wstrb);
    mp_FPD_AXI_NOC3_transactor->WUSER(FPD_AXI_NOC3_wuser);
    mp_FPD_AXI_NOC3_transactor->WLAST(FPD_AXI_NOC3_wlast);
    mp_FPD_AXI_NOC3_transactor->WVALID(FPD_AXI_NOC3_wvalid);
    mp_FPD_AXI_NOC3_transactor->WREADY(FPD_AXI_NOC3_wready);
    mp_FPD_AXI_NOC3_transactor->BID(FPD_AXI_NOC3_bid);
    mp_FPD_AXI_NOC3_transactor->BRESP(FPD_AXI_NOC3_bresp);
    mp_FPD_AXI_NOC3_transactor->BVALID(FPD_AXI_NOC3_bvalid);
    mp_FPD_AXI_NOC3_transactor->BREADY(FPD_AXI_NOC3_bready);
    mp_FPD_AXI_NOC3_transactor->ARID(FPD_AXI_NOC3_arid);
    mp_FPD_AXI_NOC3_transactor->ARADDR(FPD_AXI_NOC3_araddr);
    mp_FPD_AXI_NOC3_transactor->ARLEN(FPD_AXI_NOC3_arlen);
    mp_FPD_AXI_NOC3_transactor->ARSIZE(FPD_AXI_NOC3_arsize);
    mp_FPD_AXI_NOC3_transactor->ARBURST(FPD_AXI_NOC3_arburst);
    mp_FPD_AXI_NOC3_transactor->ARLOCK(FPD_AXI_NOC3_arlock);
    mp_FPD_AXI_NOC3_transactor->ARCACHE(FPD_AXI_NOC3_arcache);
    mp_FPD_AXI_NOC3_transactor->ARPROT(FPD_AXI_NOC3_arprot);
    mp_FPD_AXI_NOC3_transactor->ARVALID(FPD_AXI_NOC3_arvalid);
    mp_FPD_AXI_NOC3_transactor->ARUSER(FPD_AXI_NOC3_aruser);
    mp_FPD_AXI_NOC3_transactor->ARREADY(FPD_AXI_NOC3_arready);
    mp_FPD_AXI_NOC3_transactor->RID(FPD_AXI_NOC3_rid);
    mp_FPD_AXI_NOC3_transactor->RDATA(FPD_AXI_NOC3_rdata);
    mp_FPD_AXI_NOC3_transactor->RRESP(FPD_AXI_NOC3_rresp);
    mp_FPD_AXI_NOC3_transactor->RLAST(FPD_AXI_NOC3_rlast);
    mp_FPD_AXI_NOC3_transactor->RVALID(FPD_AXI_NOC3_rvalid);
    mp_FPD_AXI_NOC3_transactor->RREADY(FPD_AXI_NOC3_rready);
    mp_FPD_AXI_NOC3_transactor->AWQOS(FPD_AXI_NOC3_awqos);
    mp_FPD_AXI_NOC3_transactor->ARQOS(FPD_AXI_NOC3_arqos);
    mp_FPD_AXI_NOC3_transactor->CLK(fpd_axi_noc3_clk);
    mp_FPD_AXI_NOC3_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC3' transactor sockets

    mp_impl->FPD_AXI_NOC3_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC3_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC3_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC3_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC4' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC4_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC4' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC4_transactor_param_props;
    FPD_AXI_NOC4_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC4_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC4_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC4_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC4_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC4_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC4_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc4_clk");
    FPD_AXI_NOC4_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC4_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC4_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC4_transactor_param_props.addString("INDEX", "4");

    mp_FPD_AXI_NOC4_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC4_transactor", FPD_AXI_NOC4_transactor_param_props);

    // FPD_AXI_NOC4' transactor ports

    mp_FPD_AXI_NOC4_transactor->AWID(FPD_AXI_NOC4_awid);
    mp_FPD_AXI_NOC4_transactor->AWADDR(FPD_AXI_NOC4_awaddr);
    mp_FPD_AXI_NOC4_transactor->AWLEN(FPD_AXI_NOC4_awlen);
    mp_FPD_AXI_NOC4_transactor->AWSIZE(FPD_AXI_NOC4_awsize);
    mp_FPD_AXI_NOC4_transactor->AWBURST(FPD_AXI_NOC4_awburst);
    mp_FPD_AXI_NOC4_transactor->AWLOCK(FPD_AXI_NOC4_awlock);
    mp_FPD_AXI_NOC4_transactor->AWCACHE(FPD_AXI_NOC4_awcache);
    mp_FPD_AXI_NOC4_transactor->AWPROT(FPD_AXI_NOC4_awprot);
    mp_FPD_AXI_NOC4_transactor->AWVALID(FPD_AXI_NOC4_awvalid);
    mp_FPD_AXI_NOC4_transactor->AWUSER(FPD_AXI_NOC4_awuser);
    mp_FPD_AXI_NOC4_transactor->AWREADY(FPD_AXI_NOC4_awready);
    mp_FPD_AXI_NOC4_transactor->WDATA(FPD_AXI_NOC4_wdata);
    mp_FPD_AXI_NOC4_transactor->WSTRB(FPD_AXI_NOC4_wstrb);
    mp_FPD_AXI_NOC4_transactor->WUSER(FPD_AXI_NOC4_wuser);
    mp_FPD_AXI_NOC4_transactor->WLAST(FPD_AXI_NOC4_wlast);
    mp_FPD_AXI_NOC4_transactor->WVALID(FPD_AXI_NOC4_wvalid);
    mp_FPD_AXI_NOC4_transactor->WREADY(FPD_AXI_NOC4_wready);
    mp_FPD_AXI_NOC4_transactor->BID(FPD_AXI_NOC4_bid);
    mp_FPD_AXI_NOC4_transactor->BRESP(FPD_AXI_NOC4_bresp);
    mp_FPD_AXI_NOC4_transactor->BVALID(FPD_AXI_NOC4_bvalid);
    mp_FPD_AXI_NOC4_transactor->BREADY(FPD_AXI_NOC4_bready);
    mp_FPD_AXI_NOC4_transactor->ARID(FPD_AXI_NOC4_arid);
    mp_FPD_AXI_NOC4_transactor->ARADDR(FPD_AXI_NOC4_araddr);
    mp_FPD_AXI_NOC4_transactor->ARLEN(FPD_AXI_NOC4_arlen);
    mp_FPD_AXI_NOC4_transactor->ARSIZE(FPD_AXI_NOC4_arsize);
    mp_FPD_AXI_NOC4_transactor->ARBURST(FPD_AXI_NOC4_arburst);
    mp_FPD_AXI_NOC4_transactor->ARLOCK(FPD_AXI_NOC4_arlock);
    mp_FPD_AXI_NOC4_transactor->ARCACHE(FPD_AXI_NOC4_arcache);
    mp_FPD_AXI_NOC4_transactor->ARPROT(FPD_AXI_NOC4_arprot);
    mp_FPD_AXI_NOC4_transactor->ARVALID(FPD_AXI_NOC4_arvalid);
    mp_FPD_AXI_NOC4_transactor->ARUSER(FPD_AXI_NOC4_aruser);
    mp_FPD_AXI_NOC4_transactor->ARREADY(FPD_AXI_NOC4_arready);
    mp_FPD_AXI_NOC4_transactor->RID(FPD_AXI_NOC4_rid);
    mp_FPD_AXI_NOC4_transactor->RDATA(FPD_AXI_NOC4_rdata);
    mp_FPD_AXI_NOC4_transactor->RRESP(FPD_AXI_NOC4_rresp);
    mp_FPD_AXI_NOC4_transactor->RLAST(FPD_AXI_NOC4_rlast);
    mp_FPD_AXI_NOC4_transactor->RVALID(FPD_AXI_NOC4_rvalid);
    mp_FPD_AXI_NOC4_transactor->RREADY(FPD_AXI_NOC4_rready);
    mp_FPD_AXI_NOC4_transactor->AWQOS(FPD_AXI_NOC4_awqos);
    mp_FPD_AXI_NOC4_transactor->ARQOS(FPD_AXI_NOC4_arqos);
    mp_FPD_AXI_NOC4_transactor->CLK(fpd_axi_noc4_clk);
    mp_FPD_AXI_NOC4_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC4' transactor sockets

    mp_impl->FPD_AXI_NOC4_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC4_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC4_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC4_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC5' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC5_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC5' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC5_transactor_param_props;
    FPD_AXI_NOC5_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC5_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC5_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC5_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC5_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC5_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC5_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc5_clk");
    FPD_AXI_NOC5_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC5_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC5_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC5_transactor_param_props.addString("INDEX", "5");

    mp_FPD_AXI_NOC5_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC5_transactor", FPD_AXI_NOC5_transactor_param_props);

    // FPD_AXI_NOC5' transactor ports

    mp_FPD_AXI_NOC5_transactor->AWID(FPD_AXI_NOC5_awid);
    mp_FPD_AXI_NOC5_transactor->AWADDR(FPD_AXI_NOC5_awaddr);
    mp_FPD_AXI_NOC5_transactor->AWLEN(FPD_AXI_NOC5_awlen);
    mp_FPD_AXI_NOC5_transactor->AWSIZE(FPD_AXI_NOC5_awsize);
    mp_FPD_AXI_NOC5_transactor->AWBURST(FPD_AXI_NOC5_awburst);
    mp_FPD_AXI_NOC5_transactor->AWLOCK(FPD_AXI_NOC5_awlock);
    mp_FPD_AXI_NOC5_transactor->AWCACHE(FPD_AXI_NOC5_awcache);
    mp_FPD_AXI_NOC5_transactor->AWPROT(FPD_AXI_NOC5_awprot);
    mp_FPD_AXI_NOC5_transactor->AWVALID(FPD_AXI_NOC5_awvalid);
    mp_FPD_AXI_NOC5_transactor->AWUSER(FPD_AXI_NOC5_awuser);
    mp_FPD_AXI_NOC5_transactor->AWREADY(FPD_AXI_NOC5_awready);
    mp_FPD_AXI_NOC5_transactor->WDATA(FPD_AXI_NOC5_wdata);
    mp_FPD_AXI_NOC5_transactor->WSTRB(FPD_AXI_NOC5_wstrb);
    mp_FPD_AXI_NOC5_transactor->WUSER(FPD_AXI_NOC5_wuser);
    mp_FPD_AXI_NOC5_transactor->WLAST(FPD_AXI_NOC5_wlast);
    mp_FPD_AXI_NOC5_transactor->WVALID(FPD_AXI_NOC5_wvalid);
    mp_FPD_AXI_NOC5_transactor->WREADY(FPD_AXI_NOC5_wready);
    mp_FPD_AXI_NOC5_transactor->BID(FPD_AXI_NOC5_bid);
    mp_FPD_AXI_NOC5_transactor->BRESP(FPD_AXI_NOC5_bresp);
    mp_FPD_AXI_NOC5_transactor->BVALID(FPD_AXI_NOC5_bvalid);
    mp_FPD_AXI_NOC5_transactor->BREADY(FPD_AXI_NOC5_bready);
    mp_FPD_AXI_NOC5_transactor->ARID(FPD_AXI_NOC5_arid);
    mp_FPD_AXI_NOC5_transactor->ARADDR(FPD_AXI_NOC5_araddr);
    mp_FPD_AXI_NOC5_transactor->ARLEN(FPD_AXI_NOC5_arlen);
    mp_FPD_AXI_NOC5_transactor->ARSIZE(FPD_AXI_NOC5_arsize);
    mp_FPD_AXI_NOC5_transactor->ARBURST(FPD_AXI_NOC5_arburst);
    mp_FPD_AXI_NOC5_transactor->ARLOCK(FPD_AXI_NOC5_arlock);
    mp_FPD_AXI_NOC5_transactor->ARCACHE(FPD_AXI_NOC5_arcache);
    mp_FPD_AXI_NOC5_transactor->ARPROT(FPD_AXI_NOC5_arprot);
    mp_FPD_AXI_NOC5_transactor->ARVALID(FPD_AXI_NOC5_arvalid);
    mp_FPD_AXI_NOC5_transactor->ARUSER(FPD_AXI_NOC5_aruser);
    mp_FPD_AXI_NOC5_transactor->ARREADY(FPD_AXI_NOC5_arready);
    mp_FPD_AXI_NOC5_transactor->RID(FPD_AXI_NOC5_rid);
    mp_FPD_AXI_NOC5_transactor->RDATA(FPD_AXI_NOC5_rdata);
    mp_FPD_AXI_NOC5_transactor->RRESP(FPD_AXI_NOC5_rresp);
    mp_FPD_AXI_NOC5_transactor->RLAST(FPD_AXI_NOC5_rlast);
    mp_FPD_AXI_NOC5_transactor->RVALID(FPD_AXI_NOC5_rvalid);
    mp_FPD_AXI_NOC5_transactor->RREADY(FPD_AXI_NOC5_rready);
    mp_FPD_AXI_NOC5_transactor->AWQOS(FPD_AXI_NOC5_awqos);
    mp_FPD_AXI_NOC5_transactor->ARQOS(FPD_AXI_NOC5_arqos);
    mp_FPD_AXI_NOC5_transactor->CLK(fpd_axi_noc5_clk);
    mp_FPD_AXI_NOC5_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC5' transactor sockets

    mp_impl->FPD_AXI_NOC5_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC5_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC5_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC5_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC6' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC6_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC6' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC6_transactor_param_props;
    FPD_AXI_NOC6_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC6_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC6_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC6_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC6_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC6_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC6_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc6_clk");
    FPD_AXI_NOC6_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC6_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC6_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC6_transactor_param_props.addString("INDEX", "6");

    mp_FPD_AXI_NOC6_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC6_transactor", FPD_AXI_NOC6_transactor_param_props);

    // FPD_AXI_NOC6' transactor ports

    mp_FPD_AXI_NOC6_transactor->AWID(FPD_AXI_NOC6_awid);
    mp_FPD_AXI_NOC6_transactor->AWADDR(FPD_AXI_NOC6_awaddr);
    mp_FPD_AXI_NOC6_transactor->AWLEN(FPD_AXI_NOC6_awlen);
    mp_FPD_AXI_NOC6_transactor->AWSIZE(FPD_AXI_NOC6_awsize);
    mp_FPD_AXI_NOC6_transactor->AWBURST(FPD_AXI_NOC6_awburst);
    mp_FPD_AXI_NOC6_transactor->AWLOCK(FPD_AXI_NOC6_awlock);
    mp_FPD_AXI_NOC6_transactor->AWCACHE(FPD_AXI_NOC6_awcache);
    mp_FPD_AXI_NOC6_transactor->AWPROT(FPD_AXI_NOC6_awprot);
    mp_FPD_AXI_NOC6_transactor->AWVALID(FPD_AXI_NOC6_awvalid);
    mp_FPD_AXI_NOC6_transactor->AWUSER(FPD_AXI_NOC6_awuser);
    mp_FPD_AXI_NOC6_transactor->AWREADY(FPD_AXI_NOC6_awready);
    mp_FPD_AXI_NOC6_transactor->WDATA(FPD_AXI_NOC6_wdata);
    mp_FPD_AXI_NOC6_transactor->WSTRB(FPD_AXI_NOC6_wstrb);
    mp_FPD_AXI_NOC6_transactor->WUSER(FPD_AXI_NOC6_wuser);
    mp_FPD_AXI_NOC6_transactor->WLAST(FPD_AXI_NOC6_wlast);
    mp_FPD_AXI_NOC6_transactor->WVALID(FPD_AXI_NOC6_wvalid);
    mp_FPD_AXI_NOC6_transactor->WREADY(FPD_AXI_NOC6_wready);
    mp_FPD_AXI_NOC6_transactor->BID(FPD_AXI_NOC6_bid);
    mp_FPD_AXI_NOC6_transactor->BRESP(FPD_AXI_NOC6_bresp);
    mp_FPD_AXI_NOC6_transactor->BVALID(FPD_AXI_NOC6_bvalid);
    mp_FPD_AXI_NOC6_transactor->BREADY(FPD_AXI_NOC6_bready);
    mp_FPD_AXI_NOC6_transactor->ARID(FPD_AXI_NOC6_arid);
    mp_FPD_AXI_NOC6_transactor->ARADDR(FPD_AXI_NOC6_araddr);
    mp_FPD_AXI_NOC6_transactor->ARLEN(FPD_AXI_NOC6_arlen);
    mp_FPD_AXI_NOC6_transactor->ARSIZE(FPD_AXI_NOC6_arsize);
    mp_FPD_AXI_NOC6_transactor->ARBURST(FPD_AXI_NOC6_arburst);
    mp_FPD_AXI_NOC6_transactor->ARLOCK(FPD_AXI_NOC6_arlock);
    mp_FPD_AXI_NOC6_transactor->ARCACHE(FPD_AXI_NOC6_arcache);
    mp_FPD_AXI_NOC6_transactor->ARPROT(FPD_AXI_NOC6_arprot);
    mp_FPD_AXI_NOC6_transactor->ARVALID(FPD_AXI_NOC6_arvalid);
    mp_FPD_AXI_NOC6_transactor->ARUSER(FPD_AXI_NOC6_aruser);
    mp_FPD_AXI_NOC6_transactor->ARREADY(FPD_AXI_NOC6_arready);
    mp_FPD_AXI_NOC6_transactor->RID(FPD_AXI_NOC6_rid);
    mp_FPD_AXI_NOC6_transactor->RDATA(FPD_AXI_NOC6_rdata);
    mp_FPD_AXI_NOC6_transactor->RRESP(FPD_AXI_NOC6_rresp);
    mp_FPD_AXI_NOC6_transactor->RLAST(FPD_AXI_NOC6_rlast);
    mp_FPD_AXI_NOC6_transactor->RVALID(FPD_AXI_NOC6_rvalid);
    mp_FPD_AXI_NOC6_transactor->RREADY(FPD_AXI_NOC6_rready);
    mp_FPD_AXI_NOC6_transactor->AWQOS(FPD_AXI_NOC6_awqos);
    mp_FPD_AXI_NOC6_transactor->ARQOS(FPD_AXI_NOC6_arqos);
    mp_FPD_AXI_NOC6_transactor->CLK(fpd_axi_noc6_clk);
    mp_FPD_AXI_NOC6_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC6' transactor sockets

    mp_impl->FPD_AXI_NOC6_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC6_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC6_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC6_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC7' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC7_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC7' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC7_transactor_param_props;
    FPD_AXI_NOC7_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC7_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC7_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC7_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC7_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC7_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC7_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc7_clk");
    FPD_AXI_NOC7_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC7_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC7_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC7_transactor_param_props.addString("INDEX", "7");

    mp_FPD_AXI_NOC7_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC7_transactor", FPD_AXI_NOC7_transactor_param_props);

    // FPD_AXI_NOC7' transactor ports

    mp_FPD_AXI_NOC7_transactor->AWID(FPD_AXI_NOC7_awid);
    mp_FPD_AXI_NOC7_transactor->AWADDR(FPD_AXI_NOC7_awaddr);
    mp_FPD_AXI_NOC7_transactor->AWLEN(FPD_AXI_NOC7_awlen);
    mp_FPD_AXI_NOC7_transactor->AWSIZE(FPD_AXI_NOC7_awsize);
    mp_FPD_AXI_NOC7_transactor->AWBURST(FPD_AXI_NOC7_awburst);
    mp_FPD_AXI_NOC7_transactor->AWLOCK(FPD_AXI_NOC7_awlock);
    mp_FPD_AXI_NOC7_transactor->AWCACHE(FPD_AXI_NOC7_awcache);
    mp_FPD_AXI_NOC7_transactor->AWPROT(FPD_AXI_NOC7_awprot);
    mp_FPD_AXI_NOC7_transactor->AWVALID(FPD_AXI_NOC7_awvalid);
    mp_FPD_AXI_NOC7_transactor->AWUSER(FPD_AXI_NOC7_awuser);
    mp_FPD_AXI_NOC7_transactor->AWREADY(FPD_AXI_NOC7_awready);
    mp_FPD_AXI_NOC7_transactor->WDATA(FPD_AXI_NOC7_wdata);
    mp_FPD_AXI_NOC7_transactor->WSTRB(FPD_AXI_NOC7_wstrb);
    mp_FPD_AXI_NOC7_transactor->WUSER(FPD_AXI_NOC7_wuser);
    mp_FPD_AXI_NOC7_transactor->WLAST(FPD_AXI_NOC7_wlast);
    mp_FPD_AXI_NOC7_transactor->WVALID(FPD_AXI_NOC7_wvalid);
    mp_FPD_AXI_NOC7_transactor->WREADY(FPD_AXI_NOC7_wready);
    mp_FPD_AXI_NOC7_transactor->BID(FPD_AXI_NOC7_bid);
    mp_FPD_AXI_NOC7_transactor->BRESP(FPD_AXI_NOC7_bresp);
    mp_FPD_AXI_NOC7_transactor->BVALID(FPD_AXI_NOC7_bvalid);
    mp_FPD_AXI_NOC7_transactor->BREADY(FPD_AXI_NOC7_bready);
    mp_FPD_AXI_NOC7_transactor->ARID(FPD_AXI_NOC7_arid);
    mp_FPD_AXI_NOC7_transactor->ARADDR(FPD_AXI_NOC7_araddr);
    mp_FPD_AXI_NOC7_transactor->ARLEN(FPD_AXI_NOC7_arlen);
    mp_FPD_AXI_NOC7_transactor->ARSIZE(FPD_AXI_NOC7_arsize);
    mp_FPD_AXI_NOC7_transactor->ARBURST(FPD_AXI_NOC7_arburst);
    mp_FPD_AXI_NOC7_transactor->ARLOCK(FPD_AXI_NOC7_arlock);
    mp_FPD_AXI_NOC7_transactor->ARCACHE(FPD_AXI_NOC7_arcache);
    mp_FPD_AXI_NOC7_transactor->ARPROT(FPD_AXI_NOC7_arprot);
    mp_FPD_AXI_NOC7_transactor->ARVALID(FPD_AXI_NOC7_arvalid);
    mp_FPD_AXI_NOC7_transactor->ARUSER(FPD_AXI_NOC7_aruser);
    mp_FPD_AXI_NOC7_transactor->ARREADY(FPD_AXI_NOC7_arready);
    mp_FPD_AXI_NOC7_transactor->RID(FPD_AXI_NOC7_rid);
    mp_FPD_AXI_NOC7_transactor->RDATA(FPD_AXI_NOC7_rdata);
    mp_FPD_AXI_NOC7_transactor->RRESP(FPD_AXI_NOC7_rresp);
    mp_FPD_AXI_NOC7_transactor->RLAST(FPD_AXI_NOC7_rlast);
    mp_FPD_AXI_NOC7_transactor->RVALID(FPD_AXI_NOC7_rvalid);
    mp_FPD_AXI_NOC7_transactor->RREADY(FPD_AXI_NOC7_rready);
    mp_FPD_AXI_NOC7_transactor->AWQOS(FPD_AXI_NOC7_awqos);
    mp_FPD_AXI_NOC7_transactor->ARQOS(FPD_AXI_NOC7_arqos);
    mp_FPD_AXI_NOC7_transactor->CLK(fpd_axi_noc7_clk);
    mp_FPD_AXI_NOC7_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC7' transactor sockets

    mp_impl->FPD_AXI_NOC7_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC7_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC7_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC7_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'LPD_AXI_NOC0' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "LPD_AXI_NOC0_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'LPD_AXI_NOC0' transactor parameters
    xsc::common_cpp::properties LPD_AXI_NOC0_transactor_param_props;
    LPD_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    LPD_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "874991272");
    LPD_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    LPD_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    LPD_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    LPD_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    LPD_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_lpd_axi_noc0_clk");
    LPD_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    LPD_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_rpu");
    LPD_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_RPU_TO_NOC_NMU");
    LPD_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_LPD_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,1,1,16,1>("LPD_AXI_NOC0_transactor", LPD_AXI_NOC0_transactor_param_props);

    // LPD_AXI_NOC0' transactor ports

    mp_LPD_AXI_NOC0_transactor->AWID(LPD_AXI_NOC0_awid);
    mp_LPD_AXI_NOC0_transactor->AWADDR(LPD_AXI_NOC0_awaddr);
    mp_LPD_AXI_NOC0_transactor->AWLEN(LPD_AXI_NOC0_awlen);
    mp_LPD_AXI_NOC0_transactor->AWSIZE(LPD_AXI_NOC0_awsize);
    mp_LPD_AXI_NOC0_transactor->AWBURST(LPD_AXI_NOC0_awburst);
    mp_LPD_AXI_NOC0_transactor->AWLOCK(LPD_AXI_NOC0_awlock);
    mp_LPD_AXI_NOC0_transactor->AWCACHE(LPD_AXI_NOC0_awcache);
    mp_LPD_AXI_NOC0_transactor->AWPROT(LPD_AXI_NOC0_awprot);
    mp_LPD_AXI_NOC0_transactor->AWVALID(LPD_AXI_NOC0_awvalid);
    mp_LPD_AXI_NOC0_transactor->AWUSER(LPD_AXI_NOC0_awuser);
    mp_LPD_AXI_NOC0_transactor->AWREADY(LPD_AXI_NOC0_awready);
    mp_LPD_AXI_NOC0_transactor->WDATA(LPD_AXI_NOC0_wdata);
    mp_LPD_AXI_NOC0_transactor->WSTRB(LPD_AXI_NOC0_wstrb);
    mp_LPD_AXI_NOC0_transactor->WLAST(LPD_AXI_NOC0_wlast);
    mp_LPD_AXI_NOC0_transactor->WVALID(LPD_AXI_NOC0_wvalid);
    mp_LPD_AXI_NOC0_transactor->WREADY(LPD_AXI_NOC0_wready);
    mp_LPD_AXI_NOC0_transactor->BID(LPD_AXI_NOC0_bid);
    mp_LPD_AXI_NOC0_transactor->BRESP(LPD_AXI_NOC0_bresp);
    mp_LPD_AXI_NOC0_transactor->BVALID(LPD_AXI_NOC0_bvalid);
    mp_LPD_AXI_NOC0_transactor->BREADY(LPD_AXI_NOC0_bready);
    mp_LPD_AXI_NOC0_transactor->ARID(LPD_AXI_NOC0_arid);
    mp_LPD_AXI_NOC0_transactor->ARADDR(LPD_AXI_NOC0_araddr);
    mp_LPD_AXI_NOC0_transactor->ARLEN(LPD_AXI_NOC0_arlen);
    mp_LPD_AXI_NOC0_transactor->ARSIZE(LPD_AXI_NOC0_arsize);
    mp_LPD_AXI_NOC0_transactor->ARBURST(LPD_AXI_NOC0_arburst);
    mp_LPD_AXI_NOC0_transactor->ARLOCK(LPD_AXI_NOC0_arlock);
    mp_LPD_AXI_NOC0_transactor->ARCACHE(LPD_AXI_NOC0_arcache);
    mp_LPD_AXI_NOC0_transactor->ARPROT(LPD_AXI_NOC0_arprot);
    mp_LPD_AXI_NOC0_transactor->ARVALID(LPD_AXI_NOC0_arvalid);
    mp_LPD_AXI_NOC0_transactor->ARUSER(LPD_AXI_NOC0_aruser);
    mp_LPD_AXI_NOC0_transactor->ARREADY(LPD_AXI_NOC0_arready);
    mp_LPD_AXI_NOC0_transactor->RID(LPD_AXI_NOC0_rid);
    mp_LPD_AXI_NOC0_transactor->RDATA(LPD_AXI_NOC0_rdata);
    mp_LPD_AXI_NOC0_transactor->RRESP(LPD_AXI_NOC0_rresp);
    mp_LPD_AXI_NOC0_transactor->RLAST(LPD_AXI_NOC0_rlast);
    mp_LPD_AXI_NOC0_transactor->RVALID(LPD_AXI_NOC0_rvalid);
    mp_LPD_AXI_NOC0_transactor->RREADY(LPD_AXI_NOC0_rready);
    mp_LPD_AXI_NOC0_transactor->AWQOS(LPD_AXI_NOC0_awqos);
    mp_LPD_AXI_NOC0_transactor->ARQOS(LPD_AXI_NOC0_arqos);
    mp_LPD_AXI_NOC0_transactor->CLK(lpd_axi_noc0_clk);
    mp_LPD_AXI_NOC0_transactor->RST(pl0_resetn);

    // LPD_AXI_NOC0' transactor sockets

    mp_impl->LPD_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_LPD_AXI_NOC0_transactor->rd_socket));
    mp_impl->LPD_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_LPD_AXI_NOC0_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'PMC_AXI_NOC0' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "PMC_AXI_NOC0_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'PMC_AXI_NOC0' transactor parameters
    xsc::common_cpp::properties PMC_AXI_NOC0_transactor_param_props;
    PMC_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    PMC_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "460000000");
    PMC_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    PMC_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    PMC_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    PMC_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    PMC_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    PMC_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_pmc_axi_noc0_clk");
    PMC_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    PMC_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_pmc");
    PMC_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_PMC_TO_NOC_NMU");
    PMC_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_PMC_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,16,16,16>("PMC_AXI_NOC0_transactor", PMC_AXI_NOC0_transactor_param_props);

    // PMC_AXI_NOC0' transactor ports

    mp_PMC_AXI_NOC0_transactor->ARADDR(PMC_AXI_NOC0_araddr);
    mp_PMC_AXI_NOC0_transactor->ARBURST(PMC_AXI_NOC0_arburst);
    mp_PMC_AXI_NOC0_transactor->ARCACHE(PMC_AXI_NOC0_arcache);
    mp_PMC_AXI_NOC0_transactor->ARID(PMC_AXI_NOC0_arid);
    mp_PMC_AXI_NOC0_transactor->ARLEN(PMC_AXI_NOC0_arlen);
    mp_PMC_AXI_NOC0_transactor->ARLOCK(PMC_AXI_NOC0_arlock);
    mp_PMC_AXI_NOC0_transactor->ARPROT(PMC_AXI_NOC0_arprot);
    mp_PMC_AXI_NOC0_transactor->ARQOS(PMC_AXI_NOC0_arqos);
    mp_PMC_AXI_NOC0_transactor->ARREGION(PMC_AXI_NOC0_arregion);
    mp_PMC_AXI_NOC0_transactor->ARSIZE(PMC_AXI_NOC0_arsize);
    mp_PMC_AXI_NOC0_transactor->ARUSER(PMC_AXI_NOC0_aruser);
    mp_PMC_AXI_NOC0_transactor->ARVALID(PMC_AXI_NOC0_arvalid);
    mp_PMC_AXI_NOC0_transactor->AWADDR(PMC_AXI_NOC0_awaddr);
    mp_PMC_AXI_NOC0_transactor->AWBURST(PMC_AXI_NOC0_awburst);
    mp_PMC_AXI_NOC0_transactor->AWCACHE(PMC_AXI_NOC0_awcache);
    mp_PMC_AXI_NOC0_transactor->AWID(PMC_AXI_NOC0_awid);
    mp_PMC_AXI_NOC0_transactor->AWLEN(PMC_AXI_NOC0_awlen);
    mp_PMC_AXI_NOC0_transactor->AWLOCK(PMC_AXI_NOC0_awlock);
    mp_PMC_AXI_NOC0_transactor->AWPROT(PMC_AXI_NOC0_awprot);
    mp_PMC_AXI_NOC0_transactor->AWQOS(PMC_AXI_NOC0_awqos);
    mp_PMC_AXI_NOC0_transactor->AWREGION(PMC_AXI_NOC0_awregion);
    mp_PMC_AXI_NOC0_transactor->AWSIZE(PMC_AXI_NOC0_awsize);
    mp_PMC_AXI_NOC0_transactor->AWUSER(PMC_AXI_NOC0_awuser);
    mp_PMC_AXI_NOC0_transactor->AWVALID(PMC_AXI_NOC0_awvalid);
    mp_PMC_AXI_NOC0_transactor->BREADY(PMC_AXI_NOC0_bready);
    mp_PMC_AXI_NOC0_transactor->RREADY(PMC_AXI_NOC0_rready);
    mp_PMC_AXI_NOC0_transactor->WDATA(PMC_AXI_NOC0_wdata);
    mp_PMC_AXI_NOC0_transactor->WLAST(PMC_AXI_NOC0_wlast);
    mp_PMC_AXI_NOC0_transactor->WSTRB(PMC_AXI_NOC0_wstrb);
    mp_PMC_AXI_NOC0_transactor->WUSER(PMC_AXI_NOC0_wuser);
    mp_PMC_AXI_NOC0_transactor->WVALID(PMC_AXI_NOC0_wvalid);
    mp_PMC_AXI_NOC0_transactor->ARREADY(PMC_AXI_NOC0_arready);
    mp_PMC_AXI_NOC0_transactor->AWREADY(PMC_AXI_NOC0_awready);
    mp_PMC_AXI_NOC0_transactor->BID(PMC_AXI_NOC0_bid);
    mp_PMC_AXI_NOC0_transactor->BRESP(PMC_AXI_NOC0_bresp);
    mp_PMC_AXI_NOC0_transactor->BUSER(PMC_AXI_NOC0_buser);
    mp_PMC_AXI_NOC0_transactor->BVALID(PMC_AXI_NOC0_bvalid);
    mp_PMC_AXI_NOC0_transactor->RDATA(PMC_AXI_NOC0_rdata);
    mp_PMC_AXI_NOC0_transactor->RID(PMC_AXI_NOC0_rid);
    mp_PMC_AXI_NOC0_transactor->RLAST(PMC_AXI_NOC0_rlast);
    mp_PMC_AXI_NOC0_transactor->RRESP(PMC_AXI_NOC0_rresp);
    mp_PMC_AXI_NOC0_transactor->RUSER(PMC_AXI_NOC0_ruser);
    mp_PMC_AXI_NOC0_transactor->RVALID(PMC_AXI_NOC0_rvalid);
    mp_PMC_AXI_NOC0_transactor->WREADY(PMC_AXI_NOC0_wready);
    mp_PMC_AXI_NOC0_transactor->CLK(pmc_axi_noc0_clk);
    mp_PMC_AXI_NOC0_transactor->RST(pl0_resetn);

    // PMC_AXI_NOC0' transactor sockets

    mp_impl->PMC_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_PMC_AXI_NOC0_transactor->rd_socket));
    mp_impl->PMC_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_PMC_AXI_NOC0_transactor->wr_socket));
  }
  else
  {
  }

}

#endif // XILINX_SIMULATOR




#ifdef XM_SYSTEMC
top_led_ps_wizard_0_1::top_led_ps_wizard_0_1(const sc_core::sc_module_name& nm) : top_led_ps_wizard_0_1_sc(nm), pl0_ref_clk("pl0_ref_clk"), pl0_resetn("pl0_resetn"), fpd_axi_noc0_clk("fpd_axi_noc0_clk"), fpd_axi_noc1_clk("fpd_axi_noc1_clk"), fpd_axi_noc2_clk("fpd_axi_noc2_clk"), fpd_axi_noc3_clk("fpd_axi_noc3_clk"), fpd_axi_noc4_clk("fpd_axi_noc4_clk"), fpd_axi_noc5_clk("fpd_axi_noc5_clk"), fpd_axi_noc6_clk("fpd_axi_noc6_clk"), fpd_axi_noc7_clk("fpd_axi_noc7_clk"), lpd_axi_noc0_clk("lpd_axi_noc0_clk"), pmc_axi_noc0_clk("pmc_axi_noc0_clk"), FPD_AXI_NOC0_awid("FPD_AXI_NOC0_awid"), FPD_AXI_NOC0_awaddr("FPD_AXI_NOC0_awaddr"), FPD_AXI_NOC0_awlen("FPD_AXI_NOC0_awlen"), FPD_AXI_NOC0_awsize("FPD_AXI_NOC0_awsize"), FPD_AXI_NOC0_awburst("FPD_AXI_NOC0_awburst"), FPD_AXI_NOC0_awlock("FPD_AXI_NOC0_awlock"), FPD_AXI_NOC0_awcache("FPD_AXI_NOC0_awcache"), FPD_AXI_NOC0_awprot("FPD_AXI_NOC0_awprot"), FPD_AXI_NOC0_awvalid("FPD_AXI_NOC0_awvalid"), FPD_AXI_NOC0_awuser("FPD_AXI_NOC0_awuser"), FPD_AXI_NOC0_awready("FPD_AXI_NOC0_awready"), FPD_AXI_NOC0_wdata("FPD_AXI_NOC0_wdata"), FPD_AXI_NOC0_wstrb("FPD_AXI_NOC0_wstrb"), FPD_AXI_NOC0_wuser("FPD_AXI_NOC0_wuser"), FPD_AXI_NOC0_wlast("FPD_AXI_NOC0_wlast"), FPD_AXI_NOC0_wvalid("FPD_AXI_NOC0_wvalid"), FPD_AXI_NOC0_wready("FPD_AXI_NOC0_wready"), FPD_AXI_NOC0_bid("FPD_AXI_NOC0_bid"), FPD_AXI_NOC0_bresp("FPD_AXI_NOC0_bresp"), FPD_AXI_NOC0_bvalid("FPD_AXI_NOC0_bvalid"), FPD_AXI_NOC0_bready("FPD_AXI_NOC0_bready"), FPD_AXI_NOC0_arid("FPD_AXI_NOC0_arid"), FPD_AXI_NOC0_araddr("FPD_AXI_NOC0_araddr"), FPD_AXI_NOC0_arlen("FPD_AXI_NOC0_arlen"), FPD_AXI_NOC0_arsize("FPD_AXI_NOC0_arsize"), FPD_AXI_NOC0_arburst("FPD_AXI_NOC0_arburst"), FPD_AXI_NOC0_arlock("FPD_AXI_NOC0_arlock"), FPD_AXI_NOC0_arcache("FPD_AXI_NOC0_arcache"), FPD_AXI_NOC0_arprot("FPD_AXI_NOC0_arprot"), FPD_AXI_NOC0_arvalid("FPD_AXI_NOC0_arvalid"), FPD_AXI_NOC0_aruser("FPD_AXI_NOC0_aruser"), FPD_AXI_NOC0_arready("FPD_AXI_NOC0_arready"), FPD_AXI_NOC0_rid("FPD_AXI_NOC0_rid"), FPD_AXI_NOC0_rdata("FPD_AXI_NOC0_rdata"), FPD_AXI_NOC0_rresp("FPD_AXI_NOC0_rresp"), FPD_AXI_NOC0_rlast("FPD_AXI_NOC0_rlast"), FPD_AXI_NOC0_rvalid("FPD_AXI_NOC0_rvalid"), FPD_AXI_NOC0_rready("FPD_AXI_NOC0_rready"), FPD_AXI_NOC0_awqos("FPD_AXI_NOC0_awqos"), FPD_AXI_NOC0_arqos("FPD_AXI_NOC0_arqos"), FPD_AXI_NOC1_awid("FPD_AXI_NOC1_awid"), FPD_AXI_NOC1_awaddr("FPD_AXI_NOC1_awaddr"), FPD_AXI_NOC1_awlen("FPD_AXI_NOC1_awlen"), FPD_AXI_NOC1_awsize("FPD_AXI_NOC1_awsize"), FPD_AXI_NOC1_awburst("FPD_AXI_NOC1_awburst"), FPD_AXI_NOC1_awlock("FPD_AXI_NOC1_awlock"), FPD_AXI_NOC1_awcache("FPD_AXI_NOC1_awcache"), FPD_AXI_NOC1_awprot("FPD_AXI_NOC1_awprot"), FPD_AXI_NOC1_awvalid("FPD_AXI_NOC1_awvalid"), FPD_AXI_NOC1_awuser("FPD_AXI_NOC1_awuser"), FPD_AXI_NOC1_awready("FPD_AXI_NOC1_awready"), FPD_AXI_NOC1_wdata("FPD_AXI_NOC1_wdata"), FPD_AXI_NOC1_wstrb("FPD_AXI_NOC1_wstrb"), FPD_AXI_NOC1_wuser("FPD_AXI_NOC1_wuser"), FPD_AXI_NOC1_wlast("FPD_AXI_NOC1_wlast"), FPD_AXI_NOC1_wvalid("FPD_AXI_NOC1_wvalid"), FPD_AXI_NOC1_wready("FPD_AXI_NOC1_wready"), FPD_AXI_NOC1_bid("FPD_AXI_NOC1_bid"), FPD_AXI_NOC1_bresp("FPD_AXI_NOC1_bresp"), FPD_AXI_NOC1_bvalid("FPD_AXI_NOC1_bvalid"), FPD_AXI_NOC1_bready("FPD_AXI_NOC1_bready"), FPD_AXI_NOC1_arid("FPD_AXI_NOC1_arid"), FPD_AXI_NOC1_araddr("FPD_AXI_NOC1_araddr"), FPD_AXI_NOC1_arlen("FPD_AXI_NOC1_arlen"), FPD_AXI_NOC1_arsize("FPD_AXI_NOC1_arsize"), FPD_AXI_NOC1_arburst("FPD_AXI_NOC1_arburst"), FPD_AXI_NOC1_arlock("FPD_AXI_NOC1_arlock"), FPD_AXI_NOC1_arcache("FPD_AXI_NOC1_arcache"), FPD_AXI_NOC1_arprot("FPD_AXI_NOC1_arprot"), FPD_AXI_NOC1_arvalid("FPD_AXI_NOC1_arvalid"), FPD_AXI_NOC1_aruser("FPD_AXI_NOC1_aruser"), FPD_AXI_NOC1_arready("FPD_AXI_NOC1_arready"), FPD_AXI_NOC1_rid("FPD_AXI_NOC1_rid"), FPD_AXI_NOC1_rdata("FPD_AXI_NOC1_rdata"), FPD_AXI_NOC1_rresp("FPD_AXI_NOC1_rresp"), FPD_AXI_NOC1_rlast("FPD_AXI_NOC1_rlast"), FPD_AXI_NOC1_rvalid("FPD_AXI_NOC1_rvalid"), FPD_AXI_NOC1_rready("FPD_AXI_NOC1_rready"), FPD_AXI_NOC1_awqos("FPD_AXI_NOC1_awqos"), FPD_AXI_NOC1_arqos("FPD_AXI_NOC1_arqos"), FPD_AXI_NOC2_awid("FPD_AXI_NOC2_awid"), FPD_AXI_NOC2_awaddr("FPD_AXI_NOC2_awaddr"), FPD_AXI_NOC2_awlen("FPD_AXI_NOC2_awlen"), FPD_AXI_NOC2_awsize("FPD_AXI_NOC2_awsize"), FPD_AXI_NOC2_awburst("FPD_AXI_NOC2_awburst"), FPD_AXI_NOC2_awlock("FPD_AXI_NOC2_awlock"), FPD_AXI_NOC2_awcache("FPD_AXI_NOC2_awcache"), FPD_AXI_NOC2_awprot("FPD_AXI_NOC2_awprot"), FPD_AXI_NOC2_awvalid("FPD_AXI_NOC2_awvalid"), FPD_AXI_NOC2_awuser("FPD_AXI_NOC2_awuser"), FPD_AXI_NOC2_awready("FPD_AXI_NOC2_awready"), FPD_AXI_NOC2_wdata("FPD_AXI_NOC2_wdata"), FPD_AXI_NOC2_wstrb("FPD_AXI_NOC2_wstrb"), FPD_AXI_NOC2_wuser("FPD_AXI_NOC2_wuser"), FPD_AXI_NOC2_wlast("FPD_AXI_NOC2_wlast"), FPD_AXI_NOC2_wvalid("FPD_AXI_NOC2_wvalid"), FPD_AXI_NOC2_wready("FPD_AXI_NOC2_wready"), FPD_AXI_NOC2_bid("FPD_AXI_NOC2_bid"), FPD_AXI_NOC2_bresp("FPD_AXI_NOC2_bresp"), FPD_AXI_NOC2_bvalid("FPD_AXI_NOC2_bvalid"), FPD_AXI_NOC2_bready("FPD_AXI_NOC2_bready"), FPD_AXI_NOC2_arid("FPD_AXI_NOC2_arid"), FPD_AXI_NOC2_araddr("FPD_AXI_NOC2_araddr"), FPD_AXI_NOC2_arlen("FPD_AXI_NOC2_arlen"), FPD_AXI_NOC2_arsize("FPD_AXI_NOC2_arsize"), FPD_AXI_NOC2_arburst("FPD_AXI_NOC2_arburst"), FPD_AXI_NOC2_arlock("FPD_AXI_NOC2_arlock"), FPD_AXI_NOC2_arcache("FPD_AXI_NOC2_arcache"), FPD_AXI_NOC2_arprot("FPD_AXI_NOC2_arprot"), FPD_AXI_NOC2_arvalid("FPD_AXI_NOC2_arvalid"), FPD_AXI_NOC2_aruser("FPD_AXI_NOC2_aruser"), FPD_AXI_NOC2_arready("FPD_AXI_NOC2_arready"), FPD_AXI_NOC2_rid("FPD_AXI_NOC2_rid"), FPD_AXI_NOC2_rdata("FPD_AXI_NOC2_rdata"), FPD_AXI_NOC2_rresp("FPD_AXI_NOC2_rresp"), FPD_AXI_NOC2_rlast("FPD_AXI_NOC2_rlast"), FPD_AXI_NOC2_rvalid("FPD_AXI_NOC2_rvalid"), FPD_AXI_NOC2_rready("FPD_AXI_NOC2_rready"), FPD_AXI_NOC2_awqos("FPD_AXI_NOC2_awqos"), FPD_AXI_NOC2_arqos("FPD_AXI_NOC2_arqos"), FPD_AXI_NOC3_awid("FPD_AXI_NOC3_awid"), FPD_AXI_NOC3_awaddr("FPD_AXI_NOC3_awaddr"), FPD_AXI_NOC3_awlen("FPD_AXI_NOC3_awlen"), FPD_AXI_NOC3_awsize("FPD_AXI_NOC3_awsize"), FPD_AXI_NOC3_awburst("FPD_AXI_NOC3_awburst"), FPD_AXI_NOC3_awlock("FPD_AXI_NOC3_awlock"), FPD_AXI_NOC3_awcache("FPD_AXI_NOC3_awcache"), FPD_AXI_NOC3_awprot("FPD_AXI_NOC3_awprot"), FPD_AXI_NOC3_awvalid("FPD_AXI_NOC3_awvalid"), FPD_AXI_NOC3_awuser("FPD_AXI_NOC3_awuser"), FPD_AXI_NOC3_awready("FPD_AXI_NOC3_awready"), FPD_AXI_NOC3_wdata("FPD_AXI_NOC3_wdata"), FPD_AXI_NOC3_wstrb("FPD_AXI_NOC3_wstrb"), FPD_AXI_NOC3_wuser("FPD_AXI_NOC3_wuser"), FPD_AXI_NOC3_wlast("FPD_AXI_NOC3_wlast"), FPD_AXI_NOC3_wvalid("FPD_AXI_NOC3_wvalid"), FPD_AXI_NOC3_wready("FPD_AXI_NOC3_wready"), FPD_AXI_NOC3_bid("FPD_AXI_NOC3_bid"), FPD_AXI_NOC3_bresp("FPD_AXI_NOC3_bresp"), FPD_AXI_NOC3_bvalid("FPD_AXI_NOC3_bvalid"), FPD_AXI_NOC3_bready("FPD_AXI_NOC3_bready"), FPD_AXI_NOC3_arid("FPD_AXI_NOC3_arid"), FPD_AXI_NOC3_araddr("FPD_AXI_NOC3_araddr"), FPD_AXI_NOC3_arlen("FPD_AXI_NOC3_arlen"), FPD_AXI_NOC3_arsize("FPD_AXI_NOC3_arsize"), FPD_AXI_NOC3_arburst("FPD_AXI_NOC3_arburst"), FPD_AXI_NOC3_arlock("FPD_AXI_NOC3_arlock"), FPD_AXI_NOC3_arcache("FPD_AXI_NOC3_arcache"), FPD_AXI_NOC3_arprot("FPD_AXI_NOC3_arprot"), FPD_AXI_NOC3_arvalid("FPD_AXI_NOC3_arvalid"), FPD_AXI_NOC3_aruser("FPD_AXI_NOC3_aruser"), FPD_AXI_NOC3_arready("FPD_AXI_NOC3_arready"), FPD_AXI_NOC3_rid("FPD_AXI_NOC3_rid"), FPD_AXI_NOC3_rdata("FPD_AXI_NOC3_rdata"), FPD_AXI_NOC3_rresp("FPD_AXI_NOC3_rresp"), FPD_AXI_NOC3_rlast("FPD_AXI_NOC3_rlast"), FPD_AXI_NOC3_rvalid("FPD_AXI_NOC3_rvalid"), FPD_AXI_NOC3_rready("FPD_AXI_NOC3_rready"), FPD_AXI_NOC3_awqos("FPD_AXI_NOC3_awqos"), FPD_AXI_NOC3_arqos("FPD_AXI_NOC3_arqos"), FPD_AXI_NOC4_awid("FPD_AXI_NOC4_awid"), FPD_AXI_NOC4_awaddr("FPD_AXI_NOC4_awaddr"), FPD_AXI_NOC4_awlen("FPD_AXI_NOC4_awlen"), FPD_AXI_NOC4_awsize("FPD_AXI_NOC4_awsize"), FPD_AXI_NOC4_awburst("FPD_AXI_NOC4_awburst"), FPD_AXI_NOC4_awlock("FPD_AXI_NOC4_awlock"), FPD_AXI_NOC4_awcache("FPD_AXI_NOC4_awcache"), FPD_AXI_NOC4_awprot("FPD_AXI_NOC4_awprot"), FPD_AXI_NOC4_awvalid("FPD_AXI_NOC4_awvalid"), FPD_AXI_NOC4_awuser("FPD_AXI_NOC4_awuser"), FPD_AXI_NOC4_awready("FPD_AXI_NOC4_awready"), FPD_AXI_NOC4_wdata("FPD_AXI_NOC4_wdata"), FPD_AXI_NOC4_wstrb("FPD_AXI_NOC4_wstrb"), FPD_AXI_NOC4_wuser("FPD_AXI_NOC4_wuser"), FPD_AXI_NOC4_wlast("FPD_AXI_NOC4_wlast"), FPD_AXI_NOC4_wvalid("FPD_AXI_NOC4_wvalid"), FPD_AXI_NOC4_wready("FPD_AXI_NOC4_wready"), FPD_AXI_NOC4_bid("FPD_AXI_NOC4_bid"), FPD_AXI_NOC4_bresp("FPD_AXI_NOC4_bresp"), FPD_AXI_NOC4_bvalid("FPD_AXI_NOC4_bvalid"), FPD_AXI_NOC4_bready("FPD_AXI_NOC4_bready"), FPD_AXI_NOC4_arid("FPD_AXI_NOC4_arid"), FPD_AXI_NOC4_araddr("FPD_AXI_NOC4_araddr"), FPD_AXI_NOC4_arlen("FPD_AXI_NOC4_arlen"), FPD_AXI_NOC4_arsize("FPD_AXI_NOC4_arsize"), FPD_AXI_NOC4_arburst("FPD_AXI_NOC4_arburst"), FPD_AXI_NOC4_arlock("FPD_AXI_NOC4_arlock"), FPD_AXI_NOC4_arcache("FPD_AXI_NOC4_arcache"), FPD_AXI_NOC4_arprot("FPD_AXI_NOC4_arprot"), FPD_AXI_NOC4_arvalid("FPD_AXI_NOC4_arvalid"), FPD_AXI_NOC4_aruser("FPD_AXI_NOC4_aruser"), FPD_AXI_NOC4_arready("FPD_AXI_NOC4_arready"), FPD_AXI_NOC4_rid("FPD_AXI_NOC4_rid"), FPD_AXI_NOC4_rdata("FPD_AXI_NOC4_rdata"), FPD_AXI_NOC4_rresp("FPD_AXI_NOC4_rresp"), FPD_AXI_NOC4_rlast("FPD_AXI_NOC4_rlast"), FPD_AXI_NOC4_rvalid("FPD_AXI_NOC4_rvalid"), FPD_AXI_NOC4_rready("FPD_AXI_NOC4_rready"), FPD_AXI_NOC4_awqos("FPD_AXI_NOC4_awqos"), FPD_AXI_NOC4_arqos("FPD_AXI_NOC4_arqos"), FPD_AXI_NOC5_awid("FPD_AXI_NOC5_awid"), FPD_AXI_NOC5_awaddr("FPD_AXI_NOC5_awaddr"), FPD_AXI_NOC5_awlen("FPD_AXI_NOC5_awlen"), FPD_AXI_NOC5_awsize("FPD_AXI_NOC5_awsize"), FPD_AXI_NOC5_awburst("FPD_AXI_NOC5_awburst"), FPD_AXI_NOC5_awlock("FPD_AXI_NOC5_awlock"), FPD_AXI_NOC5_awcache("FPD_AXI_NOC5_awcache"), FPD_AXI_NOC5_awprot("FPD_AXI_NOC5_awprot"), FPD_AXI_NOC5_awvalid("FPD_AXI_NOC5_awvalid"), FPD_AXI_NOC5_awuser("FPD_AXI_NOC5_awuser"), FPD_AXI_NOC5_awready("FPD_AXI_NOC5_awready"), FPD_AXI_NOC5_wdata("FPD_AXI_NOC5_wdata"), FPD_AXI_NOC5_wstrb("FPD_AXI_NOC5_wstrb"), FPD_AXI_NOC5_wuser("FPD_AXI_NOC5_wuser"), FPD_AXI_NOC5_wlast("FPD_AXI_NOC5_wlast"), FPD_AXI_NOC5_wvalid("FPD_AXI_NOC5_wvalid"), FPD_AXI_NOC5_wready("FPD_AXI_NOC5_wready"), FPD_AXI_NOC5_bid("FPD_AXI_NOC5_bid"), FPD_AXI_NOC5_bresp("FPD_AXI_NOC5_bresp"), FPD_AXI_NOC5_bvalid("FPD_AXI_NOC5_bvalid"), FPD_AXI_NOC5_bready("FPD_AXI_NOC5_bready"), FPD_AXI_NOC5_arid("FPD_AXI_NOC5_arid"), FPD_AXI_NOC5_araddr("FPD_AXI_NOC5_araddr"), FPD_AXI_NOC5_arlen("FPD_AXI_NOC5_arlen"), FPD_AXI_NOC5_arsize("FPD_AXI_NOC5_arsize"), FPD_AXI_NOC5_arburst("FPD_AXI_NOC5_arburst"), FPD_AXI_NOC5_arlock("FPD_AXI_NOC5_arlock"), FPD_AXI_NOC5_arcache("FPD_AXI_NOC5_arcache"), FPD_AXI_NOC5_arprot("FPD_AXI_NOC5_arprot"), FPD_AXI_NOC5_arvalid("FPD_AXI_NOC5_arvalid"), FPD_AXI_NOC5_aruser("FPD_AXI_NOC5_aruser"), FPD_AXI_NOC5_arready("FPD_AXI_NOC5_arready"), FPD_AXI_NOC5_rid("FPD_AXI_NOC5_rid"), FPD_AXI_NOC5_rdata("FPD_AXI_NOC5_rdata"), FPD_AXI_NOC5_rresp("FPD_AXI_NOC5_rresp"), FPD_AXI_NOC5_rlast("FPD_AXI_NOC5_rlast"), FPD_AXI_NOC5_rvalid("FPD_AXI_NOC5_rvalid"), FPD_AXI_NOC5_rready("FPD_AXI_NOC5_rready"), FPD_AXI_NOC5_awqos("FPD_AXI_NOC5_awqos"), FPD_AXI_NOC5_arqos("FPD_AXI_NOC5_arqos"), FPD_AXI_NOC6_awid("FPD_AXI_NOC6_awid"), FPD_AXI_NOC6_awaddr("FPD_AXI_NOC6_awaddr"), FPD_AXI_NOC6_awlen("FPD_AXI_NOC6_awlen"), FPD_AXI_NOC6_awsize("FPD_AXI_NOC6_awsize"), FPD_AXI_NOC6_awburst("FPD_AXI_NOC6_awburst"), FPD_AXI_NOC6_awlock("FPD_AXI_NOC6_awlock"), FPD_AXI_NOC6_awcache("FPD_AXI_NOC6_awcache"), FPD_AXI_NOC6_awprot("FPD_AXI_NOC6_awprot"), FPD_AXI_NOC6_awvalid("FPD_AXI_NOC6_awvalid"), FPD_AXI_NOC6_awuser("FPD_AXI_NOC6_awuser"), FPD_AXI_NOC6_awready("FPD_AXI_NOC6_awready"), FPD_AXI_NOC6_wdata("FPD_AXI_NOC6_wdata"), FPD_AXI_NOC6_wstrb("FPD_AXI_NOC6_wstrb"), FPD_AXI_NOC6_wuser("FPD_AXI_NOC6_wuser"), FPD_AXI_NOC6_wlast("FPD_AXI_NOC6_wlast"), FPD_AXI_NOC6_wvalid("FPD_AXI_NOC6_wvalid"), FPD_AXI_NOC6_wready("FPD_AXI_NOC6_wready"), FPD_AXI_NOC6_bid("FPD_AXI_NOC6_bid"), FPD_AXI_NOC6_bresp("FPD_AXI_NOC6_bresp"), FPD_AXI_NOC6_bvalid("FPD_AXI_NOC6_bvalid"), FPD_AXI_NOC6_bready("FPD_AXI_NOC6_bready"), FPD_AXI_NOC6_arid("FPD_AXI_NOC6_arid"), FPD_AXI_NOC6_araddr("FPD_AXI_NOC6_araddr"), FPD_AXI_NOC6_arlen("FPD_AXI_NOC6_arlen"), FPD_AXI_NOC6_arsize("FPD_AXI_NOC6_arsize"), FPD_AXI_NOC6_arburst("FPD_AXI_NOC6_arburst"), FPD_AXI_NOC6_arlock("FPD_AXI_NOC6_arlock"), FPD_AXI_NOC6_arcache("FPD_AXI_NOC6_arcache"), FPD_AXI_NOC6_arprot("FPD_AXI_NOC6_arprot"), FPD_AXI_NOC6_arvalid("FPD_AXI_NOC6_arvalid"), FPD_AXI_NOC6_aruser("FPD_AXI_NOC6_aruser"), FPD_AXI_NOC6_arready("FPD_AXI_NOC6_arready"), FPD_AXI_NOC6_rid("FPD_AXI_NOC6_rid"), FPD_AXI_NOC6_rdata("FPD_AXI_NOC6_rdata"), FPD_AXI_NOC6_rresp("FPD_AXI_NOC6_rresp"), FPD_AXI_NOC6_rlast("FPD_AXI_NOC6_rlast"), FPD_AXI_NOC6_rvalid("FPD_AXI_NOC6_rvalid"), FPD_AXI_NOC6_rready("FPD_AXI_NOC6_rready"), FPD_AXI_NOC6_awqos("FPD_AXI_NOC6_awqos"), FPD_AXI_NOC6_arqos("FPD_AXI_NOC6_arqos"), FPD_AXI_NOC7_awid("FPD_AXI_NOC7_awid"), FPD_AXI_NOC7_awaddr("FPD_AXI_NOC7_awaddr"), FPD_AXI_NOC7_awlen("FPD_AXI_NOC7_awlen"), FPD_AXI_NOC7_awsize("FPD_AXI_NOC7_awsize"), FPD_AXI_NOC7_awburst("FPD_AXI_NOC7_awburst"), FPD_AXI_NOC7_awlock("FPD_AXI_NOC7_awlock"), FPD_AXI_NOC7_awcache("FPD_AXI_NOC7_awcache"), FPD_AXI_NOC7_awprot("FPD_AXI_NOC7_awprot"), FPD_AXI_NOC7_awvalid("FPD_AXI_NOC7_awvalid"), FPD_AXI_NOC7_awuser("FPD_AXI_NOC7_awuser"), FPD_AXI_NOC7_awready("FPD_AXI_NOC7_awready"), FPD_AXI_NOC7_wdata("FPD_AXI_NOC7_wdata"), FPD_AXI_NOC7_wstrb("FPD_AXI_NOC7_wstrb"), FPD_AXI_NOC7_wuser("FPD_AXI_NOC7_wuser"), FPD_AXI_NOC7_wlast("FPD_AXI_NOC7_wlast"), FPD_AXI_NOC7_wvalid("FPD_AXI_NOC7_wvalid"), FPD_AXI_NOC7_wready("FPD_AXI_NOC7_wready"), FPD_AXI_NOC7_bid("FPD_AXI_NOC7_bid"), FPD_AXI_NOC7_bresp("FPD_AXI_NOC7_bresp"), FPD_AXI_NOC7_bvalid("FPD_AXI_NOC7_bvalid"), FPD_AXI_NOC7_bready("FPD_AXI_NOC7_bready"), FPD_AXI_NOC7_arid("FPD_AXI_NOC7_arid"), FPD_AXI_NOC7_araddr("FPD_AXI_NOC7_araddr"), FPD_AXI_NOC7_arlen("FPD_AXI_NOC7_arlen"), FPD_AXI_NOC7_arsize("FPD_AXI_NOC7_arsize"), FPD_AXI_NOC7_arburst("FPD_AXI_NOC7_arburst"), FPD_AXI_NOC7_arlock("FPD_AXI_NOC7_arlock"), FPD_AXI_NOC7_arcache("FPD_AXI_NOC7_arcache"), FPD_AXI_NOC7_arprot("FPD_AXI_NOC7_arprot"), FPD_AXI_NOC7_arvalid("FPD_AXI_NOC7_arvalid"), FPD_AXI_NOC7_aruser("FPD_AXI_NOC7_aruser"), FPD_AXI_NOC7_arready("FPD_AXI_NOC7_arready"), FPD_AXI_NOC7_rid("FPD_AXI_NOC7_rid"), FPD_AXI_NOC7_rdata("FPD_AXI_NOC7_rdata"), FPD_AXI_NOC7_rresp("FPD_AXI_NOC7_rresp"), FPD_AXI_NOC7_rlast("FPD_AXI_NOC7_rlast"), FPD_AXI_NOC7_rvalid("FPD_AXI_NOC7_rvalid"), FPD_AXI_NOC7_rready("FPD_AXI_NOC7_rready"), FPD_AXI_NOC7_awqos("FPD_AXI_NOC7_awqos"), FPD_AXI_NOC7_arqos("FPD_AXI_NOC7_arqos"), LPD_AXI_NOC0_awid("LPD_AXI_NOC0_awid"), LPD_AXI_NOC0_awaddr("LPD_AXI_NOC0_awaddr"), LPD_AXI_NOC0_awlen("LPD_AXI_NOC0_awlen"), LPD_AXI_NOC0_awsize("LPD_AXI_NOC0_awsize"), LPD_AXI_NOC0_awburst("LPD_AXI_NOC0_awburst"), LPD_AXI_NOC0_awlock("LPD_AXI_NOC0_awlock"), LPD_AXI_NOC0_awcache("LPD_AXI_NOC0_awcache"), LPD_AXI_NOC0_awprot("LPD_AXI_NOC0_awprot"), LPD_AXI_NOC0_awvalid("LPD_AXI_NOC0_awvalid"), LPD_AXI_NOC0_awuser("LPD_AXI_NOC0_awuser"), LPD_AXI_NOC0_awready("LPD_AXI_NOC0_awready"), LPD_AXI_NOC0_wdata("LPD_AXI_NOC0_wdata"), LPD_AXI_NOC0_wstrb("LPD_AXI_NOC0_wstrb"), LPD_AXI_NOC0_wlast("LPD_AXI_NOC0_wlast"), LPD_AXI_NOC0_wvalid("LPD_AXI_NOC0_wvalid"), LPD_AXI_NOC0_wready("LPD_AXI_NOC0_wready"), LPD_AXI_NOC0_bid("LPD_AXI_NOC0_bid"), LPD_AXI_NOC0_bresp("LPD_AXI_NOC0_bresp"), LPD_AXI_NOC0_bvalid("LPD_AXI_NOC0_bvalid"), LPD_AXI_NOC0_bready("LPD_AXI_NOC0_bready"), LPD_AXI_NOC0_arid("LPD_AXI_NOC0_arid"), LPD_AXI_NOC0_araddr("LPD_AXI_NOC0_araddr"), LPD_AXI_NOC0_arlen("LPD_AXI_NOC0_arlen"), LPD_AXI_NOC0_arsize("LPD_AXI_NOC0_arsize"), LPD_AXI_NOC0_arburst("LPD_AXI_NOC0_arburst"), LPD_AXI_NOC0_arlock("LPD_AXI_NOC0_arlock"), LPD_AXI_NOC0_arcache("LPD_AXI_NOC0_arcache"), LPD_AXI_NOC0_arprot("LPD_AXI_NOC0_arprot"), LPD_AXI_NOC0_arvalid("LPD_AXI_NOC0_arvalid"), LPD_AXI_NOC0_aruser("LPD_AXI_NOC0_aruser"), LPD_AXI_NOC0_arready("LPD_AXI_NOC0_arready"), LPD_AXI_NOC0_rid("LPD_AXI_NOC0_rid"), LPD_AXI_NOC0_rdata("LPD_AXI_NOC0_rdata"), LPD_AXI_NOC0_rresp("LPD_AXI_NOC0_rresp"), LPD_AXI_NOC0_rlast("LPD_AXI_NOC0_rlast"), LPD_AXI_NOC0_rvalid("LPD_AXI_NOC0_rvalid"), LPD_AXI_NOC0_rready("LPD_AXI_NOC0_rready"), LPD_AXI_NOC0_awqos("LPD_AXI_NOC0_awqos"), LPD_AXI_NOC0_arqos("LPD_AXI_NOC0_arqos"), PMC_AXI_NOC0_araddr("PMC_AXI_NOC0_araddr"), PMC_AXI_NOC0_arburst("PMC_AXI_NOC0_arburst"), PMC_AXI_NOC0_arcache("PMC_AXI_NOC0_arcache"), PMC_AXI_NOC0_arid("PMC_AXI_NOC0_arid"), PMC_AXI_NOC0_arlen("PMC_AXI_NOC0_arlen"), PMC_AXI_NOC0_arlock("PMC_AXI_NOC0_arlock"), PMC_AXI_NOC0_arprot("PMC_AXI_NOC0_arprot"), PMC_AXI_NOC0_arqos("PMC_AXI_NOC0_arqos"), PMC_AXI_NOC0_arregion("PMC_AXI_NOC0_arregion"), PMC_AXI_NOC0_arsize("PMC_AXI_NOC0_arsize"), PMC_AXI_NOC0_aruser("PMC_AXI_NOC0_aruser"), PMC_AXI_NOC0_arvalid("PMC_AXI_NOC0_arvalid"), PMC_AXI_NOC0_awaddr("PMC_AXI_NOC0_awaddr"), PMC_AXI_NOC0_awburst("PMC_AXI_NOC0_awburst"), PMC_AXI_NOC0_awcache("PMC_AXI_NOC0_awcache"), PMC_AXI_NOC0_awid("PMC_AXI_NOC0_awid"), PMC_AXI_NOC0_awlen("PMC_AXI_NOC0_awlen"), PMC_AXI_NOC0_awlock("PMC_AXI_NOC0_awlock"), PMC_AXI_NOC0_awprot("PMC_AXI_NOC0_awprot"), PMC_AXI_NOC0_awqos("PMC_AXI_NOC0_awqos"), PMC_AXI_NOC0_awregion("PMC_AXI_NOC0_awregion"), PMC_AXI_NOC0_awsize("PMC_AXI_NOC0_awsize"), PMC_AXI_NOC0_awuser("PMC_AXI_NOC0_awuser"), PMC_AXI_NOC0_awvalid("PMC_AXI_NOC0_awvalid"), PMC_AXI_NOC0_bready("PMC_AXI_NOC0_bready"), PMC_AXI_NOC0_rready("PMC_AXI_NOC0_rready"), PMC_AXI_NOC0_wdata("PMC_AXI_NOC0_wdata"), PMC_AXI_NOC0_wid("PMC_AXI_NOC0_wid"), PMC_AXI_NOC0_wlast("PMC_AXI_NOC0_wlast"), PMC_AXI_NOC0_wstrb("PMC_AXI_NOC0_wstrb"), PMC_AXI_NOC0_wuser("PMC_AXI_NOC0_wuser"), PMC_AXI_NOC0_wvalid("PMC_AXI_NOC0_wvalid"), PMC_AXI_NOC0_arready("PMC_AXI_NOC0_arready"), PMC_AXI_NOC0_awready("PMC_AXI_NOC0_awready"), PMC_AXI_NOC0_bid("PMC_AXI_NOC0_bid"), PMC_AXI_NOC0_bresp("PMC_AXI_NOC0_bresp"), PMC_AXI_NOC0_buser("PMC_AXI_NOC0_buser"), PMC_AXI_NOC0_bvalid("PMC_AXI_NOC0_bvalid"), PMC_AXI_NOC0_rdata("PMC_AXI_NOC0_rdata"), PMC_AXI_NOC0_rid("PMC_AXI_NOC0_rid"), PMC_AXI_NOC0_rlast("PMC_AXI_NOC0_rlast"), PMC_AXI_NOC0_rresp("PMC_AXI_NOC0_rresp"), PMC_AXI_NOC0_ruser("PMC_AXI_NOC0_ruser"), PMC_AXI_NOC0_rvalid("PMC_AXI_NOC0_rvalid"), PMC_AXI_NOC0_wready("PMC_AXI_NOC0_wready")
{

  // initialize pins
  mp_impl->pl0_ref_clk(pl0_ref_clk);
  mp_impl->pl0_resetn(pl0_resetn);
  mp_impl->fpd_axi_noc0_clk(fpd_axi_noc0_clk);
  mp_impl->fpd_axi_noc1_clk(fpd_axi_noc1_clk);
  mp_impl->fpd_axi_noc2_clk(fpd_axi_noc2_clk);
  mp_impl->fpd_axi_noc3_clk(fpd_axi_noc3_clk);
  mp_impl->fpd_axi_noc4_clk(fpd_axi_noc4_clk);
  mp_impl->fpd_axi_noc5_clk(fpd_axi_noc5_clk);
  mp_impl->fpd_axi_noc6_clk(fpd_axi_noc6_clk);
  mp_impl->fpd_axi_noc7_clk(fpd_axi_noc7_clk);
  mp_impl->lpd_axi_noc0_clk(lpd_axi_noc0_clk);
  mp_impl->pmc_axi_noc0_clk(pmc_axi_noc0_clk);

  // initialize transactors
  mp_FPD_AXI_NOC0_transactor = NULL;
  mp_FPD_AXI_NOC1_transactor = NULL;
  mp_FPD_AXI_NOC2_transactor = NULL;
  mp_FPD_AXI_NOC3_transactor = NULL;
  mp_FPD_AXI_NOC4_transactor = NULL;
  mp_FPD_AXI_NOC5_transactor = NULL;
  mp_FPD_AXI_NOC6_transactor = NULL;
  mp_FPD_AXI_NOC7_transactor = NULL;
  mp_LPD_AXI_NOC0_transactor = NULL;
  mp_PMC_AXI_NOC0_transactor = NULL;

  // initialize socket stubs

}

void top_led_ps_wizard_0_1::before_end_of_elaboration()
{
  // configure 'FPD_AXI_NOC0' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC0_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC0' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC0_transactor_param_props;
    FPD_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc0_clk");
    FPD_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_FPD_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC0_transactor", FPD_AXI_NOC0_transactor_param_props);

    // FPD_AXI_NOC0' transactor ports

    mp_FPD_AXI_NOC0_transactor->AWID(FPD_AXI_NOC0_awid);
    mp_FPD_AXI_NOC0_transactor->AWADDR(FPD_AXI_NOC0_awaddr);
    mp_FPD_AXI_NOC0_transactor->AWLEN(FPD_AXI_NOC0_awlen);
    mp_FPD_AXI_NOC0_transactor->AWSIZE(FPD_AXI_NOC0_awsize);
    mp_FPD_AXI_NOC0_transactor->AWBURST(FPD_AXI_NOC0_awburst);
    mp_FPD_AXI_NOC0_transactor->AWLOCK(FPD_AXI_NOC0_awlock);
    mp_FPD_AXI_NOC0_transactor->AWCACHE(FPD_AXI_NOC0_awcache);
    mp_FPD_AXI_NOC0_transactor->AWPROT(FPD_AXI_NOC0_awprot);
    mp_FPD_AXI_NOC0_transactor->AWVALID(FPD_AXI_NOC0_awvalid);
    mp_FPD_AXI_NOC0_transactor->AWUSER(FPD_AXI_NOC0_awuser);
    mp_FPD_AXI_NOC0_transactor->AWREADY(FPD_AXI_NOC0_awready);
    mp_FPD_AXI_NOC0_transactor->WDATA(FPD_AXI_NOC0_wdata);
    mp_FPD_AXI_NOC0_transactor->WSTRB(FPD_AXI_NOC0_wstrb);
    mp_FPD_AXI_NOC0_transactor->WUSER(FPD_AXI_NOC0_wuser);
    mp_FPD_AXI_NOC0_transactor->WLAST(FPD_AXI_NOC0_wlast);
    mp_FPD_AXI_NOC0_transactor->WVALID(FPD_AXI_NOC0_wvalid);
    mp_FPD_AXI_NOC0_transactor->WREADY(FPD_AXI_NOC0_wready);
    mp_FPD_AXI_NOC0_transactor->BID(FPD_AXI_NOC0_bid);
    mp_FPD_AXI_NOC0_transactor->BRESP(FPD_AXI_NOC0_bresp);
    mp_FPD_AXI_NOC0_transactor->BVALID(FPD_AXI_NOC0_bvalid);
    mp_FPD_AXI_NOC0_transactor->BREADY(FPD_AXI_NOC0_bready);
    mp_FPD_AXI_NOC0_transactor->ARID(FPD_AXI_NOC0_arid);
    mp_FPD_AXI_NOC0_transactor->ARADDR(FPD_AXI_NOC0_araddr);
    mp_FPD_AXI_NOC0_transactor->ARLEN(FPD_AXI_NOC0_arlen);
    mp_FPD_AXI_NOC0_transactor->ARSIZE(FPD_AXI_NOC0_arsize);
    mp_FPD_AXI_NOC0_transactor->ARBURST(FPD_AXI_NOC0_arburst);
    mp_FPD_AXI_NOC0_transactor->ARLOCK(FPD_AXI_NOC0_arlock);
    mp_FPD_AXI_NOC0_transactor->ARCACHE(FPD_AXI_NOC0_arcache);
    mp_FPD_AXI_NOC0_transactor->ARPROT(FPD_AXI_NOC0_arprot);
    mp_FPD_AXI_NOC0_transactor->ARVALID(FPD_AXI_NOC0_arvalid);
    mp_FPD_AXI_NOC0_transactor->ARUSER(FPD_AXI_NOC0_aruser);
    mp_FPD_AXI_NOC0_transactor->ARREADY(FPD_AXI_NOC0_arready);
    mp_FPD_AXI_NOC0_transactor->RID(FPD_AXI_NOC0_rid);
    mp_FPD_AXI_NOC0_transactor->RDATA(FPD_AXI_NOC0_rdata);
    mp_FPD_AXI_NOC0_transactor->RRESP(FPD_AXI_NOC0_rresp);
    mp_FPD_AXI_NOC0_transactor->RLAST(FPD_AXI_NOC0_rlast);
    mp_FPD_AXI_NOC0_transactor->RVALID(FPD_AXI_NOC0_rvalid);
    mp_FPD_AXI_NOC0_transactor->RREADY(FPD_AXI_NOC0_rready);
    mp_FPD_AXI_NOC0_transactor->AWQOS(FPD_AXI_NOC0_awqos);
    mp_FPD_AXI_NOC0_transactor->ARQOS(FPD_AXI_NOC0_arqos);
    mp_FPD_AXI_NOC0_transactor->CLK(fpd_axi_noc0_clk);
    mp_FPD_AXI_NOC0_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC0' transactor sockets

    mp_impl->FPD_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC0_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC0_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC1' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC1_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC1' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC1_transactor_param_props;
    FPD_AXI_NOC1_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC1_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC1_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC1_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC1_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC1_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC1_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc1_clk");
    FPD_AXI_NOC1_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC1_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC1_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC1_transactor_param_props.addString("INDEX", "1");

    mp_FPD_AXI_NOC1_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC1_transactor", FPD_AXI_NOC1_transactor_param_props);

    // FPD_AXI_NOC1' transactor ports

    mp_FPD_AXI_NOC1_transactor->AWID(FPD_AXI_NOC1_awid);
    mp_FPD_AXI_NOC1_transactor->AWADDR(FPD_AXI_NOC1_awaddr);
    mp_FPD_AXI_NOC1_transactor->AWLEN(FPD_AXI_NOC1_awlen);
    mp_FPD_AXI_NOC1_transactor->AWSIZE(FPD_AXI_NOC1_awsize);
    mp_FPD_AXI_NOC1_transactor->AWBURST(FPD_AXI_NOC1_awburst);
    mp_FPD_AXI_NOC1_transactor->AWLOCK(FPD_AXI_NOC1_awlock);
    mp_FPD_AXI_NOC1_transactor->AWCACHE(FPD_AXI_NOC1_awcache);
    mp_FPD_AXI_NOC1_transactor->AWPROT(FPD_AXI_NOC1_awprot);
    mp_FPD_AXI_NOC1_transactor->AWVALID(FPD_AXI_NOC1_awvalid);
    mp_FPD_AXI_NOC1_transactor->AWUSER(FPD_AXI_NOC1_awuser);
    mp_FPD_AXI_NOC1_transactor->AWREADY(FPD_AXI_NOC1_awready);
    mp_FPD_AXI_NOC1_transactor->WDATA(FPD_AXI_NOC1_wdata);
    mp_FPD_AXI_NOC1_transactor->WSTRB(FPD_AXI_NOC1_wstrb);
    mp_FPD_AXI_NOC1_transactor->WUSER(FPD_AXI_NOC1_wuser);
    mp_FPD_AXI_NOC1_transactor->WLAST(FPD_AXI_NOC1_wlast);
    mp_FPD_AXI_NOC1_transactor->WVALID(FPD_AXI_NOC1_wvalid);
    mp_FPD_AXI_NOC1_transactor->WREADY(FPD_AXI_NOC1_wready);
    mp_FPD_AXI_NOC1_transactor->BID(FPD_AXI_NOC1_bid);
    mp_FPD_AXI_NOC1_transactor->BRESP(FPD_AXI_NOC1_bresp);
    mp_FPD_AXI_NOC1_transactor->BVALID(FPD_AXI_NOC1_bvalid);
    mp_FPD_AXI_NOC1_transactor->BREADY(FPD_AXI_NOC1_bready);
    mp_FPD_AXI_NOC1_transactor->ARID(FPD_AXI_NOC1_arid);
    mp_FPD_AXI_NOC1_transactor->ARADDR(FPD_AXI_NOC1_araddr);
    mp_FPD_AXI_NOC1_transactor->ARLEN(FPD_AXI_NOC1_arlen);
    mp_FPD_AXI_NOC1_transactor->ARSIZE(FPD_AXI_NOC1_arsize);
    mp_FPD_AXI_NOC1_transactor->ARBURST(FPD_AXI_NOC1_arburst);
    mp_FPD_AXI_NOC1_transactor->ARLOCK(FPD_AXI_NOC1_arlock);
    mp_FPD_AXI_NOC1_transactor->ARCACHE(FPD_AXI_NOC1_arcache);
    mp_FPD_AXI_NOC1_transactor->ARPROT(FPD_AXI_NOC1_arprot);
    mp_FPD_AXI_NOC1_transactor->ARVALID(FPD_AXI_NOC1_arvalid);
    mp_FPD_AXI_NOC1_transactor->ARUSER(FPD_AXI_NOC1_aruser);
    mp_FPD_AXI_NOC1_transactor->ARREADY(FPD_AXI_NOC1_arready);
    mp_FPD_AXI_NOC1_transactor->RID(FPD_AXI_NOC1_rid);
    mp_FPD_AXI_NOC1_transactor->RDATA(FPD_AXI_NOC1_rdata);
    mp_FPD_AXI_NOC1_transactor->RRESP(FPD_AXI_NOC1_rresp);
    mp_FPD_AXI_NOC1_transactor->RLAST(FPD_AXI_NOC1_rlast);
    mp_FPD_AXI_NOC1_transactor->RVALID(FPD_AXI_NOC1_rvalid);
    mp_FPD_AXI_NOC1_transactor->RREADY(FPD_AXI_NOC1_rready);
    mp_FPD_AXI_NOC1_transactor->AWQOS(FPD_AXI_NOC1_awqos);
    mp_FPD_AXI_NOC1_transactor->ARQOS(FPD_AXI_NOC1_arqos);
    mp_FPD_AXI_NOC1_transactor->CLK(fpd_axi_noc1_clk);
    mp_FPD_AXI_NOC1_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC1' transactor sockets

    mp_impl->FPD_AXI_NOC1_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC1_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC1_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC1_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC2' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC2_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC2' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC2_transactor_param_props;
    FPD_AXI_NOC2_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC2_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC2_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC2_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC2_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC2_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC2_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc2_clk");
    FPD_AXI_NOC2_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC2_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC2_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC2_transactor_param_props.addString("INDEX", "2");

    mp_FPD_AXI_NOC2_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC2_transactor", FPD_AXI_NOC2_transactor_param_props);

    // FPD_AXI_NOC2' transactor ports

    mp_FPD_AXI_NOC2_transactor->AWID(FPD_AXI_NOC2_awid);
    mp_FPD_AXI_NOC2_transactor->AWADDR(FPD_AXI_NOC2_awaddr);
    mp_FPD_AXI_NOC2_transactor->AWLEN(FPD_AXI_NOC2_awlen);
    mp_FPD_AXI_NOC2_transactor->AWSIZE(FPD_AXI_NOC2_awsize);
    mp_FPD_AXI_NOC2_transactor->AWBURST(FPD_AXI_NOC2_awburst);
    mp_FPD_AXI_NOC2_transactor->AWLOCK(FPD_AXI_NOC2_awlock);
    mp_FPD_AXI_NOC2_transactor->AWCACHE(FPD_AXI_NOC2_awcache);
    mp_FPD_AXI_NOC2_transactor->AWPROT(FPD_AXI_NOC2_awprot);
    mp_FPD_AXI_NOC2_transactor->AWVALID(FPD_AXI_NOC2_awvalid);
    mp_FPD_AXI_NOC2_transactor->AWUSER(FPD_AXI_NOC2_awuser);
    mp_FPD_AXI_NOC2_transactor->AWREADY(FPD_AXI_NOC2_awready);
    mp_FPD_AXI_NOC2_transactor->WDATA(FPD_AXI_NOC2_wdata);
    mp_FPD_AXI_NOC2_transactor->WSTRB(FPD_AXI_NOC2_wstrb);
    mp_FPD_AXI_NOC2_transactor->WUSER(FPD_AXI_NOC2_wuser);
    mp_FPD_AXI_NOC2_transactor->WLAST(FPD_AXI_NOC2_wlast);
    mp_FPD_AXI_NOC2_transactor->WVALID(FPD_AXI_NOC2_wvalid);
    mp_FPD_AXI_NOC2_transactor->WREADY(FPD_AXI_NOC2_wready);
    mp_FPD_AXI_NOC2_transactor->BID(FPD_AXI_NOC2_bid);
    mp_FPD_AXI_NOC2_transactor->BRESP(FPD_AXI_NOC2_bresp);
    mp_FPD_AXI_NOC2_transactor->BVALID(FPD_AXI_NOC2_bvalid);
    mp_FPD_AXI_NOC2_transactor->BREADY(FPD_AXI_NOC2_bready);
    mp_FPD_AXI_NOC2_transactor->ARID(FPD_AXI_NOC2_arid);
    mp_FPD_AXI_NOC2_transactor->ARADDR(FPD_AXI_NOC2_araddr);
    mp_FPD_AXI_NOC2_transactor->ARLEN(FPD_AXI_NOC2_arlen);
    mp_FPD_AXI_NOC2_transactor->ARSIZE(FPD_AXI_NOC2_arsize);
    mp_FPD_AXI_NOC2_transactor->ARBURST(FPD_AXI_NOC2_arburst);
    mp_FPD_AXI_NOC2_transactor->ARLOCK(FPD_AXI_NOC2_arlock);
    mp_FPD_AXI_NOC2_transactor->ARCACHE(FPD_AXI_NOC2_arcache);
    mp_FPD_AXI_NOC2_transactor->ARPROT(FPD_AXI_NOC2_arprot);
    mp_FPD_AXI_NOC2_transactor->ARVALID(FPD_AXI_NOC2_arvalid);
    mp_FPD_AXI_NOC2_transactor->ARUSER(FPD_AXI_NOC2_aruser);
    mp_FPD_AXI_NOC2_transactor->ARREADY(FPD_AXI_NOC2_arready);
    mp_FPD_AXI_NOC2_transactor->RID(FPD_AXI_NOC2_rid);
    mp_FPD_AXI_NOC2_transactor->RDATA(FPD_AXI_NOC2_rdata);
    mp_FPD_AXI_NOC2_transactor->RRESP(FPD_AXI_NOC2_rresp);
    mp_FPD_AXI_NOC2_transactor->RLAST(FPD_AXI_NOC2_rlast);
    mp_FPD_AXI_NOC2_transactor->RVALID(FPD_AXI_NOC2_rvalid);
    mp_FPD_AXI_NOC2_transactor->RREADY(FPD_AXI_NOC2_rready);
    mp_FPD_AXI_NOC2_transactor->AWQOS(FPD_AXI_NOC2_awqos);
    mp_FPD_AXI_NOC2_transactor->ARQOS(FPD_AXI_NOC2_arqos);
    mp_FPD_AXI_NOC2_transactor->CLK(fpd_axi_noc2_clk);
    mp_FPD_AXI_NOC2_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC2' transactor sockets

    mp_impl->FPD_AXI_NOC2_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC2_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC2_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC2_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC3' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC3_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC3' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC3_transactor_param_props;
    FPD_AXI_NOC3_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC3_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC3_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC3_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC3_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC3_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC3_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc3_clk");
    FPD_AXI_NOC3_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC3_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC3_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC3_transactor_param_props.addString("INDEX", "3");

    mp_FPD_AXI_NOC3_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC3_transactor", FPD_AXI_NOC3_transactor_param_props);

    // FPD_AXI_NOC3' transactor ports

    mp_FPD_AXI_NOC3_transactor->AWID(FPD_AXI_NOC3_awid);
    mp_FPD_AXI_NOC3_transactor->AWADDR(FPD_AXI_NOC3_awaddr);
    mp_FPD_AXI_NOC3_transactor->AWLEN(FPD_AXI_NOC3_awlen);
    mp_FPD_AXI_NOC3_transactor->AWSIZE(FPD_AXI_NOC3_awsize);
    mp_FPD_AXI_NOC3_transactor->AWBURST(FPD_AXI_NOC3_awburst);
    mp_FPD_AXI_NOC3_transactor->AWLOCK(FPD_AXI_NOC3_awlock);
    mp_FPD_AXI_NOC3_transactor->AWCACHE(FPD_AXI_NOC3_awcache);
    mp_FPD_AXI_NOC3_transactor->AWPROT(FPD_AXI_NOC3_awprot);
    mp_FPD_AXI_NOC3_transactor->AWVALID(FPD_AXI_NOC3_awvalid);
    mp_FPD_AXI_NOC3_transactor->AWUSER(FPD_AXI_NOC3_awuser);
    mp_FPD_AXI_NOC3_transactor->AWREADY(FPD_AXI_NOC3_awready);
    mp_FPD_AXI_NOC3_transactor->WDATA(FPD_AXI_NOC3_wdata);
    mp_FPD_AXI_NOC3_transactor->WSTRB(FPD_AXI_NOC3_wstrb);
    mp_FPD_AXI_NOC3_transactor->WUSER(FPD_AXI_NOC3_wuser);
    mp_FPD_AXI_NOC3_transactor->WLAST(FPD_AXI_NOC3_wlast);
    mp_FPD_AXI_NOC3_transactor->WVALID(FPD_AXI_NOC3_wvalid);
    mp_FPD_AXI_NOC3_transactor->WREADY(FPD_AXI_NOC3_wready);
    mp_FPD_AXI_NOC3_transactor->BID(FPD_AXI_NOC3_bid);
    mp_FPD_AXI_NOC3_transactor->BRESP(FPD_AXI_NOC3_bresp);
    mp_FPD_AXI_NOC3_transactor->BVALID(FPD_AXI_NOC3_bvalid);
    mp_FPD_AXI_NOC3_transactor->BREADY(FPD_AXI_NOC3_bready);
    mp_FPD_AXI_NOC3_transactor->ARID(FPD_AXI_NOC3_arid);
    mp_FPD_AXI_NOC3_transactor->ARADDR(FPD_AXI_NOC3_araddr);
    mp_FPD_AXI_NOC3_transactor->ARLEN(FPD_AXI_NOC3_arlen);
    mp_FPD_AXI_NOC3_transactor->ARSIZE(FPD_AXI_NOC3_arsize);
    mp_FPD_AXI_NOC3_transactor->ARBURST(FPD_AXI_NOC3_arburst);
    mp_FPD_AXI_NOC3_transactor->ARLOCK(FPD_AXI_NOC3_arlock);
    mp_FPD_AXI_NOC3_transactor->ARCACHE(FPD_AXI_NOC3_arcache);
    mp_FPD_AXI_NOC3_transactor->ARPROT(FPD_AXI_NOC3_arprot);
    mp_FPD_AXI_NOC3_transactor->ARVALID(FPD_AXI_NOC3_arvalid);
    mp_FPD_AXI_NOC3_transactor->ARUSER(FPD_AXI_NOC3_aruser);
    mp_FPD_AXI_NOC3_transactor->ARREADY(FPD_AXI_NOC3_arready);
    mp_FPD_AXI_NOC3_transactor->RID(FPD_AXI_NOC3_rid);
    mp_FPD_AXI_NOC3_transactor->RDATA(FPD_AXI_NOC3_rdata);
    mp_FPD_AXI_NOC3_transactor->RRESP(FPD_AXI_NOC3_rresp);
    mp_FPD_AXI_NOC3_transactor->RLAST(FPD_AXI_NOC3_rlast);
    mp_FPD_AXI_NOC3_transactor->RVALID(FPD_AXI_NOC3_rvalid);
    mp_FPD_AXI_NOC3_transactor->RREADY(FPD_AXI_NOC3_rready);
    mp_FPD_AXI_NOC3_transactor->AWQOS(FPD_AXI_NOC3_awqos);
    mp_FPD_AXI_NOC3_transactor->ARQOS(FPD_AXI_NOC3_arqos);
    mp_FPD_AXI_NOC3_transactor->CLK(fpd_axi_noc3_clk);
    mp_FPD_AXI_NOC3_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC3' transactor sockets

    mp_impl->FPD_AXI_NOC3_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC3_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC3_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC3_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC4' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC4_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC4' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC4_transactor_param_props;
    FPD_AXI_NOC4_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC4_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC4_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC4_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC4_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC4_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC4_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc4_clk");
    FPD_AXI_NOC4_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC4_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC4_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC4_transactor_param_props.addString("INDEX", "4");

    mp_FPD_AXI_NOC4_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC4_transactor", FPD_AXI_NOC4_transactor_param_props);

    // FPD_AXI_NOC4' transactor ports

    mp_FPD_AXI_NOC4_transactor->AWID(FPD_AXI_NOC4_awid);
    mp_FPD_AXI_NOC4_transactor->AWADDR(FPD_AXI_NOC4_awaddr);
    mp_FPD_AXI_NOC4_transactor->AWLEN(FPD_AXI_NOC4_awlen);
    mp_FPD_AXI_NOC4_transactor->AWSIZE(FPD_AXI_NOC4_awsize);
    mp_FPD_AXI_NOC4_transactor->AWBURST(FPD_AXI_NOC4_awburst);
    mp_FPD_AXI_NOC4_transactor->AWLOCK(FPD_AXI_NOC4_awlock);
    mp_FPD_AXI_NOC4_transactor->AWCACHE(FPD_AXI_NOC4_awcache);
    mp_FPD_AXI_NOC4_transactor->AWPROT(FPD_AXI_NOC4_awprot);
    mp_FPD_AXI_NOC4_transactor->AWVALID(FPD_AXI_NOC4_awvalid);
    mp_FPD_AXI_NOC4_transactor->AWUSER(FPD_AXI_NOC4_awuser);
    mp_FPD_AXI_NOC4_transactor->AWREADY(FPD_AXI_NOC4_awready);
    mp_FPD_AXI_NOC4_transactor->WDATA(FPD_AXI_NOC4_wdata);
    mp_FPD_AXI_NOC4_transactor->WSTRB(FPD_AXI_NOC4_wstrb);
    mp_FPD_AXI_NOC4_transactor->WUSER(FPD_AXI_NOC4_wuser);
    mp_FPD_AXI_NOC4_transactor->WLAST(FPD_AXI_NOC4_wlast);
    mp_FPD_AXI_NOC4_transactor->WVALID(FPD_AXI_NOC4_wvalid);
    mp_FPD_AXI_NOC4_transactor->WREADY(FPD_AXI_NOC4_wready);
    mp_FPD_AXI_NOC4_transactor->BID(FPD_AXI_NOC4_bid);
    mp_FPD_AXI_NOC4_transactor->BRESP(FPD_AXI_NOC4_bresp);
    mp_FPD_AXI_NOC4_transactor->BVALID(FPD_AXI_NOC4_bvalid);
    mp_FPD_AXI_NOC4_transactor->BREADY(FPD_AXI_NOC4_bready);
    mp_FPD_AXI_NOC4_transactor->ARID(FPD_AXI_NOC4_arid);
    mp_FPD_AXI_NOC4_transactor->ARADDR(FPD_AXI_NOC4_araddr);
    mp_FPD_AXI_NOC4_transactor->ARLEN(FPD_AXI_NOC4_arlen);
    mp_FPD_AXI_NOC4_transactor->ARSIZE(FPD_AXI_NOC4_arsize);
    mp_FPD_AXI_NOC4_transactor->ARBURST(FPD_AXI_NOC4_arburst);
    mp_FPD_AXI_NOC4_transactor->ARLOCK(FPD_AXI_NOC4_arlock);
    mp_FPD_AXI_NOC4_transactor->ARCACHE(FPD_AXI_NOC4_arcache);
    mp_FPD_AXI_NOC4_transactor->ARPROT(FPD_AXI_NOC4_arprot);
    mp_FPD_AXI_NOC4_transactor->ARVALID(FPD_AXI_NOC4_arvalid);
    mp_FPD_AXI_NOC4_transactor->ARUSER(FPD_AXI_NOC4_aruser);
    mp_FPD_AXI_NOC4_transactor->ARREADY(FPD_AXI_NOC4_arready);
    mp_FPD_AXI_NOC4_transactor->RID(FPD_AXI_NOC4_rid);
    mp_FPD_AXI_NOC4_transactor->RDATA(FPD_AXI_NOC4_rdata);
    mp_FPD_AXI_NOC4_transactor->RRESP(FPD_AXI_NOC4_rresp);
    mp_FPD_AXI_NOC4_transactor->RLAST(FPD_AXI_NOC4_rlast);
    mp_FPD_AXI_NOC4_transactor->RVALID(FPD_AXI_NOC4_rvalid);
    mp_FPD_AXI_NOC4_transactor->RREADY(FPD_AXI_NOC4_rready);
    mp_FPD_AXI_NOC4_transactor->AWQOS(FPD_AXI_NOC4_awqos);
    mp_FPD_AXI_NOC4_transactor->ARQOS(FPD_AXI_NOC4_arqos);
    mp_FPD_AXI_NOC4_transactor->CLK(fpd_axi_noc4_clk);
    mp_FPD_AXI_NOC4_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC4' transactor sockets

    mp_impl->FPD_AXI_NOC4_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC4_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC4_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC4_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC5' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC5_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC5' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC5_transactor_param_props;
    FPD_AXI_NOC5_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC5_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC5_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC5_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC5_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC5_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC5_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc5_clk");
    FPD_AXI_NOC5_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC5_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC5_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC5_transactor_param_props.addString("INDEX", "5");

    mp_FPD_AXI_NOC5_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC5_transactor", FPD_AXI_NOC5_transactor_param_props);

    // FPD_AXI_NOC5' transactor ports

    mp_FPD_AXI_NOC5_transactor->AWID(FPD_AXI_NOC5_awid);
    mp_FPD_AXI_NOC5_transactor->AWADDR(FPD_AXI_NOC5_awaddr);
    mp_FPD_AXI_NOC5_transactor->AWLEN(FPD_AXI_NOC5_awlen);
    mp_FPD_AXI_NOC5_transactor->AWSIZE(FPD_AXI_NOC5_awsize);
    mp_FPD_AXI_NOC5_transactor->AWBURST(FPD_AXI_NOC5_awburst);
    mp_FPD_AXI_NOC5_transactor->AWLOCK(FPD_AXI_NOC5_awlock);
    mp_FPD_AXI_NOC5_transactor->AWCACHE(FPD_AXI_NOC5_awcache);
    mp_FPD_AXI_NOC5_transactor->AWPROT(FPD_AXI_NOC5_awprot);
    mp_FPD_AXI_NOC5_transactor->AWVALID(FPD_AXI_NOC5_awvalid);
    mp_FPD_AXI_NOC5_transactor->AWUSER(FPD_AXI_NOC5_awuser);
    mp_FPD_AXI_NOC5_transactor->AWREADY(FPD_AXI_NOC5_awready);
    mp_FPD_AXI_NOC5_transactor->WDATA(FPD_AXI_NOC5_wdata);
    mp_FPD_AXI_NOC5_transactor->WSTRB(FPD_AXI_NOC5_wstrb);
    mp_FPD_AXI_NOC5_transactor->WUSER(FPD_AXI_NOC5_wuser);
    mp_FPD_AXI_NOC5_transactor->WLAST(FPD_AXI_NOC5_wlast);
    mp_FPD_AXI_NOC5_transactor->WVALID(FPD_AXI_NOC5_wvalid);
    mp_FPD_AXI_NOC5_transactor->WREADY(FPD_AXI_NOC5_wready);
    mp_FPD_AXI_NOC5_transactor->BID(FPD_AXI_NOC5_bid);
    mp_FPD_AXI_NOC5_transactor->BRESP(FPD_AXI_NOC5_bresp);
    mp_FPD_AXI_NOC5_transactor->BVALID(FPD_AXI_NOC5_bvalid);
    mp_FPD_AXI_NOC5_transactor->BREADY(FPD_AXI_NOC5_bready);
    mp_FPD_AXI_NOC5_transactor->ARID(FPD_AXI_NOC5_arid);
    mp_FPD_AXI_NOC5_transactor->ARADDR(FPD_AXI_NOC5_araddr);
    mp_FPD_AXI_NOC5_transactor->ARLEN(FPD_AXI_NOC5_arlen);
    mp_FPD_AXI_NOC5_transactor->ARSIZE(FPD_AXI_NOC5_arsize);
    mp_FPD_AXI_NOC5_transactor->ARBURST(FPD_AXI_NOC5_arburst);
    mp_FPD_AXI_NOC5_transactor->ARLOCK(FPD_AXI_NOC5_arlock);
    mp_FPD_AXI_NOC5_transactor->ARCACHE(FPD_AXI_NOC5_arcache);
    mp_FPD_AXI_NOC5_transactor->ARPROT(FPD_AXI_NOC5_arprot);
    mp_FPD_AXI_NOC5_transactor->ARVALID(FPD_AXI_NOC5_arvalid);
    mp_FPD_AXI_NOC5_transactor->ARUSER(FPD_AXI_NOC5_aruser);
    mp_FPD_AXI_NOC5_transactor->ARREADY(FPD_AXI_NOC5_arready);
    mp_FPD_AXI_NOC5_transactor->RID(FPD_AXI_NOC5_rid);
    mp_FPD_AXI_NOC5_transactor->RDATA(FPD_AXI_NOC5_rdata);
    mp_FPD_AXI_NOC5_transactor->RRESP(FPD_AXI_NOC5_rresp);
    mp_FPD_AXI_NOC5_transactor->RLAST(FPD_AXI_NOC5_rlast);
    mp_FPD_AXI_NOC5_transactor->RVALID(FPD_AXI_NOC5_rvalid);
    mp_FPD_AXI_NOC5_transactor->RREADY(FPD_AXI_NOC5_rready);
    mp_FPD_AXI_NOC5_transactor->AWQOS(FPD_AXI_NOC5_awqos);
    mp_FPD_AXI_NOC5_transactor->ARQOS(FPD_AXI_NOC5_arqos);
    mp_FPD_AXI_NOC5_transactor->CLK(fpd_axi_noc5_clk);
    mp_FPD_AXI_NOC5_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC5' transactor sockets

    mp_impl->FPD_AXI_NOC5_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC5_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC5_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC5_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC6' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC6_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC6' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC6_transactor_param_props;
    FPD_AXI_NOC6_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC6_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC6_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC6_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC6_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC6_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC6_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc6_clk");
    FPD_AXI_NOC6_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC6_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC6_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC6_transactor_param_props.addString("INDEX", "6");

    mp_FPD_AXI_NOC6_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC6_transactor", FPD_AXI_NOC6_transactor_param_props);

    // FPD_AXI_NOC6' transactor ports

    mp_FPD_AXI_NOC6_transactor->AWID(FPD_AXI_NOC6_awid);
    mp_FPD_AXI_NOC6_transactor->AWADDR(FPD_AXI_NOC6_awaddr);
    mp_FPD_AXI_NOC6_transactor->AWLEN(FPD_AXI_NOC6_awlen);
    mp_FPD_AXI_NOC6_transactor->AWSIZE(FPD_AXI_NOC6_awsize);
    mp_FPD_AXI_NOC6_transactor->AWBURST(FPD_AXI_NOC6_awburst);
    mp_FPD_AXI_NOC6_transactor->AWLOCK(FPD_AXI_NOC6_awlock);
    mp_FPD_AXI_NOC6_transactor->AWCACHE(FPD_AXI_NOC6_awcache);
    mp_FPD_AXI_NOC6_transactor->AWPROT(FPD_AXI_NOC6_awprot);
    mp_FPD_AXI_NOC6_transactor->AWVALID(FPD_AXI_NOC6_awvalid);
    mp_FPD_AXI_NOC6_transactor->AWUSER(FPD_AXI_NOC6_awuser);
    mp_FPD_AXI_NOC6_transactor->AWREADY(FPD_AXI_NOC6_awready);
    mp_FPD_AXI_NOC6_transactor->WDATA(FPD_AXI_NOC6_wdata);
    mp_FPD_AXI_NOC6_transactor->WSTRB(FPD_AXI_NOC6_wstrb);
    mp_FPD_AXI_NOC6_transactor->WUSER(FPD_AXI_NOC6_wuser);
    mp_FPD_AXI_NOC6_transactor->WLAST(FPD_AXI_NOC6_wlast);
    mp_FPD_AXI_NOC6_transactor->WVALID(FPD_AXI_NOC6_wvalid);
    mp_FPD_AXI_NOC6_transactor->WREADY(FPD_AXI_NOC6_wready);
    mp_FPD_AXI_NOC6_transactor->BID(FPD_AXI_NOC6_bid);
    mp_FPD_AXI_NOC6_transactor->BRESP(FPD_AXI_NOC6_bresp);
    mp_FPD_AXI_NOC6_transactor->BVALID(FPD_AXI_NOC6_bvalid);
    mp_FPD_AXI_NOC6_transactor->BREADY(FPD_AXI_NOC6_bready);
    mp_FPD_AXI_NOC6_transactor->ARID(FPD_AXI_NOC6_arid);
    mp_FPD_AXI_NOC6_transactor->ARADDR(FPD_AXI_NOC6_araddr);
    mp_FPD_AXI_NOC6_transactor->ARLEN(FPD_AXI_NOC6_arlen);
    mp_FPD_AXI_NOC6_transactor->ARSIZE(FPD_AXI_NOC6_arsize);
    mp_FPD_AXI_NOC6_transactor->ARBURST(FPD_AXI_NOC6_arburst);
    mp_FPD_AXI_NOC6_transactor->ARLOCK(FPD_AXI_NOC6_arlock);
    mp_FPD_AXI_NOC6_transactor->ARCACHE(FPD_AXI_NOC6_arcache);
    mp_FPD_AXI_NOC6_transactor->ARPROT(FPD_AXI_NOC6_arprot);
    mp_FPD_AXI_NOC6_transactor->ARVALID(FPD_AXI_NOC6_arvalid);
    mp_FPD_AXI_NOC6_transactor->ARUSER(FPD_AXI_NOC6_aruser);
    mp_FPD_AXI_NOC6_transactor->ARREADY(FPD_AXI_NOC6_arready);
    mp_FPD_AXI_NOC6_transactor->RID(FPD_AXI_NOC6_rid);
    mp_FPD_AXI_NOC6_transactor->RDATA(FPD_AXI_NOC6_rdata);
    mp_FPD_AXI_NOC6_transactor->RRESP(FPD_AXI_NOC6_rresp);
    mp_FPD_AXI_NOC6_transactor->RLAST(FPD_AXI_NOC6_rlast);
    mp_FPD_AXI_NOC6_transactor->RVALID(FPD_AXI_NOC6_rvalid);
    mp_FPD_AXI_NOC6_transactor->RREADY(FPD_AXI_NOC6_rready);
    mp_FPD_AXI_NOC6_transactor->AWQOS(FPD_AXI_NOC6_awqos);
    mp_FPD_AXI_NOC6_transactor->ARQOS(FPD_AXI_NOC6_arqos);
    mp_FPD_AXI_NOC6_transactor->CLK(fpd_axi_noc6_clk);
    mp_FPD_AXI_NOC6_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC6' transactor sockets

    mp_impl->FPD_AXI_NOC6_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC6_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC6_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC6_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC7' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC7_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC7' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC7_transactor_param_props;
    FPD_AXI_NOC7_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC7_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC7_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC7_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC7_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC7_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC7_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc7_clk");
    FPD_AXI_NOC7_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC7_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC7_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC7_transactor_param_props.addString("INDEX", "7");

    mp_FPD_AXI_NOC7_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC7_transactor", FPD_AXI_NOC7_transactor_param_props);

    // FPD_AXI_NOC7' transactor ports

    mp_FPD_AXI_NOC7_transactor->AWID(FPD_AXI_NOC7_awid);
    mp_FPD_AXI_NOC7_transactor->AWADDR(FPD_AXI_NOC7_awaddr);
    mp_FPD_AXI_NOC7_transactor->AWLEN(FPD_AXI_NOC7_awlen);
    mp_FPD_AXI_NOC7_transactor->AWSIZE(FPD_AXI_NOC7_awsize);
    mp_FPD_AXI_NOC7_transactor->AWBURST(FPD_AXI_NOC7_awburst);
    mp_FPD_AXI_NOC7_transactor->AWLOCK(FPD_AXI_NOC7_awlock);
    mp_FPD_AXI_NOC7_transactor->AWCACHE(FPD_AXI_NOC7_awcache);
    mp_FPD_AXI_NOC7_transactor->AWPROT(FPD_AXI_NOC7_awprot);
    mp_FPD_AXI_NOC7_transactor->AWVALID(FPD_AXI_NOC7_awvalid);
    mp_FPD_AXI_NOC7_transactor->AWUSER(FPD_AXI_NOC7_awuser);
    mp_FPD_AXI_NOC7_transactor->AWREADY(FPD_AXI_NOC7_awready);
    mp_FPD_AXI_NOC7_transactor->WDATA(FPD_AXI_NOC7_wdata);
    mp_FPD_AXI_NOC7_transactor->WSTRB(FPD_AXI_NOC7_wstrb);
    mp_FPD_AXI_NOC7_transactor->WUSER(FPD_AXI_NOC7_wuser);
    mp_FPD_AXI_NOC7_transactor->WLAST(FPD_AXI_NOC7_wlast);
    mp_FPD_AXI_NOC7_transactor->WVALID(FPD_AXI_NOC7_wvalid);
    mp_FPD_AXI_NOC7_transactor->WREADY(FPD_AXI_NOC7_wready);
    mp_FPD_AXI_NOC7_transactor->BID(FPD_AXI_NOC7_bid);
    mp_FPD_AXI_NOC7_transactor->BRESP(FPD_AXI_NOC7_bresp);
    mp_FPD_AXI_NOC7_transactor->BVALID(FPD_AXI_NOC7_bvalid);
    mp_FPD_AXI_NOC7_transactor->BREADY(FPD_AXI_NOC7_bready);
    mp_FPD_AXI_NOC7_transactor->ARID(FPD_AXI_NOC7_arid);
    mp_FPD_AXI_NOC7_transactor->ARADDR(FPD_AXI_NOC7_araddr);
    mp_FPD_AXI_NOC7_transactor->ARLEN(FPD_AXI_NOC7_arlen);
    mp_FPD_AXI_NOC7_transactor->ARSIZE(FPD_AXI_NOC7_arsize);
    mp_FPD_AXI_NOC7_transactor->ARBURST(FPD_AXI_NOC7_arburst);
    mp_FPD_AXI_NOC7_transactor->ARLOCK(FPD_AXI_NOC7_arlock);
    mp_FPD_AXI_NOC7_transactor->ARCACHE(FPD_AXI_NOC7_arcache);
    mp_FPD_AXI_NOC7_transactor->ARPROT(FPD_AXI_NOC7_arprot);
    mp_FPD_AXI_NOC7_transactor->ARVALID(FPD_AXI_NOC7_arvalid);
    mp_FPD_AXI_NOC7_transactor->ARUSER(FPD_AXI_NOC7_aruser);
    mp_FPD_AXI_NOC7_transactor->ARREADY(FPD_AXI_NOC7_arready);
    mp_FPD_AXI_NOC7_transactor->RID(FPD_AXI_NOC7_rid);
    mp_FPD_AXI_NOC7_transactor->RDATA(FPD_AXI_NOC7_rdata);
    mp_FPD_AXI_NOC7_transactor->RRESP(FPD_AXI_NOC7_rresp);
    mp_FPD_AXI_NOC7_transactor->RLAST(FPD_AXI_NOC7_rlast);
    mp_FPD_AXI_NOC7_transactor->RVALID(FPD_AXI_NOC7_rvalid);
    mp_FPD_AXI_NOC7_transactor->RREADY(FPD_AXI_NOC7_rready);
    mp_FPD_AXI_NOC7_transactor->AWQOS(FPD_AXI_NOC7_awqos);
    mp_FPD_AXI_NOC7_transactor->ARQOS(FPD_AXI_NOC7_arqos);
    mp_FPD_AXI_NOC7_transactor->CLK(fpd_axi_noc7_clk);
    mp_FPD_AXI_NOC7_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC7' transactor sockets

    mp_impl->FPD_AXI_NOC7_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC7_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC7_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC7_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'LPD_AXI_NOC0' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "LPD_AXI_NOC0_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'LPD_AXI_NOC0' transactor parameters
    xsc::common_cpp::properties LPD_AXI_NOC0_transactor_param_props;
    LPD_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    LPD_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "874991272");
    LPD_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    LPD_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    LPD_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    LPD_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    LPD_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_lpd_axi_noc0_clk");
    LPD_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    LPD_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_rpu");
    LPD_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_RPU_TO_NOC_NMU");
    LPD_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_LPD_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,1,1,16,1>("LPD_AXI_NOC0_transactor", LPD_AXI_NOC0_transactor_param_props);

    // LPD_AXI_NOC0' transactor ports

    mp_LPD_AXI_NOC0_transactor->AWID(LPD_AXI_NOC0_awid);
    mp_LPD_AXI_NOC0_transactor->AWADDR(LPD_AXI_NOC0_awaddr);
    mp_LPD_AXI_NOC0_transactor->AWLEN(LPD_AXI_NOC0_awlen);
    mp_LPD_AXI_NOC0_transactor->AWSIZE(LPD_AXI_NOC0_awsize);
    mp_LPD_AXI_NOC0_transactor->AWBURST(LPD_AXI_NOC0_awburst);
    mp_LPD_AXI_NOC0_transactor->AWLOCK(LPD_AXI_NOC0_awlock);
    mp_LPD_AXI_NOC0_transactor->AWCACHE(LPD_AXI_NOC0_awcache);
    mp_LPD_AXI_NOC0_transactor->AWPROT(LPD_AXI_NOC0_awprot);
    mp_LPD_AXI_NOC0_transactor->AWVALID(LPD_AXI_NOC0_awvalid);
    mp_LPD_AXI_NOC0_transactor->AWUSER(LPD_AXI_NOC0_awuser);
    mp_LPD_AXI_NOC0_transactor->AWREADY(LPD_AXI_NOC0_awready);
    mp_LPD_AXI_NOC0_transactor->WDATA(LPD_AXI_NOC0_wdata);
    mp_LPD_AXI_NOC0_transactor->WSTRB(LPD_AXI_NOC0_wstrb);
    mp_LPD_AXI_NOC0_transactor->WLAST(LPD_AXI_NOC0_wlast);
    mp_LPD_AXI_NOC0_transactor->WVALID(LPD_AXI_NOC0_wvalid);
    mp_LPD_AXI_NOC0_transactor->WREADY(LPD_AXI_NOC0_wready);
    mp_LPD_AXI_NOC0_transactor->BID(LPD_AXI_NOC0_bid);
    mp_LPD_AXI_NOC0_transactor->BRESP(LPD_AXI_NOC0_bresp);
    mp_LPD_AXI_NOC0_transactor->BVALID(LPD_AXI_NOC0_bvalid);
    mp_LPD_AXI_NOC0_transactor->BREADY(LPD_AXI_NOC0_bready);
    mp_LPD_AXI_NOC0_transactor->ARID(LPD_AXI_NOC0_arid);
    mp_LPD_AXI_NOC0_transactor->ARADDR(LPD_AXI_NOC0_araddr);
    mp_LPD_AXI_NOC0_transactor->ARLEN(LPD_AXI_NOC0_arlen);
    mp_LPD_AXI_NOC0_transactor->ARSIZE(LPD_AXI_NOC0_arsize);
    mp_LPD_AXI_NOC0_transactor->ARBURST(LPD_AXI_NOC0_arburst);
    mp_LPD_AXI_NOC0_transactor->ARLOCK(LPD_AXI_NOC0_arlock);
    mp_LPD_AXI_NOC0_transactor->ARCACHE(LPD_AXI_NOC0_arcache);
    mp_LPD_AXI_NOC0_transactor->ARPROT(LPD_AXI_NOC0_arprot);
    mp_LPD_AXI_NOC0_transactor->ARVALID(LPD_AXI_NOC0_arvalid);
    mp_LPD_AXI_NOC0_transactor->ARUSER(LPD_AXI_NOC0_aruser);
    mp_LPD_AXI_NOC0_transactor->ARREADY(LPD_AXI_NOC0_arready);
    mp_LPD_AXI_NOC0_transactor->RID(LPD_AXI_NOC0_rid);
    mp_LPD_AXI_NOC0_transactor->RDATA(LPD_AXI_NOC0_rdata);
    mp_LPD_AXI_NOC0_transactor->RRESP(LPD_AXI_NOC0_rresp);
    mp_LPD_AXI_NOC0_transactor->RLAST(LPD_AXI_NOC0_rlast);
    mp_LPD_AXI_NOC0_transactor->RVALID(LPD_AXI_NOC0_rvalid);
    mp_LPD_AXI_NOC0_transactor->RREADY(LPD_AXI_NOC0_rready);
    mp_LPD_AXI_NOC0_transactor->AWQOS(LPD_AXI_NOC0_awqos);
    mp_LPD_AXI_NOC0_transactor->ARQOS(LPD_AXI_NOC0_arqos);
    mp_LPD_AXI_NOC0_transactor->CLK(lpd_axi_noc0_clk);
    mp_LPD_AXI_NOC0_transactor->RST(pl0_resetn);

    // LPD_AXI_NOC0' transactor sockets

    mp_impl->LPD_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_LPD_AXI_NOC0_transactor->rd_socket));
    mp_impl->LPD_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_LPD_AXI_NOC0_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'PMC_AXI_NOC0' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "PMC_AXI_NOC0_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'PMC_AXI_NOC0' transactor parameters
    xsc::common_cpp::properties PMC_AXI_NOC0_transactor_param_props;
    PMC_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    PMC_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "460000000");
    PMC_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    PMC_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    PMC_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    PMC_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    PMC_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    PMC_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_pmc_axi_noc0_clk");
    PMC_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    PMC_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_pmc");
    PMC_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_PMC_TO_NOC_NMU");
    PMC_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_PMC_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,16,16,16>("PMC_AXI_NOC0_transactor", PMC_AXI_NOC0_transactor_param_props);

    // PMC_AXI_NOC0' transactor ports

    mp_PMC_AXI_NOC0_transactor->ARADDR(PMC_AXI_NOC0_araddr);
    mp_PMC_AXI_NOC0_transactor->ARBURST(PMC_AXI_NOC0_arburst);
    mp_PMC_AXI_NOC0_transactor->ARCACHE(PMC_AXI_NOC0_arcache);
    mp_PMC_AXI_NOC0_transactor->ARID(PMC_AXI_NOC0_arid);
    mp_PMC_AXI_NOC0_transactor->ARLEN(PMC_AXI_NOC0_arlen);
    mp_PMC_AXI_NOC0_transactor->ARLOCK(PMC_AXI_NOC0_arlock);
    mp_PMC_AXI_NOC0_transactor->ARPROT(PMC_AXI_NOC0_arprot);
    mp_PMC_AXI_NOC0_transactor->ARQOS(PMC_AXI_NOC0_arqos);
    mp_PMC_AXI_NOC0_transactor->ARREGION(PMC_AXI_NOC0_arregion);
    mp_PMC_AXI_NOC0_transactor->ARSIZE(PMC_AXI_NOC0_arsize);
    mp_PMC_AXI_NOC0_transactor->ARUSER(PMC_AXI_NOC0_aruser);
    mp_PMC_AXI_NOC0_transactor->ARVALID(PMC_AXI_NOC0_arvalid);
    mp_PMC_AXI_NOC0_transactor->AWADDR(PMC_AXI_NOC0_awaddr);
    mp_PMC_AXI_NOC0_transactor->AWBURST(PMC_AXI_NOC0_awburst);
    mp_PMC_AXI_NOC0_transactor->AWCACHE(PMC_AXI_NOC0_awcache);
    mp_PMC_AXI_NOC0_transactor->AWID(PMC_AXI_NOC0_awid);
    mp_PMC_AXI_NOC0_transactor->AWLEN(PMC_AXI_NOC0_awlen);
    mp_PMC_AXI_NOC0_transactor->AWLOCK(PMC_AXI_NOC0_awlock);
    mp_PMC_AXI_NOC0_transactor->AWPROT(PMC_AXI_NOC0_awprot);
    mp_PMC_AXI_NOC0_transactor->AWQOS(PMC_AXI_NOC0_awqos);
    mp_PMC_AXI_NOC0_transactor->AWREGION(PMC_AXI_NOC0_awregion);
    mp_PMC_AXI_NOC0_transactor->AWSIZE(PMC_AXI_NOC0_awsize);
    mp_PMC_AXI_NOC0_transactor->AWUSER(PMC_AXI_NOC0_awuser);
    mp_PMC_AXI_NOC0_transactor->AWVALID(PMC_AXI_NOC0_awvalid);
    mp_PMC_AXI_NOC0_transactor->BREADY(PMC_AXI_NOC0_bready);
    mp_PMC_AXI_NOC0_transactor->RREADY(PMC_AXI_NOC0_rready);
    mp_PMC_AXI_NOC0_transactor->WDATA(PMC_AXI_NOC0_wdata);
    mp_PMC_AXI_NOC0_transactor->WLAST(PMC_AXI_NOC0_wlast);
    mp_PMC_AXI_NOC0_transactor->WSTRB(PMC_AXI_NOC0_wstrb);
    mp_PMC_AXI_NOC0_transactor->WUSER(PMC_AXI_NOC0_wuser);
    mp_PMC_AXI_NOC0_transactor->WVALID(PMC_AXI_NOC0_wvalid);
    mp_PMC_AXI_NOC0_transactor->ARREADY(PMC_AXI_NOC0_arready);
    mp_PMC_AXI_NOC0_transactor->AWREADY(PMC_AXI_NOC0_awready);
    mp_PMC_AXI_NOC0_transactor->BID(PMC_AXI_NOC0_bid);
    mp_PMC_AXI_NOC0_transactor->BRESP(PMC_AXI_NOC0_bresp);
    mp_PMC_AXI_NOC0_transactor->BUSER(PMC_AXI_NOC0_buser);
    mp_PMC_AXI_NOC0_transactor->BVALID(PMC_AXI_NOC0_bvalid);
    mp_PMC_AXI_NOC0_transactor->RDATA(PMC_AXI_NOC0_rdata);
    mp_PMC_AXI_NOC0_transactor->RID(PMC_AXI_NOC0_rid);
    mp_PMC_AXI_NOC0_transactor->RLAST(PMC_AXI_NOC0_rlast);
    mp_PMC_AXI_NOC0_transactor->RRESP(PMC_AXI_NOC0_rresp);
    mp_PMC_AXI_NOC0_transactor->RUSER(PMC_AXI_NOC0_ruser);
    mp_PMC_AXI_NOC0_transactor->RVALID(PMC_AXI_NOC0_rvalid);
    mp_PMC_AXI_NOC0_transactor->WREADY(PMC_AXI_NOC0_wready);
    mp_PMC_AXI_NOC0_transactor->CLK(pmc_axi_noc0_clk);
    mp_PMC_AXI_NOC0_transactor->RST(pl0_resetn);

    // PMC_AXI_NOC0' transactor sockets

    mp_impl->PMC_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_PMC_AXI_NOC0_transactor->rd_socket));
    mp_impl->PMC_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_PMC_AXI_NOC0_transactor->wr_socket));
  }
  else
  {
  }

}

#endif // XM_SYSTEMC




#ifdef RIVIERA
top_led_ps_wizard_0_1::top_led_ps_wizard_0_1(const sc_core::sc_module_name& nm) : top_led_ps_wizard_0_1_sc(nm), pl0_ref_clk("pl0_ref_clk"), pl0_resetn("pl0_resetn"), fpd_axi_noc0_clk("fpd_axi_noc0_clk"), fpd_axi_noc1_clk("fpd_axi_noc1_clk"), fpd_axi_noc2_clk("fpd_axi_noc2_clk"), fpd_axi_noc3_clk("fpd_axi_noc3_clk"), fpd_axi_noc4_clk("fpd_axi_noc4_clk"), fpd_axi_noc5_clk("fpd_axi_noc5_clk"), fpd_axi_noc6_clk("fpd_axi_noc6_clk"), fpd_axi_noc7_clk("fpd_axi_noc7_clk"), lpd_axi_noc0_clk("lpd_axi_noc0_clk"), pmc_axi_noc0_clk("pmc_axi_noc0_clk"), FPD_AXI_NOC0_awid("FPD_AXI_NOC0_awid"), FPD_AXI_NOC0_awaddr("FPD_AXI_NOC0_awaddr"), FPD_AXI_NOC0_awlen("FPD_AXI_NOC0_awlen"), FPD_AXI_NOC0_awsize("FPD_AXI_NOC0_awsize"), FPD_AXI_NOC0_awburst("FPD_AXI_NOC0_awburst"), FPD_AXI_NOC0_awlock("FPD_AXI_NOC0_awlock"), FPD_AXI_NOC0_awcache("FPD_AXI_NOC0_awcache"), FPD_AXI_NOC0_awprot("FPD_AXI_NOC0_awprot"), FPD_AXI_NOC0_awvalid("FPD_AXI_NOC0_awvalid"), FPD_AXI_NOC0_awuser("FPD_AXI_NOC0_awuser"), FPD_AXI_NOC0_awready("FPD_AXI_NOC0_awready"), FPD_AXI_NOC0_wdata("FPD_AXI_NOC0_wdata"), FPD_AXI_NOC0_wstrb("FPD_AXI_NOC0_wstrb"), FPD_AXI_NOC0_wuser("FPD_AXI_NOC0_wuser"), FPD_AXI_NOC0_wlast("FPD_AXI_NOC0_wlast"), FPD_AXI_NOC0_wvalid("FPD_AXI_NOC0_wvalid"), FPD_AXI_NOC0_wready("FPD_AXI_NOC0_wready"), FPD_AXI_NOC0_bid("FPD_AXI_NOC0_bid"), FPD_AXI_NOC0_bresp("FPD_AXI_NOC0_bresp"), FPD_AXI_NOC0_bvalid("FPD_AXI_NOC0_bvalid"), FPD_AXI_NOC0_bready("FPD_AXI_NOC0_bready"), FPD_AXI_NOC0_arid("FPD_AXI_NOC0_arid"), FPD_AXI_NOC0_araddr("FPD_AXI_NOC0_araddr"), FPD_AXI_NOC0_arlen("FPD_AXI_NOC0_arlen"), FPD_AXI_NOC0_arsize("FPD_AXI_NOC0_arsize"), FPD_AXI_NOC0_arburst("FPD_AXI_NOC0_arburst"), FPD_AXI_NOC0_arlock("FPD_AXI_NOC0_arlock"), FPD_AXI_NOC0_arcache("FPD_AXI_NOC0_arcache"), FPD_AXI_NOC0_arprot("FPD_AXI_NOC0_arprot"), FPD_AXI_NOC0_arvalid("FPD_AXI_NOC0_arvalid"), FPD_AXI_NOC0_aruser("FPD_AXI_NOC0_aruser"), FPD_AXI_NOC0_arready("FPD_AXI_NOC0_arready"), FPD_AXI_NOC0_rid("FPD_AXI_NOC0_rid"), FPD_AXI_NOC0_rdata("FPD_AXI_NOC0_rdata"), FPD_AXI_NOC0_rresp("FPD_AXI_NOC0_rresp"), FPD_AXI_NOC0_rlast("FPD_AXI_NOC0_rlast"), FPD_AXI_NOC0_rvalid("FPD_AXI_NOC0_rvalid"), FPD_AXI_NOC0_rready("FPD_AXI_NOC0_rready"), FPD_AXI_NOC0_awqos("FPD_AXI_NOC0_awqos"), FPD_AXI_NOC0_arqos("FPD_AXI_NOC0_arqos"), FPD_AXI_NOC1_awid("FPD_AXI_NOC1_awid"), FPD_AXI_NOC1_awaddr("FPD_AXI_NOC1_awaddr"), FPD_AXI_NOC1_awlen("FPD_AXI_NOC1_awlen"), FPD_AXI_NOC1_awsize("FPD_AXI_NOC1_awsize"), FPD_AXI_NOC1_awburst("FPD_AXI_NOC1_awburst"), FPD_AXI_NOC1_awlock("FPD_AXI_NOC1_awlock"), FPD_AXI_NOC1_awcache("FPD_AXI_NOC1_awcache"), FPD_AXI_NOC1_awprot("FPD_AXI_NOC1_awprot"), FPD_AXI_NOC1_awvalid("FPD_AXI_NOC1_awvalid"), FPD_AXI_NOC1_awuser("FPD_AXI_NOC1_awuser"), FPD_AXI_NOC1_awready("FPD_AXI_NOC1_awready"), FPD_AXI_NOC1_wdata("FPD_AXI_NOC1_wdata"), FPD_AXI_NOC1_wstrb("FPD_AXI_NOC1_wstrb"), FPD_AXI_NOC1_wuser("FPD_AXI_NOC1_wuser"), FPD_AXI_NOC1_wlast("FPD_AXI_NOC1_wlast"), FPD_AXI_NOC1_wvalid("FPD_AXI_NOC1_wvalid"), FPD_AXI_NOC1_wready("FPD_AXI_NOC1_wready"), FPD_AXI_NOC1_bid("FPD_AXI_NOC1_bid"), FPD_AXI_NOC1_bresp("FPD_AXI_NOC1_bresp"), FPD_AXI_NOC1_bvalid("FPD_AXI_NOC1_bvalid"), FPD_AXI_NOC1_bready("FPD_AXI_NOC1_bready"), FPD_AXI_NOC1_arid("FPD_AXI_NOC1_arid"), FPD_AXI_NOC1_araddr("FPD_AXI_NOC1_araddr"), FPD_AXI_NOC1_arlen("FPD_AXI_NOC1_arlen"), FPD_AXI_NOC1_arsize("FPD_AXI_NOC1_arsize"), FPD_AXI_NOC1_arburst("FPD_AXI_NOC1_arburst"), FPD_AXI_NOC1_arlock("FPD_AXI_NOC1_arlock"), FPD_AXI_NOC1_arcache("FPD_AXI_NOC1_arcache"), FPD_AXI_NOC1_arprot("FPD_AXI_NOC1_arprot"), FPD_AXI_NOC1_arvalid("FPD_AXI_NOC1_arvalid"), FPD_AXI_NOC1_aruser("FPD_AXI_NOC1_aruser"), FPD_AXI_NOC1_arready("FPD_AXI_NOC1_arready"), FPD_AXI_NOC1_rid("FPD_AXI_NOC1_rid"), FPD_AXI_NOC1_rdata("FPD_AXI_NOC1_rdata"), FPD_AXI_NOC1_rresp("FPD_AXI_NOC1_rresp"), FPD_AXI_NOC1_rlast("FPD_AXI_NOC1_rlast"), FPD_AXI_NOC1_rvalid("FPD_AXI_NOC1_rvalid"), FPD_AXI_NOC1_rready("FPD_AXI_NOC1_rready"), FPD_AXI_NOC1_awqos("FPD_AXI_NOC1_awqos"), FPD_AXI_NOC1_arqos("FPD_AXI_NOC1_arqos"), FPD_AXI_NOC2_awid("FPD_AXI_NOC2_awid"), FPD_AXI_NOC2_awaddr("FPD_AXI_NOC2_awaddr"), FPD_AXI_NOC2_awlen("FPD_AXI_NOC2_awlen"), FPD_AXI_NOC2_awsize("FPD_AXI_NOC2_awsize"), FPD_AXI_NOC2_awburst("FPD_AXI_NOC2_awburst"), FPD_AXI_NOC2_awlock("FPD_AXI_NOC2_awlock"), FPD_AXI_NOC2_awcache("FPD_AXI_NOC2_awcache"), FPD_AXI_NOC2_awprot("FPD_AXI_NOC2_awprot"), FPD_AXI_NOC2_awvalid("FPD_AXI_NOC2_awvalid"), FPD_AXI_NOC2_awuser("FPD_AXI_NOC2_awuser"), FPD_AXI_NOC2_awready("FPD_AXI_NOC2_awready"), FPD_AXI_NOC2_wdata("FPD_AXI_NOC2_wdata"), FPD_AXI_NOC2_wstrb("FPD_AXI_NOC2_wstrb"), FPD_AXI_NOC2_wuser("FPD_AXI_NOC2_wuser"), FPD_AXI_NOC2_wlast("FPD_AXI_NOC2_wlast"), FPD_AXI_NOC2_wvalid("FPD_AXI_NOC2_wvalid"), FPD_AXI_NOC2_wready("FPD_AXI_NOC2_wready"), FPD_AXI_NOC2_bid("FPD_AXI_NOC2_bid"), FPD_AXI_NOC2_bresp("FPD_AXI_NOC2_bresp"), FPD_AXI_NOC2_bvalid("FPD_AXI_NOC2_bvalid"), FPD_AXI_NOC2_bready("FPD_AXI_NOC2_bready"), FPD_AXI_NOC2_arid("FPD_AXI_NOC2_arid"), FPD_AXI_NOC2_araddr("FPD_AXI_NOC2_araddr"), FPD_AXI_NOC2_arlen("FPD_AXI_NOC2_arlen"), FPD_AXI_NOC2_arsize("FPD_AXI_NOC2_arsize"), FPD_AXI_NOC2_arburst("FPD_AXI_NOC2_arburst"), FPD_AXI_NOC2_arlock("FPD_AXI_NOC2_arlock"), FPD_AXI_NOC2_arcache("FPD_AXI_NOC2_arcache"), FPD_AXI_NOC2_arprot("FPD_AXI_NOC2_arprot"), FPD_AXI_NOC2_arvalid("FPD_AXI_NOC2_arvalid"), FPD_AXI_NOC2_aruser("FPD_AXI_NOC2_aruser"), FPD_AXI_NOC2_arready("FPD_AXI_NOC2_arready"), FPD_AXI_NOC2_rid("FPD_AXI_NOC2_rid"), FPD_AXI_NOC2_rdata("FPD_AXI_NOC2_rdata"), FPD_AXI_NOC2_rresp("FPD_AXI_NOC2_rresp"), FPD_AXI_NOC2_rlast("FPD_AXI_NOC2_rlast"), FPD_AXI_NOC2_rvalid("FPD_AXI_NOC2_rvalid"), FPD_AXI_NOC2_rready("FPD_AXI_NOC2_rready"), FPD_AXI_NOC2_awqos("FPD_AXI_NOC2_awqos"), FPD_AXI_NOC2_arqos("FPD_AXI_NOC2_arqos"), FPD_AXI_NOC3_awid("FPD_AXI_NOC3_awid"), FPD_AXI_NOC3_awaddr("FPD_AXI_NOC3_awaddr"), FPD_AXI_NOC3_awlen("FPD_AXI_NOC3_awlen"), FPD_AXI_NOC3_awsize("FPD_AXI_NOC3_awsize"), FPD_AXI_NOC3_awburst("FPD_AXI_NOC3_awburst"), FPD_AXI_NOC3_awlock("FPD_AXI_NOC3_awlock"), FPD_AXI_NOC3_awcache("FPD_AXI_NOC3_awcache"), FPD_AXI_NOC3_awprot("FPD_AXI_NOC3_awprot"), FPD_AXI_NOC3_awvalid("FPD_AXI_NOC3_awvalid"), FPD_AXI_NOC3_awuser("FPD_AXI_NOC3_awuser"), FPD_AXI_NOC3_awready("FPD_AXI_NOC3_awready"), FPD_AXI_NOC3_wdata("FPD_AXI_NOC3_wdata"), FPD_AXI_NOC3_wstrb("FPD_AXI_NOC3_wstrb"), FPD_AXI_NOC3_wuser("FPD_AXI_NOC3_wuser"), FPD_AXI_NOC3_wlast("FPD_AXI_NOC3_wlast"), FPD_AXI_NOC3_wvalid("FPD_AXI_NOC3_wvalid"), FPD_AXI_NOC3_wready("FPD_AXI_NOC3_wready"), FPD_AXI_NOC3_bid("FPD_AXI_NOC3_bid"), FPD_AXI_NOC3_bresp("FPD_AXI_NOC3_bresp"), FPD_AXI_NOC3_bvalid("FPD_AXI_NOC3_bvalid"), FPD_AXI_NOC3_bready("FPD_AXI_NOC3_bready"), FPD_AXI_NOC3_arid("FPD_AXI_NOC3_arid"), FPD_AXI_NOC3_araddr("FPD_AXI_NOC3_araddr"), FPD_AXI_NOC3_arlen("FPD_AXI_NOC3_arlen"), FPD_AXI_NOC3_arsize("FPD_AXI_NOC3_arsize"), FPD_AXI_NOC3_arburst("FPD_AXI_NOC3_arburst"), FPD_AXI_NOC3_arlock("FPD_AXI_NOC3_arlock"), FPD_AXI_NOC3_arcache("FPD_AXI_NOC3_arcache"), FPD_AXI_NOC3_arprot("FPD_AXI_NOC3_arprot"), FPD_AXI_NOC3_arvalid("FPD_AXI_NOC3_arvalid"), FPD_AXI_NOC3_aruser("FPD_AXI_NOC3_aruser"), FPD_AXI_NOC3_arready("FPD_AXI_NOC3_arready"), FPD_AXI_NOC3_rid("FPD_AXI_NOC3_rid"), FPD_AXI_NOC3_rdata("FPD_AXI_NOC3_rdata"), FPD_AXI_NOC3_rresp("FPD_AXI_NOC3_rresp"), FPD_AXI_NOC3_rlast("FPD_AXI_NOC3_rlast"), FPD_AXI_NOC3_rvalid("FPD_AXI_NOC3_rvalid"), FPD_AXI_NOC3_rready("FPD_AXI_NOC3_rready"), FPD_AXI_NOC3_awqos("FPD_AXI_NOC3_awqos"), FPD_AXI_NOC3_arqos("FPD_AXI_NOC3_arqos"), FPD_AXI_NOC4_awid("FPD_AXI_NOC4_awid"), FPD_AXI_NOC4_awaddr("FPD_AXI_NOC4_awaddr"), FPD_AXI_NOC4_awlen("FPD_AXI_NOC4_awlen"), FPD_AXI_NOC4_awsize("FPD_AXI_NOC4_awsize"), FPD_AXI_NOC4_awburst("FPD_AXI_NOC4_awburst"), FPD_AXI_NOC4_awlock("FPD_AXI_NOC4_awlock"), FPD_AXI_NOC4_awcache("FPD_AXI_NOC4_awcache"), FPD_AXI_NOC4_awprot("FPD_AXI_NOC4_awprot"), FPD_AXI_NOC4_awvalid("FPD_AXI_NOC4_awvalid"), FPD_AXI_NOC4_awuser("FPD_AXI_NOC4_awuser"), FPD_AXI_NOC4_awready("FPD_AXI_NOC4_awready"), FPD_AXI_NOC4_wdata("FPD_AXI_NOC4_wdata"), FPD_AXI_NOC4_wstrb("FPD_AXI_NOC4_wstrb"), FPD_AXI_NOC4_wuser("FPD_AXI_NOC4_wuser"), FPD_AXI_NOC4_wlast("FPD_AXI_NOC4_wlast"), FPD_AXI_NOC4_wvalid("FPD_AXI_NOC4_wvalid"), FPD_AXI_NOC4_wready("FPD_AXI_NOC4_wready"), FPD_AXI_NOC4_bid("FPD_AXI_NOC4_bid"), FPD_AXI_NOC4_bresp("FPD_AXI_NOC4_bresp"), FPD_AXI_NOC4_bvalid("FPD_AXI_NOC4_bvalid"), FPD_AXI_NOC4_bready("FPD_AXI_NOC4_bready"), FPD_AXI_NOC4_arid("FPD_AXI_NOC4_arid"), FPD_AXI_NOC4_araddr("FPD_AXI_NOC4_araddr"), FPD_AXI_NOC4_arlen("FPD_AXI_NOC4_arlen"), FPD_AXI_NOC4_arsize("FPD_AXI_NOC4_arsize"), FPD_AXI_NOC4_arburst("FPD_AXI_NOC4_arburst"), FPD_AXI_NOC4_arlock("FPD_AXI_NOC4_arlock"), FPD_AXI_NOC4_arcache("FPD_AXI_NOC4_arcache"), FPD_AXI_NOC4_arprot("FPD_AXI_NOC4_arprot"), FPD_AXI_NOC4_arvalid("FPD_AXI_NOC4_arvalid"), FPD_AXI_NOC4_aruser("FPD_AXI_NOC4_aruser"), FPD_AXI_NOC4_arready("FPD_AXI_NOC4_arready"), FPD_AXI_NOC4_rid("FPD_AXI_NOC4_rid"), FPD_AXI_NOC4_rdata("FPD_AXI_NOC4_rdata"), FPD_AXI_NOC4_rresp("FPD_AXI_NOC4_rresp"), FPD_AXI_NOC4_rlast("FPD_AXI_NOC4_rlast"), FPD_AXI_NOC4_rvalid("FPD_AXI_NOC4_rvalid"), FPD_AXI_NOC4_rready("FPD_AXI_NOC4_rready"), FPD_AXI_NOC4_awqos("FPD_AXI_NOC4_awqos"), FPD_AXI_NOC4_arqos("FPD_AXI_NOC4_arqos"), FPD_AXI_NOC5_awid("FPD_AXI_NOC5_awid"), FPD_AXI_NOC5_awaddr("FPD_AXI_NOC5_awaddr"), FPD_AXI_NOC5_awlen("FPD_AXI_NOC5_awlen"), FPD_AXI_NOC5_awsize("FPD_AXI_NOC5_awsize"), FPD_AXI_NOC5_awburst("FPD_AXI_NOC5_awburst"), FPD_AXI_NOC5_awlock("FPD_AXI_NOC5_awlock"), FPD_AXI_NOC5_awcache("FPD_AXI_NOC5_awcache"), FPD_AXI_NOC5_awprot("FPD_AXI_NOC5_awprot"), FPD_AXI_NOC5_awvalid("FPD_AXI_NOC5_awvalid"), FPD_AXI_NOC5_awuser("FPD_AXI_NOC5_awuser"), FPD_AXI_NOC5_awready("FPD_AXI_NOC5_awready"), FPD_AXI_NOC5_wdata("FPD_AXI_NOC5_wdata"), FPD_AXI_NOC5_wstrb("FPD_AXI_NOC5_wstrb"), FPD_AXI_NOC5_wuser("FPD_AXI_NOC5_wuser"), FPD_AXI_NOC5_wlast("FPD_AXI_NOC5_wlast"), FPD_AXI_NOC5_wvalid("FPD_AXI_NOC5_wvalid"), FPD_AXI_NOC5_wready("FPD_AXI_NOC5_wready"), FPD_AXI_NOC5_bid("FPD_AXI_NOC5_bid"), FPD_AXI_NOC5_bresp("FPD_AXI_NOC5_bresp"), FPD_AXI_NOC5_bvalid("FPD_AXI_NOC5_bvalid"), FPD_AXI_NOC5_bready("FPD_AXI_NOC5_bready"), FPD_AXI_NOC5_arid("FPD_AXI_NOC5_arid"), FPD_AXI_NOC5_araddr("FPD_AXI_NOC5_araddr"), FPD_AXI_NOC5_arlen("FPD_AXI_NOC5_arlen"), FPD_AXI_NOC5_arsize("FPD_AXI_NOC5_arsize"), FPD_AXI_NOC5_arburst("FPD_AXI_NOC5_arburst"), FPD_AXI_NOC5_arlock("FPD_AXI_NOC5_arlock"), FPD_AXI_NOC5_arcache("FPD_AXI_NOC5_arcache"), FPD_AXI_NOC5_arprot("FPD_AXI_NOC5_arprot"), FPD_AXI_NOC5_arvalid("FPD_AXI_NOC5_arvalid"), FPD_AXI_NOC5_aruser("FPD_AXI_NOC5_aruser"), FPD_AXI_NOC5_arready("FPD_AXI_NOC5_arready"), FPD_AXI_NOC5_rid("FPD_AXI_NOC5_rid"), FPD_AXI_NOC5_rdata("FPD_AXI_NOC5_rdata"), FPD_AXI_NOC5_rresp("FPD_AXI_NOC5_rresp"), FPD_AXI_NOC5_rlast("FPD_AXI_NOC5_rlast"), FPD_AXI_NOC5_rvalid("FPD_AXI_NOC5_rvalid"), FPD_AXI_NOC5_rready("FPD_AXI_NOC5_rready"), FPD_AXI_NOC5_awqos("FPD_AXI_NOC5_awqos"), FPD_AXI_NOC5_arqos("FPD_AXI_NOC5_arqos"), FPD_AXI_NOC6_awid("FPD_AXI_NOC6_awid"), FPD_AXI_NOC6_awaddr("FPD_AXI_NOC6_awaddr"), FPD_AXI_NOC6_awlen("FPD_AXI_NOC6_awlen"), FPD_AXI_NOC6_awsize("FPD_AXI_NOC6_awsize"), FPD_AXI_NOC6_awburst("FPD_AXI_NOC6_awburst"), FPD_AXI_NOC6_awlock("FPD_AXI_NOC6_awlock"), FPD_AXI_NOC6_awcache("FPD_AXI_NOC6_awcache"), FPD_AXI_NOC6_awprot("FPD_AXI_NOC6_awprot"), FPD_AXI_NOC6_awvalid("FPD_AXI_NOC6_awvalid"), FPD_AXI_NOC6_awuser("FPD_AXI_NOC6_awuser"), FPD_AXI_NOC6_awready("FPD_AXI_NOC6_awready"), FPD_AXI_NOC6_wdata("FPD_AXI_NOC6_wdata"), FPD_AXI_NOC6_wstrb("FPD_AXI_NOC6_wstrb"), FPD_AXI_NOC6_wuser("FPD_AXI_NOC6_wuser"), FPD_AXI_NOC6_wlast("FPD_AXI_NOC6_wlast"), FPD_AXI_NOC6_wvalid("FPD_AXI_NOC6_wvalid"), FPD_AXI_NOC6_wready("FPD_AXI_NOC6_wready"), FPD_AXI_NOC6_bid("FPD_AXI_NOC6_bid"), FPD_AXI_NOC6_bresp("FPD_AXI_NOC6_bresp"), FPD_AXI_NOC6_bvalid("FPD_AXI_NOC6_bvalid"), FPD_AXI_NOC6_bready("FPD_AXI_NOC6_bready"), FPD_AXI_NOC6_arid("FPD_AXI_NOC6_arid"), FPD_AXI_NOC6_araddr("FPD_AXI_NOC6_araddr"), FPD_AXI_NOC6_arlen("FPD_AXI_NOC6_arlen"), FPD_AXI_NOC6_arsize("FPD_AXI_NOC6_arsize"), FPD_AXI_NOC6_arburst("FPD_AXI_NOC6_arburst"), FPD_AXI_NOC6_arlock("FPD_AXI_NOC6_arlock"), FPD_AXI_NOC6_arcache("FPD_AXI_NOC6_arcache"), FPD_AXI_NOC6_arprot("FPD_AXI_NOC6_arprot"), FPD_AXI_NOC6_arvalid("FPD_AXI_NOC6_arvalid"), FPD_AXI_NOC6_aruser("FPD_AXI_NOC6_aruser"), FPD_AXI_NOC6_arready("FPD_AXI_NOC6_arready"), FPD_AXI_NOC6_rid("FPD_AXI_NOC6_rid"), FPD_AXI_NOC6_rdata("FPD_AXI_NOC6_rdata"), FPD_AXI_NOC6_rresp("FPD_AXI_NOC6_rresp"), FPD_AXI_NOC6_rlast("FPD_AXI_NOC6_rlast"), FPD_AXI_NOC6_rvalid("FPD_AXI_NOC6_rvalid"), FPD_AXI_NOC6_rready("FPD_AXI_NOC6_rready"), FPD_AXI_NOC6_awqos("FPD_AXI_NOC6_awqos"), FPD_AXI_NOC6_arqos("FPD_AXI_NOC6_arqos"), FPD_AXI_NOC7_awid("FPD_AXI_NOC7_awid"), FPD_AXI_NOC7_awaddr("FPD_AXI_NOC7_awaddr"), FPD_AXI_NOC7_awlen("FPD_AXI_NOC7_awlen"), FPD_AXI_NOC7_awsize("FPD_AXI_NOC7_awsize"), FPD_AXI_NOC7_awburst("FPD_AXI_NOC7_awburst"), FPD_AXI_NOC7_awlock("FPD_AXI_NOC7_awlock"), FPD_AXI_NOC7_awcache("FPD_AXI_NOC7_awcache"), FPD_AXI_NOC7_awprot("FPD_AXI_NOC7_awprot"), FPD_AXI_NOC7_awvalid("FPD_AXI_NOC7_awvalid"), FPD_AXI_NOC7_awuser("FPD_AXI_NOC7_awuser"), FPD_AXI_NOC7_awready("FPD_AXI_NOC7_awready"), FPD_AXI_NOC7_wdata("FPD_AXI_NOC7_wdata"), FPD_AXI_NOC7_wstrb("FPD_AXI_NOC7_wstrb"), FPD_AXI_NOC7_wuser("FPD_AXI_NOC7_wuser"), FPD_AXI_NOC7_wlast("FPD_AXI_NOC7_wlast"), FPD_AXI_NOC7_wvalid("FPD_AXI_NOC7_wvalid"), FPD_AXI_NOC7_wready("FPD_AXI_NOC7_wready"), FPD_AXI_NOC7_bid("FPD_AXI_NOC7_bid"), FPD_AXI_NOC7_bresp("FPD_AXI_NOC7_bresp"), FPD_AXI_NOC7_bvalid("FPD_AXI_NOC7_bvalid"), FPD_AXI_NOC7_bready("FPD_AXI_NOC7_bready"), FPD_AXI_NOC7_arid("FPD_AXI_NOC7_arid"), FPD_AXI_NOC7_araddr("FPD_AXI_NOC7_araddr"), FPD_AXI_NOC7_arlen("FPD_AXI_NOC7_arlen"), FPD_AXI_NOC7_arsize("FPD_AXI_NOC7_arsize"), FPD_AXI_NOC7_arburst("FPD_AXI_NOC7_arburst"), FPD_AXI_NOC7_arlock("FPD_AXI_NOC7_arlock"), FPD_AXI_NOC7_arcache("FPD_AXI_NOC7_arcache"), FPD_AXI_NOC7_arprot("FPD_AXI_NOC7_arprot"), FPD_AXI_NOC7_arvalid("FPD_AXI_NOC7_arvalid"), FPD_AXI_NOC7_aruser("FPD_AXI_NOC7_aruser"), FPD_AXI_NOC7_arready("FPD_AXI_NOC7_arready"), FPD_AXI_NOC7_rid("FPD_AXI_NOC7_rid"), FPD_AXI_NOC7_rdata("FPD_AXI_NOC7_rdata"), FPD_AXI_NOC7_rresp("FPD_AXI_NOC7_rresp"), FPD_AXI_NOC7_rlast("FPD_AXI_NOC7_rlast"), FPD_AXI_NOC7_rvalid("FPD_AXI_NOC7_rvalid"), FPD_AXI_NOC7_rready("FPD_AXI_NOC7_rready"), FPD_AXI_NOC7_awqos("FPD_AXI_NOC7_awqos"), FPD_AXI_NOC7_arqos("FPD_AXI_NOC7_arqos"), LPD_AXI_NOC0_awid("LPD_AXI_NOC0_awid"), LPD_AXI_NOC0_awaddr("LPD_AXI_NOC0_awaddr"), LPD_AXI_NOC0_awlen("LPD_AXI_NOC0_awlen"), LPD_AXI_NOC0_awsize("LPD_AXI_NOC0_awsize"), LPD_AXI_NOC0_awburst("LPD_AXI_NOC0_awburst"), LPD_AXI_NOC0_awlock("LPD_AXI_NOC0_awlock"), LPD_AXI_NOC0_awcache("LPD_AXI_NOC0_awcache"), LPD_AXI_NOC0_awprot("LPD_AXI_NOC0_awprot"), LPD_AXI_NOC0_awvalid("LPD_AXI_NOC0_awvalid"), LPD_AXI_NOC0_awuser("LPD_AXI_NOC0_awuser"), LPD_AXI_NOC0_awready("LPD_AXI_NOC0_awready"), LPD_AXI_NOC0_wdata("LPD_AXI_NOC0_wdata"), LPD_AXI_NOC0_wstrb("LPD_AXI_NOC0_wstrb"), LPD_AXI_NOC0_wlast("LPD_AXI_NOC0_wlast"), LPD_AXI_NOC0_wvalid("LPD_AXI_NOC0_wvalid"), LPD_AXI_NOC0_wready("LPD_AXI_NOC0_wready"), LPD_AXI_NOC0_bid("LPD_AXI_NOC0_bid"), LPD_AXI_NOC0_bresp("LPD_AXI_NOC0_bresp"), LPD_AXI_NOC0_bvalid("LPD_AXI_NOC0_bvalid"), LPD_AXI_NOC0_bready("LPD_AXI_NOC0_bready"), LPD_AXI_NOC0_arid("LPD_AXI_NOC0_arid"), LPD_AXI_NOC0_araddr("LPD_AXI_NOC0_araddr"), LPD_AXI_NOC0_arlen("LPD_AXI_NOC0_arlen"), LPD_AXI_NOC0_arsize("LPD_AXI_NOC0_arsize"), LPD_AXI_NOC0_arburst("LPD_AXI_NOC0_arburst"), LPD_AXI_NOC0_arlock("LPD_AXI_NOC0_arlock"), LPD_AXI_NOC0_arcache("LPD_AXI_NOC0_arcache"), LPD_AXI_NOC0_arprot("LPD_AXI_NOC0_arprot"), LPD_AXI_NOC0_arvalid("LPD_AXI_NOC0_arvalid"), LPD_AXI_NOC0_aruser("LPD_AXI_NOC0_aruser"), LPD_AXI_NOC0_arready("LPD_AXI_NOC0_arready"), LPD_AXI_NOC0_rid("LPD_AXI_NOC0_rid"), LPD_AXI_NOC0_rdata("LPD_AXI_NOC0_rdata"), LPD_AXI_NOC0_rresp("LPD_AXI_NOC0_rresp"), LPD_AXI_NOC0_rlast("LPD_AXI_NOC0_rlast"), LPD_AXI_NOC0_rvalid("LPD_AXI_NOC0_rvalid"), LPD_AXI_NOC0_rready("LPD_AXI_NOC0_rready"), LPD_AXI_NOC0_awqos("LPD_AXI_NOC0_awqos"), LPD_AXI_NOC0_arqos("LPD_AXI_NOC0_arqos"), PMC_AXI_NOC0_araddr("PMC_AXI_NOC0_araddr"), PMC_AXI_NOC0_arburst("PMC_AXI_NOC0_arburst"), PMC_AXI_NOC0_arcache("PMC_AXI_NOC0_arcache"), PMC_AXI_NOC0_arid("PMC_AXI_NOC0_arid"), PMC_AXI_NOC0_arlen("PMC_AXI_NOC0_arlen"), PMC_AXI_NOC0_arlock("PMC_AXI_NOC0_arlock"), PMC_AXI_NOC0_arprot("PMC_AXI_NOC0_arprot"), PMC_AXI_NOC0_arqos("PMC_AXI_NOC0_arqos"), PMC_AXI_NOC0_arregion("PMC_AXI_NOC0_arregion"), PMC_AXI_NOC0_arsize("PMC_AXI_NOC0_arsize"), PMC_AXI_NOC0_aruser("PMC_AXI_NOC0_aruser"), PMC_AXI_NOC0_arvalid("PMC_AXI_NOC0_arvalid"), PMC_AXI_NOC0_awaddr("PMC_AXI_NOC0_awaddr"), PMC_AXI_NOC0_awburst("PMC_AXI_NOC0_awburst"), PMC_AXI_NOC0_awcache("PMC_AXI_NOC0_awcache"), PMC_AXI_NOC0_awid("PMC_AXI_NOC0_awid"), PMC_AXI_NOC0_awlen("PMC_AXI_NOC0_awlen"), PMC_AXI_NOC0_awlock("PMC_AXI_NOC0_awlock"), PMC_AXI_NOC0_awprot("PMC_AXI_NOC0_awprot"), PMC_AXI_NOC0_awqos("PMC_AXI_NOC0_awqos"), PMC_AXI_NOC0_awregion("PMC_AXI_NOC0_awregion"), PMC_AXI_NOC0_awsize("PMC_AXI_NOC0_awsize"), PMC_AXI_NOC0_awuser("PMC_AXI_NOC0_awuser"), PMC_AXI_NOC0_awvalid("PMC_AXI_NOC0_awvalid"), PMC_AXI_NOC0_bready("PMC_AXI_NOC0_bready"), PMC_AXI_NOC0_rready("PMC_AXI_NOC0_rready"), PMC_AXI_NOC0_wdata("PMC_AXI_NOC0_wdata"), PMC_AXI_NOC0_wid("PMC_AXI_NOC0_wid"), PMC_AXI_NOC0_wlast("PMC_AXI_NOC0_wlast"), PMC_AXI_NOC0_wstrb("PMC_AXI_NOC0_wstrb"), PMC_AXI_NOC0_wuser("PMC_AXI_NOC0_wuser"), PMC_AXI_NOC0_wvalid("PMC_AXI_NOC0_wvalid"), PMC_AXI_NOC0_arready("PMC_AXI_NOC0_arready"), PMC_AXI_NOC0_awready("PMC_AXI_NOC0_awready"), PMC_AXI_NOC0_bid("PMC_AXI_NOC0_bid"), PMC_AXI_NOC0_bresp("PMC_AXI_NOC0_bresp"), PMC_AXI_NOC0_buser("PMC_AXI_NOC0_buser"), PMC_AXI_NOC0_bvalid("PMC_AXI_NOC0_bvalid"), PMC_AXI_NOC0_rdata("PMC_AXI_NOC0_rdata"), PMC_AXI_NOC0_rid("PMC_AXI_NOC0_rid"), PMC_AXI_NOC0_rlast("PMC_AXI_NOC0_rlast"), PMC_AXI_NOC0_rresp("PMC_AXI_NOC0_rresp"), PMC_AXI_NOC0_ruser("PMC_AXI_NOC0_ruser"), PMC_AXI_NOC0_rvalid("PMC_AXI_NOC0_rvalid"), PMC_AXI_NOC0_wready("PMC_AXI_NOC0_wready")
{

  // initialize pins
  mp_impl->pl0_ref_clk(pl0_ref_clk);
  mp_impl->pl0_resetn(pl0_resetn);
  mp_impl->fpd_axi_noc0_clk(fpd_axi_noc0_clk);
  mp_impl->fpd_axi_noc1_clk(fpd_axi_noc1_clk);
  mp_impl->fpd_axi_noc2_clk(fpd_axi_noc2_clk);
  mp_impl->fpd_axi_noc3_clk(fpd_axi_noc3_clk);
  mp_impl->fpd_axi_noc4_clk(fpd_axi_noc4_clk);
  mp_impl->fpd_axi_noc5_clk(fpd_axi_noc5_clk);
  mp_impl->fpd_axi_noc6_clk(fpd_axi_noc6_clk);
  mp_impl->fpd_axi_noc7_clk(fpd_axi_noc7_clk);
  mp_impl->lpd_axi_noc0_clk(lpd_axi_noc0_clk);
  mp_impl->pmc_axi_noc0_clk(pmc_axi_noc0_clk);

  // initialize transactors
  mp_FPD_AXI_NOC0_transactor = NULL;
  mp_FPD_AXI_NOC1_transactor = NULL;
  mp_FPD_AXI_NOC2_transactor = NULL;
  mp_FPD_AXI_NOC3_transactor = NULL;
  mp_FPD_AXI_NOC4_transactor = NULL;
  mp_FPD_AXI_NOC5_transactor = NULL;
  mp_FPD_AXI_NOC6_transactor = NULL;
  mp_FPD_AXI_NOC7_transactor = NULL;
  mp_LPD_AXI_NOC0_transactor = NULL;
  mp_PMC_AXI_NOC0_transactor = NULL;

  // initialize socket stubs

}

void top_led_ps_wizard_0_1::before_end_of_elaboration()
{
  // configure 'FPD_AXI_NOC0' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC0_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC0' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC0_transactor_param_props;
    FPD_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc0_clk");
    FPD_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_FPD_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC0_transactor", FPD_AXI_NOC0_transactor_param_props);

    // FPD_AXI_NOC0' transactor ports

    mp_FPD_AXI_NOC0_transactor->AWID(FPD_AXI_NOC0_awid);
    mp_FPD_AXI_NOC0_transactor->AWADDR(FPD_AXI_NOC0_awaddr);
    mp_FPD_AXI_NOC0_transactor->AWLEN(FPD_AXI_NOC0_awlen);
    mp_FPD_AXI_NOC0_transactor->AWSIZE(FPD_AXI_NOC0_awsize);
    mp_FPD_AXI_NOC0_transactor->AWBURST(FPD_AXI_NOC0_awburst);
    mp_FPD_AXI_NOC0_transactor->AWLOCK(FPD_AXI_NOC0_awlock);
    mp_FPD_AXI_NOC0_transactor->AWCACHE(FPD_AXI_NOC0_awcache);
    mp_FPD_AXI_NOC0_transactor->AWPROT(FPD_AXI_NOC0_awprot);
    mp_FPD_AXI_NOC0_transactor->AWVALID(FPD_AXI_NOC0_awvalid);
    mp_FPD_AXI_NOC0_transactor->AWUSER(FPD_AXI_NOC0_awuser);
    mp_FPD_AXI_NOC0_transactor->AWREADY(FPD_AXI_NOC0_awready);
    mp_FPD_AXI_NOC0_transactor->WDATA(FPD_AXI_NOC0_wdata);
    mp_FPD_AXI_NOC0_transactor->WSTRB(FPD_AXI_NOC0_wstrb);
    mp_FPD_AXI_NOC0_transactor->WUSER(FPD_AXI_NOC0_wuser);
    mp_FPD_AXI_NOC0_transactor->WLAST(FPD_AXI_NOC0_wlast);
    mp_FPD_AXI_NOC0_transactor->WVALID(FPD_AXI_NOC0_wvalid);
    mp_FPD_AXI_NOC0_transactor->WREADY(FPD_AXI_NOC0_wready);
    mp_FPD_AXI_NOC0_transactor->BID(FPD_AXI_NOC0_bid);
    mp_FPD_AXI_NOC0_transactor->BRESP(FPD_AXI_NOC0_bresp);
    mp_FPD_AXI_NOC0_transactor->BVALID(FPD_AXI_NOC0_bvalid);
    mp_FPD_AXI_NOC0_transactor->BREADY(FPD_AXI_NOC0_bready);
    mp_FPD_AXI_NOC0_transactor->ARID(FPD_AXI_NOC0_arid);
    mp_FPD_AXI_NOC0_transactor->ARADDR(FPD_AXI_NOC0_araddr);
    mp_FPD_AXI_NOC0_transactor->ARLEN(FPD_AXI_NOC0_arlen);
    mp_FPD_AXI_NOC0_transactor->ARSIZE(FPD_AXI_NOC0_arsize);
    mp_FPD_AXI_NOC0_transactor->ARBURST(FPD_AXI_NOC0_arburst);
    mp_FPD_AXI_NOC0_transactor->ARLOCK(FPD_AXI_NOC0_arlock);
    mp_FPD_AXI_NOC0_transactor->ARCACHE(FPD_AXI_NOC0_arcache);
    mp_FPD_AXI_NOC0_transactor->ARPROT(FPD_AXI_NOC0_arprot);
    mp_FPD_AXI_NOC0_transactor->ARVALID(FPD_AXI_NOC0_arvalid);
    mp_FPD_AXI_NOC0_transactor->ARUSER(FPD_AXI_NOC0_aruser);
    mp_FPD_AXI_NOC0_transactor->ARREADY(FPD_AXI_NOC0_arready);
    mp_FPD_AXI_NOC0_transactor->RID(FPD_AXI_NOC0_rid);
    mp_FPD_AXI_NOC0_transactor->RDATA(FPD_AXI_NOC0_rdata);
    mp_FPD_AXI_NOC0_transactor->RRESP(FPD_AXI_NOC0_rresp);
    mp_FPD_AXI_NOC0_transactor->RLAST(FPD_AXI_NOC0_rlast);
    mp_FPD_AXI_NOC0_transactor->RVALID(FPD_AXI_NOC0_rvalid);
    mp_FPD_AXI_NOC0_transactor->RREADY(FPD_AXI_NOC0_rready);
    mp_FPD_AXI_NOC0_transactor->AWQOS(FPD_AXI_NOC0_awqos);
    mp_FPD_AXI_NOC0_transactor->ARQOS(FPD_AXI_NOC0_arqos);
    mp_FPD_AXI_NOC0_transactor->CLK(fpd_axi_noc0_clk);
    mp_FPD_AXI_NOC0_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC0' transactor sockets

    mp_impl->FPD_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC0_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC0_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC1' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC1_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC1' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC1_transactor_param_props;
    FPD_AXI_NOC1_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC1_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC1_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC1_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC1_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC1_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC1_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc1_clk");
    FPD_AXI_NOC1_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC1_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC1_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC1_transactor_param_props.addString("INDEX", "1");

    mp_FPD_AXI_NOC1_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC1_transactor", FPD_AXI_NOC1_transactor_param_props);

    // FPD_AXI_NOC1' transactor ports

    mp_FPD_AXI_NOC1_transactor->AWID(FPD_AXI_NOC1_awid);
    mp_FPD_AXI_NOC1_transactor->AWADDR(FPD_AXI_NOC1_awaddr);
    mp_FPD_AXI_NOC1_transactor->AWLEN(FPD_AXI_NOC1_awlen);
    mp_FPD_AXI_NOC1_transactor->AWSIZE(FPD_AXI_NOC1_awsize);
    mp_FPD_AXI_NOC1_transactor->AWBURST(FPD_AXI_NOC1_awburst);
    mp_FPD_AXI_NOC1_transactor->AWLOCK(FPD_AXI_NOC1_awlock);
    mp_FPD_AXI_NOC1_transactor->AWCACHE(FPD_AXI_NOC1_awcache);
    mp_FPD_AXI_NOC1_transactor->AWPROT(FPD_AXI_NOC1_awprot);
    mp_FPD_AXI_NOC1_transactor->AWVALID(FPD_AXI_NOC1_awvalid);
    mp_FPD_AXI_NOC1_transactor->AWUSER(FPD_AXI_NOC1_awuser);
    mp_FPD_AXI_NOC1_transactor->AWREADY(FPD_AXI_NOC1_awready);
    mp_FPD_AXI_NOC1_transactor->WDATA(FPD_AXI_NOC1_wdata);
    mp_FPD_AXI_NOC1_transactor->WSTRB(FPD_AXI_NOC1_wstrb);
    mp_FPD_AXI_NOC1_transactor->WUSER(FPD_AXI_NOC1_wuser);
    mp_FPD_AXI_NOC1_transactor->WLAST(FPD_AXI_NOC1_wlast);
    mp_FPD_AXI_NOC1_transactor->WVALID(FPD_AXI_NOC1_wvalid);
    mp_FPD_AXI_NOC1_transactor->WREADY(FPD_AXI_NOC1_wready);
    mp_FPD_AXI_NOC1_transactor->BID(FPD_AXI_NOC1_bid);
    mp_FPD_AXI_NOC1_transactor->BRESP(FPD_AXI_NOC1_bresp);
    mp_FPD_AXI_NOC1_transactor->BVALID(FPD_AXI_NOC1_bvalid);
    mp_FPD_AXI_NOC1_transactor->BREADY(FPD_AXI_NOC1_bready);
    mp_FPD_AXI_NOC1_transactor->ARID(FPD_AXI_NOC1_arid);
    mp_FPD_AXI_NOC1_transactor->ARADDR(FPD_AXI_NOC1_araddr);
    mp_FPD_AXI_NOC1_transactor->ARLEN(FPD_AXI_NOC1_arlen);
    mp_FPD_AXI_NOC1_transactor->ARSIZE(FPD_AXI_NOC1_arsize);
    mp_FPD_AXI_NOC1_transactor->ARBURST(FPD_AXI_NOC1_arburst);
    mp_FPD_AXI_NOC1_transactor->ARLOCK(FPD_AXI_NOC1_arlock);
    mp_FPD_AXI_NOC1_transactor->ARCACHE(FPD_AXI_NOC1_arcache);
    mp_FPD_AXI_NOC1_transactor->ARPROT(FPD_AXI_NOC1_arprot);
    mp_FPD_AXI_NOC1_transactor->ARVALID(FPD_AXI_NOC1_arvalid);
    mp_FPD_AXI_NOC1_transactor->ARUSER(FPD_AXI_NOC1_aruser);
    mp_FPD_AXI_NOC1_transactor->ARREADY(FPD_AXI_NOC1_arready);
    mp_FPD_AXI_NOC1_transactor->RID(FPD_AXI_NOC1_rid);
    mp_FPD_AXI_NOC1_transactor->RDATA(FPD_AXI_NOC1_rdata);
    mp_FPD_AXI_NOC1_transactor->RRESP(FPD_AXI_NOC1_rresp);
    mp_FPD_AXI_NOC1_transactor->RLAST(FPD_AXI_NOC1_rlast);
    mp_FPD_AXI_NOC1_transactor->RVALID(FPD_AXI_NOC1_rvalid);
    mp_FPD_AXI_NOC1_transactor->RREADY(FPD_AXI_NOC1_rready);
    mp_FPD_AXI_NOC1_transactor->AWQOS(FPD_AXI_NOC1_awqos);
    mp_FPD_AXI_NOC1_transactor->ARQOS(FPD_AXI_NOC1_arqos);
    mp_FPD_AXI_NOC1_transactor->CLK(fpd_axi_noc1_clk);
    mp_FPD_AXI_NOC1_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC1' transactor sockets

    mp_impl->FPD_AXI_NOC1_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC1_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC1_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC1_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC2' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC2_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC2' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC2_transactor_param_props;
    FPD_AXI_NOC2_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC2_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC2_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC2_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC2_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC2_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC2_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc2_clk");
    FPD_AXI_NOC2_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC2_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC2_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC2_transactor_param_props.addString("INDEX", "2");

    mp_FPD_AXI_NOC2_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC2_transactor", FPD_AXI_NOC2_transactor_param_props);

    // FPD_AXI_NOC2' transactor ports

    mp_FPD_AXI_NOC2_transactor->AWID(FPD_AXI_NOC2_awid);
    mp_FPD_AXI_NOC2_transactor->AWADDR(FPD_AXI_NOC2_awaddr);
    mp_FPD_AXI_NOC2_transactor->AWLEN(FPD_AXI_NOC2_awlen);
    mp_FPD_AXI_NOC2_transactor->AWSIZE(FPD_AXI_NOC2_awsize);
    mp_FPD_AXI_NOC2_transactor->AWBURST(FPD_AXI_NOC2_awburst);
    mp_FPD_AXI_NOC2_transactor->AWLOCK(FPD_AXI_NOC2_awlock);
    mp_FPD_AXI_NOC2_transactor->AWCACHE(FPD_AXI_NOC2_awcache);
    mp_FPD_AXI_NOC2_transactor->AWPROT(FPD_AXI_NOC2_awprot);
    mp_FPD_AXI_NOC2_transactor->AWVALID(FPD_AXI_NOC2_awvalid);
    mp_FPD_AXI_NOC2_transactor->AWUSER(FPD_AXI_NOC2_awuser);
    mp_FPD_AXI_NOC2_transactor->AWREADY(FPD_AXI_NOC2_awready);
    mp_FPD_AXI_NOC2_transactor->WDATA(FPD_AXI_NOC2_wdata);
    mp_FPD_AXI_NOC2_transactor->WSTRB(FPD_AXI_NOC2_wstrb);
    mp_FPD_AXI_NOC2_transactor->WUSER(FPD_AXI_NOC2_wuser);
    mp_FPD_AXI_NOC2_transactor->WLAST(FPD_AXI_NOC2_wlast);
    mp_FPD_AXI_NOC2_transactor->WVALID(FPD_AXI_NOC2_wvalid);
    mp_FPD_AXI_NOC2_transactor->WREADY(FPD_AXI_NOC2_wready);
    mp_FPD_AXI_NOC2_transactor->BID(FPD_AXI_NOC2_bid);
    mp_FPD_AXI_NOC2_transactor->BRESP(FPD_AXI_NOC2_bresp);
    mp_FPD_AXI_NOC2_transactor->BVALID(FPD_AXI_NOC2_bvalid);
    mp_FPD_AXI_NOC2_transactor->BREADY(FPD_AXI_NOC2_bready);
    mp_FPD_AXI_NOC2_transactor->ARID(FPD_AXI_NOC2_arid);
    mp_FPD_AXI_NOC2_transactor->ARADDR(FPD_AXI_NOC2_araddr);
    mp_FPD_AXI_NOC2_transactor->ARLEN(FPD_AXI_NOC2_arlen);
    mp_FPD_AXI_NOC2_transactor->ARSIZE(FPD_AXI_NOC2_arsize);
    mp_FPD_AXI_NOC2_transactor->ARBURST(FPD_AXI_NOC2_arburst);
    mp_FPD_AXI_NOC2_transactor->ARLOCK(FPD_AXI_NOC2_arlock);
    mp_FPD_AXI_NOC2_transactor->ARCACHE(FPD_AXI_NOC2_arcache);
    mp_FPD_AXI_NOC2_transactor->ARPROT(FPD_AXI_NOC2_arprot);
    mp_FPD_AXI_NOC2_transactor->ARVALID(FPD_AXI_NOC2_arvalid);
    mp_FPD_AXI_NOC2_transactor->ARUSER(FPD_AXI_NOC2_aruser);
    mp_FPD_AXI_NOC2_transactor->ARREADY(FPD_AXI_NOC2_arready);
    mp_FPD_AXI_NOC2_transactor->RID(FPD_AXI_NOC2_rid);
    mp_FPD_AXI_NOC2_transactor->RDATA(FPD_AXI_NOC2_rdata);
    mp_FPD_AXI_NOC2_transactor->RRESP(FPD_AXI_NOC2_rresp);
    mp_FPD_AXI_NOC2_transactor->RLAST(FPD_AXI_NOC2_rlast);
    mp_FPD_AXI_NOC2_transactor->RVALID(FPD_AXI_NOC2_rvalid);
    mp_FPD_AXI_NOC2_transactor->RREADY(FPD_AXI_NOC2_rready);
    mp_FPD_AXI_NOC2_transactor->AWQOS(FPD_AXI_NOC2_awqos);
    mp_FPD_AXI_NOC2_transactor->ARQOS(FPD_AXI_NOC2_arqos);
    mp_FPD_AXI_NOC2_transactor->CLK(fpd_axi_noc2_clk);
    mp_FPD_AXI_NOC2_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC2' transactor sockets

    mp_impl->FPD_AXI_NOC2_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC2_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC2_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC2_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC3' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC3_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC3' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC3_transactor_param_props;
    FPD_AXI_NOC3_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC3_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC3_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC3_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC3_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC3_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC3_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc3_clk");
    FPD_AXI_NOC3_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC3_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC3_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC3_transactor_param_props.addString("INDEX", "3");

    mp_FPD_AXI_NOC3_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC3_transactor", FPD_AXI_NOC3_transactor_param_props);

    // FPD_AXI_NOC3' transactor ports

    mp_FPD_AXI_NOC3_transactor->AWID(FPD_AXI_NOC3_awid);
    mp_FPD_AXI_NOC3_transactor->AWADDR(FPD_AXI_NOC3_awaddr);
    mp_FPD_AXI_NOC3_transactor->AWLEN(FPD_AXI_NOC3_awlen);
    mp_FPD_AXI_NOC3_transactor->AWSIZE(FPD_AXI_NOC3_awsize);
    mp_FPD_AXI_NOC3_transactor->AWBURST(FPD_AXI_NOC3_awburst);
    mp_FPD_AXI_NOC3_transactor->AWLOCK(FPD_AXI_NOC3_awlock);
    mp_FPD_AXI_NOC3_transactor->AWCACHE(FPD_AXI_NOC3_awcache);
    mp_FPD_AXI_NOC3_transactor->AWPROT(FPD_AXI_NOC3_awprot);
    mp_FPD_AXI_NOC3_transactor->AWVALID(FPD_AXI_NOC3_awvalid);
    mp_FPD_AXI_NOC3_transactor->AWUSER(FPD_AXI_NOC3_awuser);
    mp_FPD_AXI_NOC3_transactor->AWREADY(FPD_AXI_NOC3_awready);
    mp_FPD_AXI_NOC3_transactor->WDATA(FPD_AXI_NOC3_wdata);
    mp_FPD_AXI_NOC3_transactor->WSTRB(FPD_AXI_NOC3_wstrb);
    mp_FPD_AXI_NOC3_transactor->WUSER(FPD_AXI_NOC3_wuser);
    mp_FPD_AXI_NOC3_transactor->WLAST(FPD_AXI_NOC3_wlast);
    mp_FPD_AXI_NOC3_transactor->WVALID(FPD_AXI_NOC3_wvalid);
    mp_FPD_AXI_NOC3_transactor->WREADY(FPD_AXI_NOC3_wready);
    mp_FPD_AXI_NOC3_transactor->BID(FPD_AXI_NOC3_bid);
    mp_FPD_AXI_NOC3_transactor->BRESP(FPD_AXI_NOC3_bresp);
    mp_FPD_AXI_NOC3_transactor->BVALID(FPD_AXI_NOC3_bvalid);
    mp_FPD_AXI_NOC3_transactor->BREADY(FPD_AXI_NOC3_bready);
    mp_FPD_AXI_NOC3_transactor->ARID(FPD_AXI_NOC3_arid);
    mp_FPD_AXI_NOC3_transactor->ARADDR(FPD_AXI_NOC3_araddr);
    mp_FPD_AXI_NOC3_transactor->ARLEN(FPD_AXI_NOC3_arlen);
    mp_FPD_AXI_NOC3_transactor->ARSIZE(FPD_AXI_NOC3_arsize);
    mp_FPD_AXI_NOC3_transactor->ARBURST(FPD_AXI_NOC3_arburst);
    mp_FPD_AXI_NOC3_transactor->ARLOCK(FPD_AXI_NOC3_arlock);
    mp_FPD_AXI_NOC3_transactor->ARCACHE(FPD_AXI_NOC3_arcache);
    mp_FPD_AXI_NOC3_transactor->ARPROT(FPD_AXI_NOC3_arprot);
    mp_FPD_AXI_NOC3_transactor->ARVALID(FPD_AXI_NOC3_arvalid);
    mp_FPD_AXI_NOC3_transactor->ARUSER(FPD_AXI_NOC3_aruser);
    mp_FPD_AXI_NOC3_transactor->ARREADY(FPD_AXI_NOC3_arready);
    mp_FPD_AXI_NOC3_transactor->RID(FPD_AXI_NOC3_rid);
    mp_FPD_AXI_NOC3_transactor->RDATA(FPD_AXI_NOC3_rdata);
    mp_FPD_AXI_NOC3_transactor->RRESP(FPD_AXI_NOC3_rresp);
    mp_FPD_AXI_NOC3_transactor->RLAST(FPD_AXI_NOC3_rlast);
    mp_FPD_AXI_NOC3_transactor->RVALID(FPD_AXI_NOC3_rvalid);
    mp_FPD_AXI_NOC3_transactor->RREADY(FPD_AXI_NOC3_rready);
    mp_FPD_AXI_NOC3_transactor->AWQOS(FPD_AXI_NOC3_awqos);
    mp_FPD_AXI_NOC3_transactor->ARQOS(FPD_AXI_NOC3_arqos);
    mp_FPD_AXI_NOC3_transactor->CLK(fpd_axi_noc3_clk);
    mp_FPD_AXI_NOC3_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC3' transactor sockets

    mp_impl->FPD_AXI_NOC3_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC3_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC3_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC3_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC4' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC4_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC4' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC4_transactor_param_props;
    FPD_AXI_NOC4_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC4_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC4_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC4_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC4_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC4_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC4_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc4_clk");
    FPD_AXI_NOC4_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC4_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC4_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC4_transactor_param_props.addString("INDEX", "4");

    mp_FPD_AXI_NOC4_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC4_transactor", FPD_AXI_NOC4_transactor_param_props);

    // FPD_AXI_NOC4' transactor ports

    mp_FPD_AXI_NOC4_transactor->AWID(FPD_AXI_NOC4_awid);
    mp_FPD_AXI_NOC4_transactor->AWADDR(FPD_AXI_NOC4_awaddr);
    mp_FPD_AXI_NOC4_transactor->AWLEN(FPD_AXI_NOC4_awlen);
    mp_FPD_AXI_NOC4_transactor->AWSIZE(FPD_AXI_NOC4_awsize);
    mp_FPD_AXI_NOC4_transactor->AWBURST(FPD_AXI_NOC4_awburst);
    mp_FPD_AXI_NOC4_transactor->AWLOCK(FPD_AXI_NOC4_awlock);
    mp_FPD_AXI_NOC4_transactor->AWCACHE(FPD_AXI_NOC4_awcache);
    mp_FPD_AXI_NOC4_transactor->AWPROT(FPD_AXI_NOC4_awprot);
    mp_FPD_AXI_NOC4_transactor->AWVALID(FPD_AXI_NOC4_awvalid);
    mp_FPD_AXI_NOC4_transactor->AWUSER(FPD_AXI_NOC4_awuser);
    mp_FPD_AXI_NOC4_transactor->AWREADY(FPD_AXI_NOC4_awready);
    mp_FPD_AXI_NOC4_transactor->WDATA(FPD_AXI_NOC4_wdata);
    mp_FPD_AXI_NOC4_transactor->WSTRB(FPD_AXI_NOC4_wstrb);
    mp_FPD_AXI_NOC4_transactor->WUSER(FPD_AXI_NOC4_wuser);
    mp_FPD_AXI_NOC4_transactor->WLAST(FPD_AXI_NOC4_wlast);
    mp_FPD_AXI_NOC4_transactor->WVALID(FPD_AXI_NOC4_wvalid);
    mp_FPD_AXI_NOC4_transactor->WREADY(FPD_AXI_NOC4_wready);
    mp_FPD_AXI_NOC4_transactor->BID(FPD_AXI_NOC4_bid);
    mp_FPD_AXI_NOC4_transactor->BRESP(FPD_AXI_NOC4_bresp);
    mp_FPD_AXI_NOC4_transactor->BVALID(FPD_AXI_NOC4_bvalid);
    mp_FPD_AXI_NOC4_transactor->BREADY(FPD_AXI_NOC4_bready);
    mp_FPD_AXI_NOC4_transactor->ARID(FPD_AXI_NOC4_arid);
    mp_FPD_AXI_NOC4_transactor->ARADDR(FPD_AXI_NOC4_araddr);
    mp_FPD_AXI_NOC4_transactor->ARLEN(FPD_AXI_NOC4_arlen);
    mp_FPD_AXI_NOC4_transactor->ARSIZE(FPD_AXI_NOC4_arsize);
    mp_FPD_AXI_NOC4_transactor->ARBURST(FPD_AXI_NOC4_arburst);
    mp_FPD_AXI_NOC4_transactor->ARLOCK(FPD_AXI_NOC4_arlock);
    mp_FPD_AXI_NOC4_transactor->ARCACHE(FPD_AXI_NOC4_arcache);
    mp_FPD_AXI_NOC4_transactor->ARPROT(FPD_AXI_NOC4_arprot);
    mp_FPD_AXI_NOC4_transactor->ARVALID(FPD_AXI_NOC4_arvalid);
    mp_FPD_AXI_NOC4_transactor->ARUSER(FPD_AXI_NOC4_aruser);
    mp_FPD_AXI_NOC4_transactor->ARREADY(FPD_AXI_NOC4_arready);
    mp_FPD_AXI_NOC4_transactor->RID(FPD_AXI_NOC4_rid);
    mp_FPD_AXI_NOC4_transactor->RDATA(FPD_AXI_NOC4_rdata);
    mp_FPD_AXI_NOC4_transactor->RRESP(FPD_AXI_NOC4_rresp);
    mp_FPD_AXI_NOC4_transactor->RLAST(FPD_AXI_NOC4_rlast);
    mp_FPD_AXI_NOC4_transactor->RVALID(FPD_AXI_NOC4_rvalid);
    mp_FPD_AXI_NOC4_transactor->RREADY(FPD_AXI_NOC4_rready);
    mp_FPD_AXI_NOC4_transactor->AWQOS(FPD_AXI_NOC4_awqos);
    mp_FPD_AXI_NOC4_transactor->ARQOS(FPD_AXI_NOC4_arqos);
    mp_FPD_AXI_NOC4_transactor->CLK(fpd_axi_noc4_clk);
    mp_FPD_AXI_NOC4_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC4' transactor sockets

    mp_impl->FPD_AXI_NOC4_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC4_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC4_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC4_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC5' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC5_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC5' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC5_transactor_param_props;
    FPD_AXI_NOC5_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC5_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC5_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC5_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC5_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC5_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC5_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc5_clk");
    FPD_AXI_NOC5_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC5_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC5_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC5_transactor_param_props.addString("INDEX", "5");

    mp_FPD_AXI_NOC5_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC5_transactor", FPD_AXI_NOC5_transactor_param_props);

    // FPD_AXI_NOC5' transactor ports

    mp_FPD_AXI_NOC5_transactor->AWID(FPD_AXI_NOC5_awid);
    mp_FPD_AXI_NOC5_transactor->AWADDR(FPD_AXI_NOC5_awaddr);
    mp_FPD_AXI_NOC5_transactor->AWLEN(FPD_AXI_NOC5_awlen);
    mp_FPD_AXI_NOC5_transactor->AWSIZE(FPD_AXI_NOC5_awsize);
    mp_FPD_AXI_NOC5_transactor->AWBURST(FPD_AXI_NOC5_awburst);
    mp_FPD_AXI_NOC5_transactor->AWLOCK(FPD_AXI_NOC5_awlock);
    mp_FPD_AXI_NOC5_transactor->AWCACHE(FPD_AXI_NOC5_awcache);
    mp_FPD_AXI_NOC5_transactor->AWPROT(FPD_AXI_NOC5_awprot);
    mp_FPD_AXI_NOC5_transactor->AWVALID(FPD_AXI_NOC5_awvalid);
    mp_FPD_AXI_NOC5_transactor->AWUSER(FPD_AXI_NOC5_awuser);
    mp_FPD_AXI_NOC5_transactor->AWREADY(FPD_AXI_NOC5_awready);
    mp_FPD_AXI_NOC5_transactor->WDATA(FPD_AXI_NOC5_wdata);
    mp_FPD_AXI_NOC5_transactor->WSTRB(FPD_AXI_NOC5_wstrb);
    mp_FPD_AXI_NOC5_transactor->WUSER(FPD_AXI_NOC5_wuser);
    mp_FPD_AXI_NOC5_transactor->WLAST(FPD_AXI_NOC5_wlast);
    mp_FPD_AXI_NOC5_transactor->WVALID(FPD_AXI_NOC5_wvalid);
    mp_FPD_AXI_NOC5_transactor->WREADY(FPD_AXI_NOC5_wready);
    mp_FPD_AXI_NOC5_transactor->BID(FPD_AXI_NOC5_bid);
    mp_FPD_AXI_NOC5_transactor->BRESP(FPD_AXI_NOC5_bresp);
    mp_FPD_AXI_NOC5_transactor->BVALID(FPD_AXI_NOC5_bvalid);
    mp_FPD_AXI_NOC5_transactor->BREADY(FPD_AXI_NOC5_bready);
    mp_FPD_AXI_NOC5_transactor->ARID(FPD_AXI_NOC5_arid);
    mp_FPD_AXI_NOC5_transactor->ARADDR(FPD_AXI_NOC5_araddr);
    mp_FPD_AXI_NOC5_transactor->ARLEN(FPD_AXI_NOC5_arlen);
    mp_FPD_AXI_NOC5_transactor->ARSIZE(FPD_AXI_NOC5_arsize);
    mp_FPD_AXI_NOC5_transactor->ARBURST(FPD_AXI_NOC5_arburst);
    mp_FPD_AXI_NOC5_transactor->ARLOCK(FPD_AXI_NOC5_arlock);
    mp_FPD_AXI_NOC5_transactor->ARCACHE(FPD_AXI_NOC5_arcache);
    mp_FPD_AXI_NOC5_transactor->ARPROT(FPD_AXI_NOC5_arprot);
    mp_FPD_AXI_NOC5_transactor->ARVALID(FPD_AXI_NOC5_arvalid);
    mp_FPD_AXI_NOC5_transactor->ARUSER(FPD_AXI_NOC5_aruser);
    mp_FPD_AXI_NOC5_transactor->ARREADY(FPD_AXI_NOC5_arready);
    mp_FPD_AXI_NOC5_transactor->RID(FPD_AXI_NOC5_rid);
    mp_FPD_AXI_NOC5_transactor->RDATA(FPD_AXI_NOC5_rdata);
    mp_FPD_AXI_NOC5_transactor->RRESP(FPD_AXI_NOC5_rresp);
    mp_FPD_AXI_NOC5_transactor->RLAST(FPD_AXI_NOC5_rlast);
    mp_FPD_AXI_NOC5_transactor->RVALID(FPD_AXI_NOC5_rvalid);
    mp_FPD_AXI_NOC5_transactor->RREADY(FPD_AXI_NOC5_rready);
    mp_FPD_AXI_NOC5_transactor->AWQOS(FPD_AXI_NOC5_awqos);
    mp_FPD_AXI_NOC5_transactor->ARQOS(FPD_AXI_NOC5_arqos);
    mp_FPD_AXI_NOC5_transactor->CLK(fpd_axi_noc5_clk);
    mp_FPD_AXI_NOC5_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC5' transactor sockets

    mp_impl->FPD_AXI_NOC5_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC5_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC5_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC5_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC6' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC6_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC6' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC6_transactor_param_props;
    FPD_AXI_NOC6_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC6_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC6_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC6_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC6_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC6_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC6_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc6_clk");
    FPD_AXI_NOC6_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC6_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC6_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC6_transactor_param_props.addString("INDEX", "6");

    mp_FPD_AXI_NOC6_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC6_transactor", FPD_AXI_NOC6_transactor_param_props);

    // FPD_AXI_NOC6' transactor ports

    mp_FPD_AXI_NOC6_transactor->AWID(FPD_AXI_NOC6_awid);
    mp_FPD_AXI_NOC6_transactor->AWADDR(FPD_AXI_NOC6_awaddr);
    mp_FPD_AXI_NOC6_transactor->AWLEN(FPD_AXI_NOC6_awlen);
    mp_FPD_AXI_NOC6_transactor->AWSIZE(FPD_AXI_NOC6_awsize);
    mp_FPD_AXI_NOC6_transactor->AWBURST(FPD_AXI_NOC6_awburst);
    mp_FPD_AXI_NOC6_transactor->AWLOCK(FPD_AXI_NOC6_awlock);
    mp_FPD_AXI_NOC6_transactor->AWCACHE(FPD_AXI_NOC6_awcache);
    mp_FPD_AXI_NOC6_transactor->AWPROT(FPD_AXI_NOC6_awprot);
    mp_FPD_AXI_NOC6_transactor->AWVALID(FPD_AXI_NOC6_awvalid);
    mp_FPD_AXI_NOC6_transactor->AWUSER(FPD_AXI_NOC6_awuser);
    mp_FPD_AXI_NOC6_transactor->AWREADY(FPD_AXI_NOC6_awready);
    mp_FPD_AXI_NOC6_transactor->WDATA(FPD_AXI_NOC6_wdata);
    mp_FPD_AXI_NOC6_transactor->WSTRB(FPD_AXI_NOC6_wstrb);
    mp_FPD_AXI_NOC6_transactor->WUSER(FPD_AXI_NOC6_wuser);
    mp_FPD_AXI_NOC6_transactor->WLAST(FPD_AXI_NOC6_wlast);
    mp_FPD_AXI_NOC6_transactor->WVALID(FPD_AXI_NOC6_wvalid);
    mp_FPD_AXI_NOC6_transactor->WREADY(FPD_AXI_NOC6_wready);
    mp_FPD_AXI_NOC6_transactor->BID(FPD_AXI_NOC6_bid);
    mp_FPD_AXI_NOC6_transactor->BRESP(FPD_AXI_NOC6_bresp);
    mp_FPD_AXI_NOC6_transactor->BVALID(FPD_AXI_NOC6_bvalid);
    mp_FPD_AXI_NOC6_transactor->BREADY(FPD_AXI_NOC6_bready);
    mp_FPD_AXI_NOC6_transactor->ARID(FPD_AXI_NOC6_arid);
    mp_FPD_AXI_NOC6_transactor->ARADDR(FPD_AXI_NOC6_araddr);
    mp_FPD_AXI_NOC6_transactor->ARLEN(FPD_AXI_NOC6_arlen);
    mp_FPD_AXI_NOC6_transactor->ARSIZE(FPD_AXI_NOC6_arsize);
    mp_FPD_AXI_NOC6_transactor->ARBURST(FPD_AXI_NOC6_arburst);
    mp_FPD_AXI_NOC6_transactor->ARLOCK(FPD_AXI_NOC6_arlock);
    mp_FPD_AXI_NOC6_transactor->ARCACHE(FPD_AXI_NOC6_arcache);
    mp_FPD_AXI_NOC6_transactor->ARPROT(FPD_AXI_NOC6_arprot);
    mp_FPD_AXI_NOC6_transactor->ARVALID(FPD_AXI_NOC6_arvalid);
    mp_FPD_AXI_NOC6_transactor->ARUSER(FPD_AXI_NOC6_aruser);
    mp_FPD_AXI_NOC6_transactor->ARREADY(FPD_AXI_NOC6_arready);
    mp_FPD_AXI_NOC6_transactor->RID(FPD_AXI_NOC6_rid);
    mp_FPD_AXI_NOC6_transactor->RDATA(FPD_AXI_NOC6_rdata);
    mp_FPD_AXI_NOC6_transactor->RRESP(FPD_AXI_NOC6_rresp);
    mp_FPD_AXI_NOC6_transactor->RLAST(FPD_AXI_NOC6_rlast);
    mp_FPD_AXI_NOC6_transactor->RVALID(FPD_AXI_NOC6_rvalid);
    mp_FPD_AXI_NOC6_transactor->RREADY(FPD_AXI_NOC6_rready);
    mp_FPD_AXI_NOC6_transactor->AWQOS(FPD_AXI_NOC6_awqos);
    mp_FPD_AXI_NOC6_transactor->ARQOS(FPD_AXI_NOC6_arqos);
    mp_FPD_AXI_NOC6_transactor->CLK(fpd_axi_noc6_clk);
    mp_FPD_AXI_NOC6_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC6' transactor sockets

    mp_impl->FPD_AXI_NOC6_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC6_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC6_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC6_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'FPD_AXI_NOC7' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC7_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'FPD_AXI_NOC7' transactor parameters
    xsc::common_cpp::properties FPD_AXI_NOC7_transactor_param_props;
    FPD_AXI_NOC7_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC7_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC7_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC7_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC7_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC7_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC7_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc7_clk");
    FPD_AXI_NOC7_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC7_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC7_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC7_transactor_param_props.addString("INDEX", "7");

    mp_FPD_AXI_NOC7_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC7_transactor", FPD_AXI_NOC7_transactor_param_props);

    // FPD_AXI_NOC7' transactor ports

    mp_FPD_AXI_NOC7_transactor->AWID(FPD_AXI_NOC7_awid);
    mp_FPD_AXI_NOC7_transactor->AWADDR(FPD_AXI_NOC7_awaddr);
    mp_FPD_AXI_NOC7_transactor->AWLEN(FPD_AXI_NOC7_awlen);
    mp_FPD_AXI_NOC7_transactor->AWSIZE(FPD_AXI_NOC7_awsize);
    mp_FPD_AXI_NOC7_transactor->AWBURST(FPD_AXI_NOC7_awburst);
    mp_FPD_AXI_NOC7_transactor->AWLOCK(FPD_AXI_NOC7_awlock);
    mp_FPD_AXI_NOC7_transactor->AWCACHE(FPD_AXI_NOC7_awcache);
    mp_FPD_AXI_NOC7_transactor->AWPROT(FPD_AXI_NOC7_awprot);
    mp_FPD_AXI_NOC7_transactor->AWVALID(FPD_AXI_NOC7_awvalid);
    mp_FPD_AXI_NOC7_transactor->AWUSER(FPD_AXI_NOC7_awuser);
    mp_FPD_AXI_NOC7_transactor->AWREADY(FPD_AXI_NOC7_awready);
    mp_FPD_AXI_NOC7_transactor->WDATA(FPD_AXI_NOC7_wdata);
    mp_FPD_AXI_NOC7_transactor->WSTRB(FPD_AXI_NOC7_wstrb);
    mp_FPD_AXI_NOC7_transactor->WUSER(FPD_AXI_NOC7_wuser);
    mp_FPD_AXI_NOC7_transactor->WLAST(FPD_AXI_NOC7_wlast);
    mp_FPD_AXI_NOC7_transactor->WVALID(FPD_AXI_NOC7_wvalid);
    mp_FPD_AXI_NOC7_transactor->WREADY(FPD_AXI_NOC7_wready);
    mp_FPD_AXI_NOC7_transactor->BID(FPD_AXI_NOC7_bid);
    mp_FPD_AXI_NOC7_transactor->BRESP(FPD_AXI_NOC7_bresp);
    mp_FPD_AXI_NOC7_transactor->BVALID(FPD_AXI_NOC7_bvalid);
    mp_FPD_AXI_NOC7_transactor->BREADY(FPD_AXI_NOC7_bready);
    mp_FPD_AXI_NOC7_transactor->ARID(FPD_AXI_NOC7_arid);
    mp_FPD_AXI_NOC7_transactor->ARADDR(FPD_AXI_NOC7_araddr);
    mp_FPD_AXI_NOC7_transactor->ARLEN(FPD_AXI_NOC7_arlen);
    mp_FPD_AXI_NOC7_transactor->ARSIZE(FPD_AXI_NOC7_arsize);
    mp_FPD_AXI_NOC7_transactor->ARBURST(FPD_AXI_NOC7_arburst);
    mp_FPD_AXI_NOC7_transactor->ARLOCK(FPD_AXI_NOC7_arlock);
    mp_FPD_AXI_NOC7_transactor->ARCACHE(FPD_AXI_NOC7_arcache);
    mp_FPD_AXI_NOC7_transactor->ARPROT(FPD_AXI_NOC7_arprot);
    mp_FPD_AXI_NOC7_transactor->ARVALID(FPD_AXI_NOC7_arvalid);
    mp_FPD_AXI_NOC7_transactor->ARUSER(FPD_AXI_NOC7_aruser);
    mp_FPD_AXI_NOC7_transactor->ARREADY(FPD_AXI_NOC7_arready);
    mp_FPD_AXI_NOC7_transactor->RID(FPD_AXI_NOC7_rid);
    mp_FPD_AXI_NOC7_transactor->RDATA(FPD_AXI_NOC7_rdata);
    mp_FPD_AXI_NOC7_transactor->RRESP(FPD_AXI_NOC7_rresp);
    mp_FPD_AXI_NOC7_transactor->RLAST(FPD_AXI_NOC7_rlast);
    mp_FPD_AXI_NOC7_transactor->RVALID(FPD_AXI_NOC7_rvalid);
    mp_FPD_AXI_NOC7_transactor->RREADY(FPD_AXI_NOC7_rready);
    mp_FPD_AXI_NOC7_transactor->AWQOS(FPD_AXI_NOC7_awqos);
    mp_FPD_AXI_NOC7_transactor->ARQOS(FPD_AXI_NOC7_arqos);
    mp_FPD_AXI_NOC7_transactor->CLK(fpd_axi_noc7_clk);
    mp_FPD_AXI_NOC7_transactor->RST(pl0_resetn);

    // FPD_AXI_NOC7' transactor sockets

    mp_impl->FPD_AXI_NOC7_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC7_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC7_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC7_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'LPD_AXI_NOC0' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "LPD_AXI_NOC0_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'LPD_AXI_NOC0' transactor parameters
    xsc::common_cpp::properties LPD_AXI_NOC0_transactor_param_props;
    LPD_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    LPD_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "874991272");
    LPD_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    LPD_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    LPD_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    LPD_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    LPD_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_lpd_axi_noc0_clk");
    LPD_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    LPD_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_rpu");
    LPD_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_RPU_TO_NOC_NMU");
    LPD_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_LPD_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,1,1,16,1>("LPD_AXI_NOC0_transactor", LPD_AXI_NOC0_transactor_param_props);

    // LPD_AXI_NOC0' transactor ports

    mp_LPD_AXI_NOC0_transactor->AWID(LPD_AXI_NOC0_awid);
    mp_LPD_AXI_NOC0_transactor->AWADDR(LPD_AXI_NOC0_awaddr);
    mp_LPD_AXI_NOC0_transactor->AWLEN(LPD_AXI_NOC0_awlen);
    mp_LPD_AXI_NOC0_transactor->AWSIZE(LPD_AXI_NOC0_awsize);
    mp_LPD_AXI_NOC0_transactor->AWBURST(LPD_AXI_NOC0_awburst);
    mp_LPD_AXI_NOC0_transactor->AWLOCK(LPD_AXI_NOC0_awlock);
    mp_LPD_AXI_NOC0_transactor->AWCACHE(LPD_AXI_NOC0_awcache);
    mp_LPD_AXI_NOC0_transactor->AWPROT(LPD_AXI_NOC0_awprot);
    mp_LPD_AXI_NOC0_transactor->AWVALID(LPD_AXI_NOC0_awvalid);
    mp_LPD_AXI_NOC0_transactor->AWUSER(LPD_AXI_NOC0_awuser);
    mp_LPD_AXI_NOC0_transactor->AWREADY(LPD_AXI_NOC0_awready);
    mp_LPD_AXI_NOC0_transactor->WDATA(LPD_AXI_NOC0_wdata);
    mp_LPD_AXI_NOC0_transactor->WSTRB(LPD_AXI_NOC0_wstrb);
    mp_LPD_AXI_NOC0_transactor->WLAST(LPD_AXI_NOC0_wlast);
    mp_LPD_AXI_NOC0_transactor->WVALID(LPD_AXI_NOC0_wvalid);
    mp_LPD_AXI_NOC0_transactor->WREADY(LPD_AXI_NOC0_wready);
    mp_LPD_AXI_NOC0_transactor->BID(LPD_AXI_NOC0_bid);
    mp_LPD_AXI_NOC0_transactor->BRESP(LPD_AXI_NOC0_bresp);
    mp_LPD_AXI_NOC0_transactor->BVALID(LPD_AXI_NOC0_bvalid);
    mp_LPD_AXI_NOC0_transactor->BREADY(LPD_AXI_NOC0_bready);
    mp_LPD_AXI_NOC0_transactor->ARID(LPD_AXI_NOC0_arid);
    mp_LPD_AXI_NOC0_transactor->ARADDR(LPD_AXI_NOC0_araddr);
    mp_LPD_AXI_NOC0_transactor->ARLEN(LPD_AXI_NOC0_arlen);
    mp_LPD_AXI_NOC0_transactor->ARSIZE(LPD_AXI_NOC0_arsize);
    mp_LPD_AXI_NOC0_transactor->ARBURST(LPD_AXI_NOC0_arburst);
    mp_LPD_AXI_NOC0_transactor->ARLOCK(LPD_AXI_NOC0_arlock);
    mp_LPD_AXI_NOC0_transactor->ARCACHE(LPD_AXI_NOC0_arcache);
    mp_LPD_AXI_NOC0_transactor->ARPROT(LPD_AXI_NOC0_arprot);
    mp_LPD_AXI_NOC0_transactor->ARVALID(LPD_AXI_NOC0_arvalid);
    mp_LPD_AXI_NOC0_transactor->ARUSER(LPD_AXI_NOC0_aruser);
    mp_LPD_AXI_NOC0_transactor->ARREADY(LPD_AXI_NOC0_arready);
    mp_LPD_AXI_NOC0_transactor->RID(LPD_AXI_NOC0_rid);
    mp_LPD_AXI_NOC0_transactor->RDATA(LPD_AXI_NOC0_rdata);
    mp_LPD_AXI_NOC0_transactor->RRESP(LPD_AXI_NOC0_rresp);
    mp_LPD_AXI_NOC0_transactor->RLAST(LPD_AXI_NOC0_rlast);
    mp_LPD_AXI_NOC0_transactor->RVALID(LPD_AXI_NOC0_rvalid);
    mp_LPD_AXI_NOC0_transactor->RREADY(LPD_AXI_NOC0_rready);
    mp_LPD_AXI_NOC0_transactor->AWQOS(LPD_AXI_NOC0_awqos);
    mp_LPD_AXI_NOC0_transactor->ARQOS(LPD_AXI_NOC0_arqos);
    mp_LPD_AXI_NOC0_transactor->CLK(lpd_axi_noc0_clk);
    mp_LPD_AXI_NOC0_transactor->RST(pl0_resetn);

    // LPD_AXI_NOC0' transactor sockets

    mp_impl->LPD_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_LPD_AXI_NOC0_transactor->rd_socket));
    mp_impl->LPD_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_LPD_AXI_NOC0_transactor->wr_socket));
  }
  else
  {
  }

  // configure 'PMC_AXI_NOC0' transactor

  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "PMC_AXI_NOC0_TLM_MODE") != 1)
  {
    // Instantiate Socket Stubs

  // 'PMC_AXI_NOC0' transactor parameters
    xsc::common_cpp::properties PMC_AXI_NOC0_transactor_param_props;
    PMC_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    PMC_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "460000000");
    PMC_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    PMC_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    PMC_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    PMC_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    PMC_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    PMC_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_pmc_axi_noc0_clk");
    PMC_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    PMC_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_pmc");
    PMC_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_PMC_TO_NOC_NMU");
    PMC_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_PMC_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,16,16,16>("PMC_AXI_NOC0_transactor", PMC_AXI_NOC0_transactor_param_props);

    // PMC_AXI_NOC0' transactor ports

    mp_PMC_AXI_NOC0_transactor->ARADDR(PMC_AXI_NOC0_araddr);
    mp_PMC_AXI_NOC0_transactor->ARBURST(PMC_AXI_NOC0_arburst);
    mp_PMC_AXI_NOC0_transactor->ARCACHE(PMC_AXI_NOC0_arcache);
    mp_PMC_AXI_NOC0_transactor->ARID(PMC_AXI_NOC0_arid);
    mp_PMC_AXI_NOC0_transactor->ARLEN(PMC_AXI_NOC0_arlen);
    mp_PMC_AXI_NOC0_transactor->ARLOCK(PMC_AXI_NOC0_arlock);
    mp_PMC_AXI_NOC0_transactor->ARPROT(PMC_AXI_NOC0_arprot);
    mp_PMC_AXI_NOC0_transactor->ARQOS(PMC_AXI_NOC0_arqos);
    mp_PMC_AXI_NOC0_transactor->ARREGION(PMC_AXI_NOC0_arregion);
    mp_PMC_AXI_NOC0_transactor->ARSIZE(PMC_AXI_NOC0_arsize);
    mp_PMC_AXI_NOC0_transactor->ARUSER(PMC_AXI_NOC0_aruser);
    mp_PMC_AXI_NOC0_transactor->ARVALID(PMC_AXI_NOC0_arvalid);
    mp_PMC_AXI_NOC0_transactor->AWADDR(PMC_AXI_NOC0_awaddr);
    mp_PMC_AXI_NOC0_transactor->AWBURST(PMC_AXI_NOC0_awburst);
    mp_PMC_AXI_NOC0_transactor->AWCACHE(PMC_AXI_NOC0_awcache);
    mp_PMC_AXI_NOC0_transactor->AWID(PMC_AXI_NOC0_awid);
    mp_PMC_AXI_NOC0_transactor->AWLEN(PMC_AXI_NOC0_awlen);
    mp_PMC_AXI_NOC0_transactor->AWLOCK(PMC_AXI_NOC0_awlock);
    mp_PMC_AXI_NOC0_transactor->AWPROT(PMC_AXI_NOC0_awprot);
    mp_PMC_AXI_NOC0_transactor->AWQOS(PMC_AXI_NOC0_awqos);
    mp_PMC_AXI_NOC0_transactor->AWREGION(PMC_AXI_NOC0_awregion);
    mp_PMC_AXI_NOC0_transactor->AWSIZE(PMC_AXI_NOC0_awsize);
    mp_PMC_AXI_NOC0_transactor->AWUSER(PMC_AXI_NOC0_awuser);
    mp_PMC_AXI_NOC0_transactor->AWVALID(PMC_AXI_NOC0_awvalid);
    mp_PMC_AXI_NOC0_transactor->BREADY(PMC_AXI_NOC0_bready);
    mp_PMC_AXI_NOC0_transactor->RREADY(PMC_AXI_NOC0_rready);
    mp_PMC_AXI_NOC0_transactor->WDATA(PMC_AXI_NOC0_wdata);
    mp_PMC_AXI_NOC0_transactor->WLAST(PMC_AXI_NOC0_wlast);
    mp_PMC_AXI_NOC0_transactor->WSTRB(PMC_AXI_NOC0_wstrb);
    mp_PMC_AXI_NOC0_transactor->WUSER(PMC_AXI_NOC0_wuser);
    mp_PMC_AXI_NOC0_transactor->WVALID(PMC_AXI_NOC0_wvalid);
    mp_PMC_AXI_NOC0_transactor->ARREADY(PMC_AXI_NOC0_arready);
    mp_PMC_AXI_NOC0_transactor->AWREADY(PMC_AXI_NOC0_awready);
    mp_PMC_AXI_NOC0_transactor->BID(PMC_AXI_NOC0_bid);
    mp_PMC_AXI_NOC0_transactor->BRESP(PMC_AXI_NOC0_bresp);
    mp_PMC_AXI_NOC0_transactor->BUSER(PMC_AXI_NOC0_buser);
    mp_PMC_AXI_NOC0_transactor->BVALID(PMC_AXI_NOC0_bvalid);
    mp_PMC_AXI_NOC0_transactor->RDATA(PMC_AXI_NOC0_rdata);
    mp_PMC_AXI_NOC0_transactor->RID(PMC_AXI_NOC0_rid);
    mp_PMC_AXI_NOC0_transactor->RLAST(PMC_AXI_NOC0_rlast);
    mp_PMC_AXI_NOC0_transactor->RRESP(PMC_AXI_NOC0_rresp);
    mp_PMC_AXI_NOC0_transactor->RUSER(PMC_AXI_NOC0_ruser);
    mp_PMC_AXI_NOC0_transactor->RVALID(PMC_AXI_NOC0_rvalid);
    mp_PMC_AXI_NOC0_transactor->WREADY(PMC_AXI_NOC0_wready);
    mp_PMC_AXI_NOC0_transactor->CLK(pmc_axi_noc0_clk);
    mp_PMC_AXI_NOC0_transactor->RST(pl0_resetn);

    // PMC_AXI_NOC0' transactor sockets

    mp_impl->PMC_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_PMC_AXI_NOC0_transactor->rd_socket));
    mp_impl->PMC_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_PMC_AXI_NOC0_transactor->wr_socket));
  }
  else
  {
  }

}

#endif // RIVIERA




#ifdef VCSSYSTEMC
top_led_ps_wizard_0_1::top_led_ps_wizard_0_1(const sc_core::sc_module_name& nm) : top_led_ps_wizard_0_1_sc(nm),  pl0_ref_clk("pl0_ref_clk"), pl0_resetn("pl0_resetn"), fpd_axi_noc0_clk("fpd_axi_noc0_clk"), fpd_axi_noc1_clk("fpd_axi_noc1_clk"), fpd_axi_noc2_clk("fpd_axi_noc2_clk"), fpd_axi_noc3_clk("fpd_axi_noc3_clk"), fpd_axi_noc4_clk("fpd_axi_noc4_clk"), fpd_axi_noc5_clk("fpd_axi_noc5_clk"), fpd_axi_noc6_clk("fpd_axi_noc6_clk"), fpd_axi_noc7_clk("fpd_axi_noc7_clk"), lpd_axi_noc0_clk("lpd_axi_noc0_clk"), pmc_axi_noc0_clk("pmc_axi_noc0_clk"), FPD_AXI_NOC0_awid("FPD_AXI_NOC0_awid"), FPD_AXI_NOC0_awaddr("FPD_AXI_NOC0_awaddr"), FPD_AXI_NOC0_awlen("FPD_AXI_NOC0_awlen"), FPD_AXI_NOC0_awsize("FPD_AXI_NOC0_awsize"), FPD_AXI_NOC0_awburst("FPD_AXI_NOC0_awburst"), FPD_AXI_NOC0_awlock("FPD_AXI_NOC0_awlock"), FPD_AXI_NOC0_awcache("FPD_AXI_NOC0_awcache"), FPD_AXI_NOC0_awprot("FPD_AXI_NOC0_awprot"), FPD_AXI_NOC0_awvalid("FPD_AXI_NOC0_awvalid"), FPD_AXI_NOC0_awuser("FPD_AXI_NOC0_awuser"), FPD_AXI_NOC0_awready("FPD_AXI_NOC0_awready"), FPD_AXI_NOC0_wdata("FPD_AXI_NOC0_wdata"), FPD_AXI_NOC0_wstrb("FPD_AXI_NOC0_wstrb"), FPD_AXI_NOC0_wuser("FPD_AXI_NOC0_wuser"), FPD_AXI_NOC0_wlast("FPD_AXI_NOC0_wlast"), FPD_AXI_NOC0_wvalid("FPD_AXI_NOC0_wvalid"), FPD_AXI_NOC0_wready("FPD_AXI_NOC0_wready"), FPD_AXI_NOC0_bid("FPD_AXI_NOC0_bid"), FPD_AXI_NOC0_bresp("FPD_AXI_NOC0_bresp"), FPD_AXI_NOC0_bvalid("FPD_AXI_NOC0_bvalid"), FPD_AXI_NOC0_bready("FPD_AXI_NOC0_bready"), FPD_AXI_NOC0_arid("FPD_AXI_NOC0_arid"), FPD_AXI_NOC0_araddr("FPD_AXI_NOC0_araddr"), FPD_AXI_NOC0_arlen("FPD_AXI_NOC0_arlen"), FPD_AXI_NOC0_arsize("FPD_AXI_NOC0_arsize"), FPD_AXI_NOC0_arburst("FPD_AXI_NOC0_arburst"), FPD_AXI_NOC0_arlock("FPD_AXI_NOC0_arlock"), FPD_AXI_NOC0_arcache("FPD_AXI_NOC0_arcache"), FPD_AXI_NOC0_arprot("FPD_AXI_NOC0_arprot"), FPD_AXI_NOC0_arvalid("FPD_AXI_NOC0_arvalid"), FPD_AXI_NOC0_aruser("FPD_AXI_NOC0_aruser"), FPD_AXI_NOC0_arready("FPD_AXI_NOC0_arready"), FPD_AXI_NOC0_rid("FPD_AXI_NOC0_rid"), FPD_AXI_NOC0_rdata("FPD_AXI_NOC0_rdata"), FPD_AXI_NOC0_rresp("FPD_AXI_NOC0_rresp"), FPD_AXI_NOC0_rlast("FPD_AXI_NOC0_rlast"), FPD_AXI_NOC0_rvalid("FPD_AXI_NOC0_rvalid"), FPD_AXI_NOC0_rready("FPD_AXI_NOC0_rready"), FPD_AXI_NOC0_awqos("FPD_AXI_NOC0_awqos"), FPD_AXI_NOC0_arqos("FPD_AXI_NOC0_arqos"), FPD_AXI_NOC1_awid("FPD_AXI_NOC1_awid"), FPD_AXI_NOC1_awaddr("FPD_AXI_NOC1_awaddr"), FPD_AXI_NOC1_awlen("FPD_AXI_NOC1_awlen"), FPD_AXI_NOC1_awsize("FPD_AXI_NOC1_awsize"), FPD_AXI_NOC1_awburst("FPD_AXI_NOC1_awburst"), FPD_AXI_NOC1_awlock("FPD_AXI_NOC1_awlock"), FPD_AXI_NOC1_awcache("FPD_AXI_NOC1_awcache"), FPD_AXI_NOC1_awprot("FPD_AXI_NOC1_awprot"), FPD_AXI_NOC1_awvalid("FPD_AXI_NOC1_awvalid"), FPD_AXI_NOC1_awuser("FPD_AXI_NOC1_awuser"), FPD_AXI_NOC1_awready("FPD_AXI_NOC1_awready"), FPD_AXI_NOC1_wdata("FPD_AXI_NOC1_wdata"), FPD_AXI_NOC1_wstrb("FPD_AXI_NOC1_wstrb"), FPD_AXI_NOC1_wuser("FPD_AXI_NOC1_wuser"), FPD_AXI_NOC1_wlast("FPD_AXI_NOC1_wlast"), FPD_AXI_NOC1_wvalid("FPD_AXI_NOC1_wvalid"), FPD_AXI_NOC1_wready("FPD_AXI_NOC1_wready"), FPD_AXI_NOC1_bid("FPD_AXI_NOC1_bid"), FPD_AXI_NOC1_bresp("FPD_AXI_NOC1_bresp"), FPD_AXI_NOC1_bvalid("FPD_AXI_NOC1_bvalid"), FPD_AXI_NOC1_bready("FPD_AXI_NOC1_bready"), FPD_AXI_NOC1_arid("FPD_AXI_NOC1_arid"), FPD_AXI_NOC1_araddr("FPD_AXI_NOC1_araddr"), FPD_AXI_NOC1_arlen("FPD_AXI_NOC1_arlen"), FPD_AXI_NOC1_arsize("FPD_AXI_NOC1_arsize"), FPD_AXI_NOC1_arburst("FPD_AXI_NOC1_arburst"), FPD_AXI_NOC1_arlock("FPD_AXI_NOC1_arlock"), FPD_AXI_NOC1_arcache("FPD_AXI_NOC1_arcache"), FPD_AXI_NOC1_arprot("FPD_AXI_NOC1_arprot"), FPD_AXI_NOC1_arvalid("FPD_AXI_NOC1_arvalid"), FPD_AXI_NOC1_aruser("FPD_AXI_NOC1_aruser"), FPD_AXI_NOC1_arready("FPD_AXI_NOC1_arready"), FPD_AXI_NOC1_rid("FPD_AXI_NOC1_rid"), FPD_AXI_NOC1_rdata("FPD_AXI_NOC1_rdata"), FPD_AXI_NOC1_rresp("FPD_AXI_NOC1_rresp"), FPD_AXI_NOC1_rlast("FPD_AXI_NOC1_rlast"), FPD_AXI_NOC1_rvalid("FPD_AXI_NOC1_rvalid"), FPD_AXI_NOC1_rready("FPD_AXI_NOC1_rready"), FPD_AXI_NOC1_awqos("FPD_AXI_NOC1_awqos"), FPD_AXI_NOC1_arqos("FPD_AXI_NOC1_arqos"), FPD_AXI_NOC2_awid("FPD_AXI_NOC2_awid"), FPD_AXI_NOC2_awaddr("FPD_AXI_NOC2_awaddr"), FPD_AXI_NOC2_awlen("FPD_AXI_NOC2_awlen"), FPD_AXI_NOC2_awsize("FPD_AXI_NOC2_awsize"), FPD_AXI_NOC2_awburst("FPD_AXI_NOC2_awburst"), FPD_AXI_NOC2_awlock("FPD_AXI_NOC2_awlock"), FPD_AXI_NOC2_awcache("FPD_AXI_NOC2_awcache"), FPD_AXI_NOC2_awprot("FPD_AXI_NOC2_awprot"), FPD_AXI_NOC2_awvalid("FPD_AXI_NOC2_awvalid"), FPD_AXI_NOC2_awuser("FPD_AXI_NOC2_awuser"), FPD_AXI_NOC2_awready("FPD_AXI_NOC2_awready"), FPD_AXI_NOC2_wdata("FPD_AXI_NOC2_wdata"), FPD_AXI_NOC2_wstrb("FPD_AXI_NOC2_wstrb"), FPD_AXI_NOC2_wuser("FPD_AXI_NOC2_wuser"), FPD_AXI_NOC2_wlast("FPD_AXI_NOC2_wlast"), FPD_AXI_NOC2_wvalid("FPD_AXI_NOC2_wvalid"), FPD_AXI_NOC2_wready("FPD_AXI_NOC2_wready"), FPD_AXI_NOC2_bid("FPD_AXI_NOC2_bid"), FPD_AXI_NOC2_bresp("FPD_AXI_NOC2_bresp"), FPD_AXI_NOC2_bvalid("FPD_AXI_NOC2_bvalid"), FPD_AXI_NOC2_bready("FPD_AXI_NOC2_bready"), FPD_AXI_NOC2_arid("FPD_AXI_NOC2_arid"), FPD_AXI_NOC2_araddr("FPD_AXI_NOC2_araddr"), FPD_AXI_NOC2_arlen("FPD_AXI_NOC2_arlen"), FPD_AXI_NOC2_arsize("FPD_AXI_NOC2_arsize"), FPD_AXI_NOC2_arburst("FPD_AXI_NOC2_arburst"), FPD_AXI_NOC2_arlock("FPD_AXI_NOC2_arlock"), FPD_AXI_NOC2_arcache("FPD_AXI_NOC2_arcache"), FPD_AXI_NOC2_arprot("FPD_AXI_NOC2_arprot"), FPD_AXI_NOC2_arvalid("FPD_AXI_NOC2_arvalid"), FPD_AXI_NOC2_aruser("FPD_AXI_NOC2_aruser"), FPD_AXI_NOC2_arready("FPD_AXI_NOC2_arready"), FPD_AXI_NOC2_rid("FPD_AXI_NOC2_rid"), FPD_AXI_NOC2_rdata("FPD_AXI_NOC2_rdata"), FPD_AXI_NOC2_rresp("FPD_AXI_NOC2_rresp"), FPD_AXI_NOC2_rlast("FPD_AXI_NOC2_rlast"), FPD_AXI_NOC2_rvalid("FPD_AXI_NOC2_rvalid"), FPD_AXI_NOC2_rready("FPD_AXI_NOC2_rready"), FPD_AXI_NOC2_awqos("FPD_AXI_NOC2_awqos"), FPD_AXI_NOC2_arqos("FPD_AXI_NOC2_arqos"), FPD_AXI_NOC3_awid("FPD_AXI_NOC3_awid"), FPD_AXI_NOC3_awaddr("FPD_AXI_NOC3_awaddr"), FPD_AXI_NOC3_awlen("FPD_AXI_NOC3_awlen"), FPD_AXI_NOC3_awsize("FPD_AXI_NOC3_awsize"), FPD_AXI_NOC3_awburst("FPD_AXI_NOC3_awburst"), FPD_AXI_NOC3_awlock("FPD_AXI_NOC3_awlock"), FPD_AXI_NOC3_awcache("FPD_AXI_NOC3_awcache"), FPD_AXI_NOC3_awprot("FPD_AXI_NOC3_awprot"), FPD_AXI_NOC3_awvalid("FPD_AXI_NOC3_awvalid"), FPD_AXI_NOC3_awuser("FPD_AXI_NOC3_awuser"), FPD_AXI_NOC3_awready("FPD_AXI_NOC3_awready"), FPD_AXI_NOC3_wdata("FPD_AXI_NOC3_wdata"), FPD_AXI_NOC3_wstrb("FPD_AXI_NOC3_wstrb"), FPD_AXI_NOC3_wuser("FPD_AXI_NOC3_wuser"), FPD_AXI_NOC3_wlast("FPD_AXI_NOC3_wlast"), FPD_AXI_NOC3_wvalid("FPD_AXI_NOC3_wvalid"), FPD_AXI_NOC3_wready("FPD_AXI_NOC3_wready"), FPD_AXI_NOC3_bid("FPD_AXI_NOC3_bid"), FPD_AXI_NOC3_bresp("FPD_AXI_NOC3_bresp"), FPD_AXI_NOC3_bvalid("FPD_AXI_NOC3_bvalid"), FPD_AXI_NOC3_bready("FPD_AXI_NOC3_bready"), FPD_AXI_NOC3_arid("FPD_AXI_NOC3_arid"), FPD_AXI_NOC3_araddr("FPD_AXI_NOC3_araddr"), FPD_AXI_NOC3_arlen("FPD_AXI_NOC3_arlen"), FPD_AXI_NOC3_arsize("FPD_AXI_NOC3_arsize"), FPD_AXI_NOC3_arburst("FPD_AXI_NOC3_arburst"), FPD_AXI_NOC3_arlock("FPD_AXI_NOC3_arlock"), FPD_AXI_NOC3_arcache("FPD_AXI_NOC3_arcache"), FPD_AXI_NOC3_arprot("FPD_AXI_NOC3_arprot"), FPD_AXI_NOC3_arvalid("FPD_AXI_NOC3_arvalid"), FPD_AXI_NOC3_aruser("FPD_AXI_NOC3_aruser"), FPD_AXI_NOC3_arready("FPD_AXI_NOC3_arready"), FPD_AXI_NOC3_rid("FPD_AXI_NOC3_rid"), FPD_AXI_NOC3_rdata("FPD_AXI_NOC3_rdata"), FPD_AXI_NOC3_rresp("FPD_AXI_NOC3_rresp"), FPD_AXI_NOC3_rlast("FPD_AXI_NOC3_rlast"), FPD_AXI_NOC3_rvalid("FPD_AXI_NOC3_rvalid"), FPD_AXI_NOC3_rready("FPD_AXI_NOC3_rready"), FPD_AXI_NOC3_awqos("FPD_AXI_NOC3_awqos"), FPD_AXI_NOC3_arqos("FPD_AXI_NOC3_arqos"), FPD_AXI_NOC4_awid("FPD_AXI_NOC4_awid"), FPD_AXI_NOC4_awaddr("FPD_AXI_NOC4_awaddr"), FPD_AXI_NOC4_awlen("FPD_AXI_NOC4_awlen"), FPD_AXI_NOC4_awsize("FPD_AXI_NOC4_awsize"), FPD_AXI_NOC4_awburst("FPD_AXI_NOC4_awburst"), FPD_AXI_NOC4_awlock("FPD_AXI_NOC4_awlock"), FPD_AXI_NOC4_awcache("FPD_AXI_NOC4_awcache"), FPD_AXI_NOC4_awprot("FPD_AXI_NOC4_awprot"), FPD_AXI_NOC4_awvalid("FPD_AXI_NOC4_awvalid"), FPD_AXI_NOC4_awuser("FPD_AXI_NOC4_awuser"), FPD_AXI_NOC4_awready("FPD_AXI_NOC4_awready"), FPD_AXI_NOC4_wdata("FPD_AXI_NOC4_wdata"), FPD_AXI_NOC4_wstrb("FPD_AXI_NOC4_wstrb"), FPD_AXI_NOC4_wuser("FPD_AXI_NOC4_wuser"), FPD_AXI_NOC4_wlast("FPD_AXI_NOC4_wlast"), FPD_AXI_NOC4_wvalid("FPD_AXI_NOC4_wvalid"), FPD_AXI_NOC4_wready("FPD_AXI_NOC4_wready"), FPD_AXI_NOC4_bid("FPD_AXI_NOC4_bid"), FPD_AXI_NOC4_bresp("FPD_AXI_NOC4_bresp"), FPD_AXI_NOC4_bvalid("FPD_AXI_NOC4_bvalid"), FPD_AXI_NOC4_bready("FPD_AXI_NOC4_bready"), FPD_AXI_NOC4_arid("FPD_AXI_NOC4_arid"), FPD_AXI_NOC4_araddr("FPD_AXI_NOC4_araddr"), FPD_AXI_NOC4_arlen("FPD_AXI_NOC4_arlen"), FPD_AXI_NOC4_arsize("FPD_AXI_NOC4_arsize"), FPD_AXI_NOC4_arburst("FPD_AXI_NOC4_arburst"), FPD_AXI_NOC4_arlock("FPD_AXI_NOC4_arlock"), FPD_AXI_NOC4_arcache("FPD_AXI_NOC4_arcache"), FPD_AXI_NOC4_arprot("FPD_AXI_NOC4_arprot"), FPD_AXI_NOC4_arvalid("FPD_AXI_NOC4_arvalid"), FPD_AXI_NOC4_aruser("FPD_AXI_NOC4_aruser"), FPD_AXI_NOC4_arready("FPD_AXI_NOC4_arready"), FPD_AXI_NOC4_rid("FPD_AXI_NOC4_rid"), FPD_AXI_NOC4_rdata("FPD_AXI_NOC4_rdata"), FPD_AXI_NOC4_rresp("FPD_AXI_NOC4_rresp"), FPD_AXI_NOC4_rlast("FPD_AXI_NOC4_rlast"), FPD_AXI_NOC4_rvalid("FPD_AXI_NOC4_rvalid"), FPD_AXI_NOC4_rready("FPD_AXI_NOC4_rready"), FPD_AXI_NOC4_awqos("FPD_AXI_NOC4_awqos"), FPD_AXI_NOC4_arqos("FPD_AXI_NOC4_arqos"), FPD_AXI_NOC5_awid("FPD_AXI_NOC5_awid"), FPD_AXI_NOC5_awaddr("FPD_AXI_NOC5_awaddr"), FPD_AXI_NOC5_awlen("FPD_AXI_NOC5_awlen"), FPD_AXI_NOC5_awsize("FPD_AXI_NOC5_awsize"), FPD_AXI_NOC5_awburst("FPD_AXI_NOC5_awburst"), FPD_AXI_NOC5_awlock("FPD_AXI_NOC5_awlock"), FPD_AXI_NOC5_awcache("FPD_AXI_NOC5_awcache"), FPD_AXI_NOC5_awprot("FPD_AXI_NOC5_awprot"), FPD_AXI_NOC5_awvalid("FPD_AXI_NOC5_awvalid"), FPD_AXI_NOC5_awuser("FPD_AXI_NOC5_awuser"), FPD_AXI_NOC5_awready("FPD_AXI_NOC5_awready"), FPD_AXI_NOC5_wdata("FPD_AXI_NOC5_wdata"), FPD_AXI_NOC5_wstrb("FPD_AXI_NOC5_wstrb"), FPD_AXI_NOC5_wuser("FPD_AXI_NOC5_wuser"), FPD_AXI_NOC5_wlast("FPD_AXI_NOC5_wlast"), FPD_AXI_NOC5_wvalid("FPD_AXI_NOC5_wvalid"), FPD_AXI_NOC5_wready("FPD_AXI_NOC5_wready"), FPD_AXI_NOC5_bid("FPD_AXI_NOC5_bid"), FPD_AXI_NOC5_bresp("FPD_AXI_NOC5_bresp"), FPD_AXI_NOC5_bvalid("FPD_AXI_NOC5_bvalid"), FPD_AXI_NOC5_bready("FPD_AXI_NOC5_bready"), FPD_AXI_NOC5_arid("FPD_AXI_NOC5_arid"), FPD_AXI_NOC5_araddr("FPD_AXI_NOC5_araddr"), FPD_AXI_NOC5_arlen("FPD_AXI_NOC5_arlen"), FPD_AXI_NOC5_arsize("FPD_AXI_NOC5_arsize"), FPD_AXI_NOC5_arburst("FPD_AXI_NOC5_arburst"), FPD_AXI_NOC5_arlock("FPD_AXI_NOC5_arlock"), FPD_AXI_NOC5_arcache("FPD_AXI_NOC5_arcache"), FPD_AXI_NOC5_arprot("FPD_AXI_NOC5_arprot"), FPD_AXI_NOC5_arvalid("FPD_AXI_NOC5_arvalid"), FPD_AXI_NOC5_aruser("FPD_AXI_NOC5_aruser"), FPD_AXI_NOC5_arready("FPD_AXI_NOC5_arready"), FPD_AXI_NOC5_rid("FPD_AXI_NOC5_rid"), FPD_AXI_NOC5_rdata("FPD_AXI_NOC5_rdata"), FPD_AXI_NOC5_rresp("FPD_AXI_NOC5_rresp"), FPD_AXI_NOC5_rlast("FPD_AXI_NOC5_rlast"), FPD_AXI_NOC5_rvalid("FPD_AXI_NOC5_rvalid"), FPD_AXI_NOC5_rready("FPD_AXI_NOC5_rready"), FPD_AXI_NOC5_awqos("FPD_AXI_NOC5_awqos"), FPD_AXI_NOC5_arqos("FPD_AXI_NOC5_arqos"), FPD_AXI_NOC6_awid("FPD_AXI_NOC6_awid"), FPD_AXI_NOC6_awaddr("FPD_AXI_NOC6_awaddr"), FPD_AXI_NOC6_awlen("FPD_AXI_NOC6_awlen"), FPD_AXI_NOC6_awsize("FPD_AXI_NOC6_awsize"), FPD_AXI_NOC6_awburst("FPD_AXI_NOC6_awburst"), FPD_AXI_NOC6_awlock("FPD_AXI_NOC6_awlock"), FPD_AXI_NOC6_awcache("FPD_AXI_NOC6_awcache"), FPD_AXI_NOC6_awprot("FPD_AXI_NOC6_awprot"), FPD_AXI_NOC6_awvalid("FPD_AXI_NOC6_awvalid"), FPD_AXI_NOC6_awuser("FPD_AXI_NOC6_awuser"), FPD_AXI_NOC6_awready("FPD_AXI_NOC6_awready"), FPD_AXI_NOC6_wdata("FPD_AXI_NOC6_wdata"), FPD_AXI_NOC6_wstrb("FPD_AXI_NOC6_wstrb"), FPD_AXI_NOC6_wuser("FPD_AXI_NOC6_wuser"), FPD_AXI_NOC6_wlast("FPD_AXI_NOC6_wlast"), FPD_AXI_NOC6_wvalid("FPD_AXI_NOC6_wvalid"), FPD_AXI_NOC6_wready("FPD_AXI_NOC6_wready"), FPD_AXI_NOC6_bid("FPD_AXI_NOC6_bid"), FPD_AXI_NOC6_bresp("FPD_AXI_NOC6_bresp"), FPD_AXI_NOC6_bvalid("FPD_AXI_NOC6_bvalid"), FPD_AXI_NOC6_bready("FPD_AXI_NOC6_bready"), FPD_AXI_NOC6_arid("FPD_AXI_NOC6_arid"), FPD_AXI_NOC6_araddr("FPD_AXI_NOC6_araddr"), FPD_AXI_NOC6_arlen("FPD_AXI_NOC6_arlen"), FPD_AXI_NOC6_arsize("FPD_AXI_NOC6_arsize"), FPD_AXI_NOC6_arburst("FPD_AXI_NOC6_arburst"), FPD_AXI_NOC6_arlock("FPD_AXI_NOC6_arlock"), FPD_AXI_NOC6_arcache("FPD_AXI_NOC6_arcache"), FPD_AXI_NOC6_arprot("FPD_AXI_NOC6_arprot"), FPD_AXI_NOC6_arvalid("FPD_AXI_NOC6_arvalid"), FPD_AXI_NOC6_aruser("FPD_AXI_NOC6_aruser"), FPD_AXI_NOC6_arready("FPD_AXI_NOC6_arready"), FPD_AXI_NOC6_rid("FPD_AXI_NOC6_rid"), FPD_AXI_NOC6_rdata("FPD_AXI_NOC6_rdata"), FPD_AXI_NOC6_rresp("FPD_AXI_NOC6_rresp"), FPD_AXI_NOC6_rlast("FPD_AXI_NOC6_rlast"), FPD_AXI_NOC6_rvalid("FPD_AXI_NOC6_rvalid"), FPD_AXI_NOC6_rready("FPD_AXI_NOC6_rready"), FPD_AXI_NOC6_awqos("FPD_AXI_NOC6_awqos"), FPD_AXI_NOC6_arqos("FPD_AXI_NOC6_arqos"), FPD_AXI_NOC7_awid("FPD_AXI_NOC7_awid"), FPD_AXI_NOC7_awaddr("FPD_AXI_NOC7_awaddr"), FPD_AXI_NOC7_awlen("FPD_AXI_NOC7_awlen"), FPD_AXI_NOC7_awsize("FPD_AXI_NOC7_awsize"), FPD_AXI_NOC7_awburst("FPD_AXI_NOC7_awburst"), FPD_AXI_NOC7_awlock("FPD_AXI_NOC7_awlock"), FPD_AXI_NOC7_awcache("FPD_AXI_NOC7_awcache"), FPD_AXI_NOC7_awprot("FPD_AXI_NOC7_awprot"), FPD_AXI_NOC7_awvalid("FPD_AXI_NOC7_awvalid"), FPD_AXI_NOC7_awuser("FPD_AXI_NOC7_awuser"), FPD_AXI_NOC7_awready("FPD_AXI_NOC7_awready"), FPD_AXI_NOC7_wdata("FPD_AXI_NOC7_wdata"), FPD_AXI_NOC7_wstrb("FPD_AXI_NOC7_wstrb"), FPD_AXI_NOC7_wuser("FPD_AXI_NOC7_wuser"), FPD_AXI_NOC7_wlast("FPD_AXI_NOC7_wlast"), FPD_AXI_NOC7_wvalid("FPD_AXI_NOC7_wvalid"), FPD_AXI_NOC7_wready("FPD_AXI_NOC7_wready"), FPD_AXI_NOC7_bid("FPD_AXI_NOC7_bid"), FPD_AXI_NOC7_bresp("FPD_AXI_NOC7_bresp"), FPD_AXI_NOC7_bvalid("FPD_AXI_NOC7_bvalid"), FPD_AXI_NOC7_bready("FPD_AXI_NOC7_bready"), FPD_AXI_NOC7_arid("FPD_AXI_NOC7_arid"), FPD_AXI_NOC7_araddr("FPD_AXI_NOC7_araddr"), FPD_AXI_NOC7_arlen("FPD_AXI_NOC7_arlen"), FPD_AXI_NOC7_arsize("FPD_AXI_NOC7_arsize"), FPD_AXI_NOC7_arburst("FPD_AXI_NOC7_arburst"), FPD_AXI_NOC7_arlock("FPD_AXI_NOC7_arlock"), FPD_AXI_NOC7_arcache("FPD_AXI_NOC7_arcache"), FPD_AXI_NOC7_arprot("FPD_AXI_NOC7_arprot"), FPD_AXI_NOC7_arvalid("FPD_AXI_NOC7_arvalid"), FPD_AXI_NOC7_aruser("FPD_AXI_NOC7_aruser"), FPD_AXI_NOC7_arready("FPD_AXI_NOC7_arready"), FPD_AXI_NOC7_rid("FPD_AXI_NOC7_rid"), FPD_AXI_NOC7_rdata("FPD_AXI_NOC7_rdata"), FPD_AXI_NOC7_rresp("FPD_AXI_NOC7_rresp"), FPD_AXI_NOC7_rlast("FPD_AXI_NOC7_rlast"), FPD_AXI_NOC7_rvalid("FPD_AXI_NOC7_rvalid"), FPD_AXI_NOC7_rready("FPD_AXI_NOC7_rready"), FPD_AXI_NOC7_awqos("FPD_AXI_NOC7_awqos"), FPD_AXI_NOC7_arqos("FPD_AXI_NOC7_arqos"), LPD_AXI_NOC0_awid("LPD_AXI_NOC0_awid"), LPD_AXI_NOC0_awaddr("LPD_AXI_NOC0_awaddr"), LPD_AXI_NOC0_awlen("LPD_AXI_NOC0_awlen"), LPD_AXI_NOC0_awsize("LPD_AXI_NOC0_awsize"), LPD_AXI_NOC0_awburst("LPD_AXI_NOC0_awburst"), LPD_AXI_NOC0_awlock("LPD_AXI_NOC0_awlock"), LPD_AXI_NOC0_awcache("LPD_AXI_NOC0_awcache"), LPD_AXI_NOC0_awprot("LPD_AXI_NOC0_awprot"), LPD_AXI_NOC0_awvalid("LPD_AXI_NOC0_awvalid"), LPD_AXI_NOC0_awuser("LPD_AXI_NOC0_awuser"), LPD_AXI_NOC0_awready("LPD_AXI_NOC0_awready"), LPD_AXI_NOC0_wdata("LPD_AXI_NOC0_wdata"), LPD_AXI_NOC0_wstrb("LPD_AXI_NOC0_wstrb"), LPD_AXI_NOC0_wlast("LPD_AXI_NOC0_wlast"), LPD_AXI_NOC0_wvalid("LPD_AXI_NOC0_wvalid"), LPD_AXI_NOC0_wready("LPD_AXI_NOC0_wready"), LPD_AXI_NOC0_bid("LPD_AXI_NOC0_bid"), LPD_AXI_NOC0_bresp("LPD_AXI_NOC0_bresp"), LPD_AXI_NOC0_bvalid("LPD_AXI_NOC0_bvalid"), LPD_AXI_NOC0_bready("LPD_AXI_NOC0_bready"), LPD_AXI_NOC0_arid("LPD_AXI_NOC0_arid"), LPD_AXI_NOC0_araddr("LPD_AXI_NOC0_araddr"), LPD_AXI_NOC0_arlen("LPD_AXI_NOC0_arlen"), LPD_AXI_NOC0_arsize("LPD_AXI_NOC0_arsize"), LPD_AXI_NOC0_arburst("LPD_AXI_NOC0_arburst"), LPD_AXI_NOC0_arlock("LPD_AXI_NOC0_arlock"), LPD_AXI_NOC0_arcache("LPD_AXI_NOC0_arcache"), LPD_AXI_NOC0_arprot("LPD_AXI_NOC0_arprot"), LPD_AXI_NOC0_arvalid("LPD_AXI_NOC0_arvalid"), LPD_AXI_NOC0_aruser("LPD_AXI_NOC0_aruser"), LPD_AXI_NOC0_arready("LPD_AXI_NOC0_arready"), LPD_AXI_NOC0_rid("LPD_AXI_NOC0_rid"), LPD_AXI_NOC0_rdata("LPD_AXI_NOC0_rdata"), LPD_AXI_NOC0_rresp("LPD_AXI_NOC0_rresp"), LPD_AXI_NOC0_rlast("LPD_AXI_NOC0_rlast"), LPD_AXI_NOC0_rvalid("LPD_AXI_NOC0_rvalid"), LPD_AXI_NOC0_rready("LPD_AXI_NOC0_rready"), LPD_AXI_NOC0_awqos("LPD_AXI_NOC0_awqos"), LPD_AXI_NOC0_arqos("LPD_AXI_NOC0_arqos"), PMC_AXI_NOC0_araddr("PMC_AXI_NOC0_araddr"), PMC_AXI_NOC0_arburst("PMC_AXI_NOC0_arburst"), PMC_AXI_NOC0_arcache("PMC_AXI_NOC0_arcache"), PMC_AXI_NOC0_arid("PMC_AXI_NOC0_arid"), PMC_AXI_NOC0_arlen("PMC_AXI_NOC0_arlen"), PMC_AXI_NOC0_arlock("PMC_AXI_NOC0_arlock"), PMC_AXI_NOC0_arprot("PMC_AXI_NOC0_arprot"), PMC_AXI_NOC0_arqos("PMC_AXI_NOC0_arqos"), PMC_AXI_NOC0_arregion("PMC_AXI_NOC0_arregion"), PMC_AXI_NOC0_arsize("PMC_AXI_NOC0_arsize"), PMC_AXI_NOC0_aruser("PMC_AXI_NOC0_aruser"), PMC_AXI_NOC0_arvalid("PMC_AXI_NOC0_arvalid"), PMC_AXI_NOC0_awaddr("PMC_AXI_NOC0_awaddr"), PMC_AXI_NOC0_awburst("PMC_AXI_NOC0_awburst"), PMC_AXI_NOC0_awcache("PMC_AXI_NOC0_awcache"), PMC_AXI_NOC0_awid("PMC_AXI_NOC0_awid"), PMC_AXI_NOC0_awlen("PMC_AXI_NOC0_awlen"), PMC_AXI_NOC0_awlock("PMC_AXI_NOC0_awlock"), PMC_AXI_NOC0_awprot("PMC_AXI_NOC0_awprot"), PMC_AXI_NOC0_awqos("PMC_AXI_NOC0_awqos"), PMC_AXI_NOC0_awregion("PMC_AXI_NOC0_awregion"), PMC_AXI_NOC0_awsize("PMC_AXI_NOC0_awsize"), PMC_AXI_NOC0_awuser("PMC_AXI_NOC0_awuser"), PMC_AXI_NOC0_awvalid("PMC_AXI_NOC0_awvalid"), PMC_AXI_NOC0_bready("PMC_AXI_NOC0_bready"), PMC_AXI_NOC0_rready("PMC_AXI_NOC0_rready"), PMC_AXI_NOC0_wdata("PMC_AXI_NOC0_wdata"), PMC_AXI_NOC0_wid("PMC_AXI_NOC0_wid"), PMC_AXI_NOC0_wlast("PMC_AXI_NOC0_wlast"), PMC_AXI_NOC0_wstrb("PMC_AXI_NOC0_wstrb"), PMC_AXI_NOC0_wuser("PMC_AXI_NOC0_wuser"), PMC_AXI_NOC0_wvalid("PMC_AXI_NOC0_wvalid"), PMC_AXI_NOC0_arready("PMC_AXI_NOC0_arready"), PMC_AXI_NOC0_awready("PMC_AXI_NOC0_awready"), PMC_AXI_NOC0_bid("PMC_AXI_NOC0_bid"), PMC_AXI_NOC0_bresp("PMC_AXI_NOC0_bresp"), PMC_AXI_NOC0_buser("PMC_AXI_NOC0_buser"), PMC_AXI_NOC0_bvalid("PMC_AXI_NOC0_bvalid"), PMC_AXI_NOC0_rdata("PMC_AXI_NOC0_rdata"), PMC_AXI_NOC0_rid("PMC_AXI_NOC0_rid"), PMC_AXI_NOC0_rlast("PMC_AXI_NOC0_rlast"), PMC_AXI_NOC0_rresp("PMC_AXI_NOC0_rresp"), PMC_AXI_NOC0_ruser("PMC_AXI_NOC0_ruser"), PMC_AXI_NOC0_rvalid("PMC_AXI_NOC0_rvalid"), PMC_AXI_NOC0_wready("PMC_AXI_NOC0_wready")
{
  // initialize pins
  mp_impl->pl0_ref_clk(pl0_ref_clk);
  mp_impl->pl0_resetn(pl0_resetn);
  mp_impl->fpd_axi_noc0_clk(fpd_axi_noc0_clk);
  mp_impl->fpd_axi_noc1_clk(fpd_axi_noc1_clk);
  mp_impl->fpd_axi_noc2_clk(fpd_axi_noc2_clk);
  mp_impl->fpd_axi_noc3_clk(fpd_axi_noc3_clk);
  mp_impl->fpd_axi_noc4_clk(fpd_axi_noc4_clk);
  mp_impl->fpd_axi_noc5_clk(fpd_axi_noc5_clk);
  mp_impl->fpd_axi_noc6_clk(fpd_axi_noc6_clk);
  mp_impl->fpd_axi_noc7_clk(fpd_axi_noc7_clk);
  mp_impl->lpd_axi_noc0_clk(lpd_axi_noc0_clk);
  mp_impl->pmc_axi_noc0_clk(pmc_axi_noc0_clk);

  // initialize transactors
  mp_FPD_AXI_NOC0_transactor = NULL;
  mp_FPD_AXI_NOC1_transactor = NULL;
  mp_FPD_AXI_NOC2_transactor = NULL;
  mp_FPD_AXI_NOC3_transactor = NULL;
  mp_FPD_AXI_NOC4_transactor = NULL;
  mp_FPD_AXI_NOC5_transactor = NULL;
  mp_FPD_AXI_NOC6_transactor = NULL;
  mp_FPD_AXI_NOC7_transactor = NULL;
  mp_LPD_AXI_NOC0_transactor = NULL;
  mp_PMC_AXI_NOC0_transactor = NULL;

  // Instantiate Socket Stubs

  // configure FPD_AXI_NOC0_transactor
    xsc::common_cpp::properties FPD_AXI_NOC0_transactor_param_props;
    FPD_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc0_clk");
    FPD_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_FPD_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC0_transactor", FPD_AXI_NOC0_transactor_param_props);
  mp_FPD_AXI_NOC0_transactor->AWID(FPD_AXI_NOC0_awid);
  mp_FPD_AXI_NOC0_transactor->AWADDR(FPD_AXI_NOC0_awaddr);
  mp_FPD_AXI_NOC0_transactor->AWLEN(FPD_AXI_NOC0_awlen);
  mp_FPD_AXI_NOC0_transactor->AWSIZE(FPD_AXI_NOC0_awsize);
  mp_FPD_AXI_NOC0_transactor->AWBURST(FPD_AXI_NOC0_awburst);
  mp_FPD_AXI_NOC0_transactor->AWLOCK(FPD_AXI_NOC0_awlock);
  mp_FPD_AXI_NOC0_transactor->AWCACHE(FPD_AXI_NOC0_awcache);
  mp_FPD_AXI_NOC0_transactor->AWPROT(FPD_AXI_NOC0_awprot);
  mp_FPD_AXI_NOC0_transactor->AWVALID(FPD_AXI_NOC0_awvalid);
  mp_FPD_AXI_NOC0_transactor->AWUSER(FPD_AXI_NOC0_awuser);
  mp_FPD_AXI_NOC0_transactor->AWREADY(FPD_AXI_NOC0_awready);
  mp_FPD_AXI_NOC0_transactor->WDATA(FPD_AXI_NOC0_wdata);
  mp_FPD_AXI_NOC0_transactor->WSTRB(FPD_AXI_NOC0_wstrb);
  mp_FPD_AXI_NOC0_transactor->WUSER(FPD_AXI_NOC0_wuser);
  mp_FPD_AXI_NOC0_transactor->WLAST(FPD_AXI_NOC0_wlast);
  mp_FPD_AXI_NOC0_transactor->WVALID(FPD_AXI_NOC0_wvalid);
  mp_FPD_AXI_NOC0_transactor->WREADY(FPD_AXI_NOC0_wready);
  mp_FPD_AXI_NOC0_transactor->BID(FPD_AXI_NOC0_bid);
  mp_FPD_AXI_NOC0_transactor->BRESP(FPD_AXI_NOC0_bresp);
  mp_FPD_AXI_NOC0_transactor->BVALID(FPD_AXI_NOC0_bvalid);
  mp_FPD_AXI_NOC0_transactor->BREADY(FPD_AXI_NOC0_bready);
  mp_FPD_AXI_NOC0_transactor->ARID(FPD_AXI_NOC0_arid);
  mp_FPD_AXI_NOC0_transactor->ARADDR(FPD_AXI_NOC0_araddr);
  mp_FPD_AXI_NOC0_transactor->ARLEN(FPD_AXI_NOC0_arlen);
  mp_FPD_AXI_NOC0_transactor->ARSIZE(FPD_AXI_NOC0_arsize);
  mp_FPD_AXI_NOC0_transactor->ARBURST(FPD_AXI_NOC0_arburst);
  mp_FPD_AXI_NOC0_transactor->ARLOCK(FPD_AXI_NOC0_arlock);
  mp_FPD_AXI_NOC0_transactor->ARCACHE(FPD_AXI_NOC0_arcache);
  mp_FPD_AXI_NOC0_transactor->ARPROT(FPD_AXI_NOC0_arprot);
  mp_FPD_AXI_NOC0_transactor->ARVALID(FPD_AXI_NOC0_arvalid);
  mp_FPD_AXI_NOC0_transactor->ARUSER(FPD_AXI_NOC0_aruser);
  mp_FPD_AXI_NOC0_transactor->ARREADY(FPD_AXI_NOC0_arready);
  mp_FPD_AXI_NOC0_transactor->RID(FPD_AXI_NOC0_rid);
  mp_FPD_AXI_NOC0_transactor->RDATA(FPD_AXI_NOC0_rdata);
  mp_FPD_AXI_NOC0_transactor->RRESP(FPD_AXI_NOC0_rresp);
  mp_FPD_AXI_NOC0_transactor->RLAST(FPD_AXI_NOC0_rlast);
  mp_FPD_AXI_NOC0_transactor->RVALID(FPD_AXI_NOC0_rvalid);
  mp_FPD_AXI_NOC0_transactor->RREADY(FPD_AXI_NOC0_rready);
  mp_FPD_AXI_NOC0_transactor->AWQOS(FPD_AXI_NOC0_awqos);
  mp_FPD_AXI_NOC0_transactor->ARQOS(FPD_AXI_NOC0_arqos);
  mp_FPD_AXI_NOC0_transactor->CLK(fpd_axi_noc0_clk);
  mp_FPD_AXI_NOC0_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC1_transactor
    xsc::common_cpp::properties FPD_AXI_NOC1_transactor_param_props;
    FPD_AXI_NOC1_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC1_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC1_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC1_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC1_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC1_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC1_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc1_clk");
    FPD_AXI_NOC1_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC1_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC1_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC1_transactor_param_props.addString("INDEX", "1");

    mp_FPD_AXI_NOC1_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC1_transactor", FPD_AXI_NOC1_transactor_param_props);
  mp_FPD_AXI_NOC1_transactor->AWID(FPD_AXI_NOC1_awid);
  mp_FPD_AXI_NOC1_transactor->AWADDR(FPD_AXI_NOC1_awaddr);
  mp_FPD_AXI_NOC1_transactor->AWLEN(FPD_AXI_NOC1_awlen);
  mp_FPD_AXI_NOC1_transactor->AWSIZE(FPD_AXI_NOC1_awsize);
  mp_FPD_AXI_NOC1_transactor->AWBURST(FPD_AXI_NOC1_awburst);
  mp_FPD_AXI_NOC1_transactor->AWLOCK(FPD_AXI_NOC1_awlock);
  mp_FPD_AXI_NOC1_transactor->AWCACHE(FPD_AXI_NOC1_awcache);
  mp_FPD_AXI_NOC1_transactor->AWPROT(FPD_AXI_NOC1_awprot);
  mp_FPD_AXI_NOC1_transactor->AWVALID(FPD_AXI_NOC1_awvalid);
  mp_FPD_AXI_NOC1_transactor->AWUSER(FPD_AXI_NOC1_awuser);
  mp_FPD_AXI_NOC1_transactor->AWREADY(FPD_AXI_NOC1_awready);
  mp_FPD_AXI_NOC1_transactor->WDATA(FPD_AXI_NOC1_wdata);
  mp_FPD_AXI_NOC1_transactor->WSTRB(FPD_AXI_NOC1_wstrb);
  mp_FPD_AXI_NOC1_transactor->WUSER(FPD_AXI_NOC1_wuser);
  mp_FPD_AXI_NOC1_transactor->WLAST(FPD_AXI_NOC1_wlast);
  mp_FPD_AXI_NOC1_transactor->WVALID(FPD_AXI_NOC1_wvalid);
  mp_FPD_AXI_NOC1_transactor->WREADY(FPD_AXI_NOC1_wready);
  mp_FPD_AXI_NOC1_transactor->BID(FPD_AXI_NOC1_bid);
  mp_FPD_AXI_NOC1_transactor->BRESP(FPD_AXI_NOC1_bresp);
  mp_FPD_AXI_NOC1_transactor->BVALID(FPD_AXI_NOC1_bvalid);
  mp_FPD_AXI_NOC1_transactor->BREADY(FPD_AXI_NOC1_bready);
  mp_FPD_AXI_NOC1_transactor->ARID(FPD_AXI_NOC1_arid);
  mp_FPD_AXI_NOC1_transactor->ARADDR(FPD_AXI_NOC1_araddr);
  mp_FPD_AXI_NOC1_transactor->ARLEN(FPD_AXI_NOC1_arlen);
  mp_FPD_AXI_NOC1_transactor->ARSIZE(FPD_AXI_NOC1_arsize);
  mp_FPD_AXI_NOC1_transactor->ARBURST(FPD_AXI_NOC1_arburst);
  mp_FPD_AXI_NOC1_transactor->ARLOCK(FPD_AXI_NOC1_arlock);
  mp_FPD_AXI_NOC1_transactor->ARCACHE(FPD_AXI_NOC1_arcache);
  mp_FPD_AXI_NOC1_transactor->ARPROT(FPD_AXI_NOC1_arprot);
  mp_FPD_AXI_NOC1_transactor->ARVALID(FPD_AXI_NOC1_arvalid);
  mp_FPD_AXI_NOC1_transactor->ARUSER(FPD_AXI_NOC1_aruser);
  mp_FPD_AXI_NOC1_transactor->ARREADY(FPD_AXI_NOC1_arready);
  mp_FPD_AXI_NOC1_transactor->RID(FPD_AXI_NOC1_rid);
  mp_FPD_AXI_NOC1_transactor->RDATA(FPD_AXI_NOC1_rdata);
  mp_FPD_AXI_NOC1_transactor->RRESP(FPD_AXI_NOC1_rresp);
  mp_FPD_AXI_NOC1_transactor->RLAST(FPD_AXI_NOC1_rlast);
  mp_FPD_AXI_NOC1_transactor->RVALID(FPD_AXI_NOC1_rvalid);
  mp_FPD_AXI_NOC1_transactor->RREADY(FPD_AXI_NOC1_rready);
  mp_FPD_AXI_NOC1_transactor->AWQOS(FPD_AXI_NOC1_awqos);
  mp_FPD_AXI_NOC1_transactor->ARQOS(FPD_AXI_NOC1_arqos);
  mp_FPD_AXI_NOC1_transactor->CLK(fpd_axi_noc1_clk);
  mp_FPD_AXI_NOC1_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC2_transactor
    xsc::common_cpp::properties FPD_AXI_NOC2_transactor_param_props;
    FPD_AXI_NOC2_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC2_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC2_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC2_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC2_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC2_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC2_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc2_clk");
    FPD_AXI_NOC2_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC2_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC2_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC2_transactor_param_props.addString("INDEX", "2");

    mp_FPD_AXI_NOC2_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC2_transactor", FPD_AXI_NOC2_transactor_param_props);
  mp_FPD_AXI_NOC2_transactor->AWID(FPD_AXI_NOC2_awid);
  mp_FPD_AXI_NOC2_transactor->AWADDR(FPD_AXI_NOC2_awaddr);
  mp_FPD_AXI_NOC2_transactor->AWLEN(FPD_AXI_NOC2_awlen);
  mp_FPD_AXI_NOC2_transactor->AWSIZE(FPD_AXI_NOC2_awsize);
  mp_FPD_AXI_NOC2_transactor->AWBURST(FPD_AXI_NOC2_awburst);
  mp_FPD_AXI_NOC2_transactor->AWLOCK(FPD_AXI_NOC2_awlock);
  mp_FPD_AXI_NOC2_transactor->AWCACHE(FPD_AXI_NOC2_awcache);
  mp_FPD_AXI_NOC2_transactor->AWPROT(FPD_AXI_NOC2_awprot);
  mp_FPD_AXI_NOC2_transactor->AWVALID(FPD_AXI_NOC2_awvalid);
  mp_FPD_AXI_NOC2_transactor->AWUSER(FPD_AXI_NOC2_awuser);
  mp_FPD_AXI_NOC2_transactor->AWREADY(FPD_AXI_NOC2_awready);
  mp_FPD_AXI_NOC2_transactor->WDATA(FPD_AXI_NOC2_wdata);
  mp_FPD_AXI_NOC2_transactor->WSTRB(FPD_AXI_NOC2_wstrb);
  mp_FPD_AXI_NOC2_transactor->WUSER(FPD_AXI_NOC2_wuser);
  mp_FPD_AXI_NOC2_transactor->WLAST(FPD_AXI_NOC2_wlast);
  mp_FPD_AXI_NOC2_transactor->WVALID(FPD_AXI_NOC2_wvalid);
  mp_FPD_AXI_NOC2_transactor->WREADY(FPD_AXI_NOC2_wready);
  mp_FPD_AXI_NOC2_transactor->BID(FPD_AXI_NOC2_bid);
  mp_FPD_AXI_NOC2_transactor->BRESP(FPD_AXI_NOC2_bresp);
  mp_FPD_AXI_NOC2_transactor->BVALID(FPD_AXI_NOC2_bvalid);
  mp_FPD_AXI_NOC2_transactor->BREADY(FPD_AXI_NOC2_bready);
  mp_FPD_AXI_NOC2_transactor->ARID(FPD_AXI_NOC2_arid);
  mp_FPD_AXI_NOC2_transactor->ARADDR(FPD_AXI_NOC2_araddr);
  mp_FPD_AXI_NOC2_transactor->ARLEN(FPD_AXI_NOC2_arlen);
  mp_FPD_AXI_NOC2_transactor->ARSIZE(FPD_AXI_NOC2_arsize);
  mp_FPD_AXI_NOC2_transactor->ARBURST(FPD_AXI_NOC2_arburst);
  mp_FPD_AXI_NOC2_transactor->ARLOCK(FPD_AXI_NOC2_arlock);
  mp_FPD_AXI_NOC2_transactor->ARCACHE(FPD_AXI_NOC2_arcache);
  mp_FPD_AXI_NOC2_transactor->ARPROT(FPD_AXI_NOC2_arprot);
  mp_FPD_AXI_NOC2_transactor->ARVALID(FPD_AXI_NOC2_arvalid);
  mp_FPD_AXI_NOC2_transactor->ARUSER(FPD_AXI_NOC2_aruser);
  mp_FPD_AXI_NOC2_transactor->ARREADY(FPD_AXI_NOC2_arready);
  mp_FPD_AXI_NOC2_transactor->RID(FPD_AXI_NOC2_rid);
  mp_FPD_AXI_NOC2_transactor->RDATA(FPD_AXI_NOC2_rdata);
  mp_FPD_AXI_NOC2_transactor->RRESP(FPD_AXI_NOC2_rresp);
  mp_FPD_AXI_NOC2_transactor->RLAST(FPD_AXI_NOC2_rlast);
  mp_FPD_AXI_NOC2_transactor->RVALID(FPD_AXI_NOC2_rvalid);
  mp_FPD_AXI_NOC2_transactor->RREADY(FPD_AXI_NOC2_rready);
  mp_FPD_AXI_NOC2_transactor->AWQOS(FPD_AXI_NOC2_awqos);
  mp_FPD_AXI_NOC2_transactor->ARQOS(FPD_AXI_NOC2_arqos);
  mp_FPD_AXI_NOC2_transactor->CLK(fpd_axi_noc2_clk);
  mp_FPD_AXI_NOC2_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC3_transactor
    xsc::common_cpp::properties FPD_AXI_NOC3_transactor_param_props;
    FPD_AXI_NOC3_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC3_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC3_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC3_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC3_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC3_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC3_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc3_clk");
    FPD_AXI_NOC3_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC3_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC3_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC3_transactor_param_props.addString("INDEX", "3");

    mp_FPD_AXI_NOC3_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC3_transactor", FPD_AXI_NOC3_transactor_param_props);
  mp_FPD_AXI_NOC3_transactor->AWID(FPD_AXI_NOC3_awid);
  mp_FPD_AXI_NOC3_transactor->AWADDR(FPD_AXI_NOC3_awaddr);
  mp_FPD_AXI_NOC3_transactor->AWLEN(FPD_AXI_NOC3_awlen);
  mp_FPD_AXI_NOC3_transactor->AWSIZE(FPD_AXI_NOC3_awsize);
  mp_FPD_AXI_NOC3_transactor->AWBURST(FPD_AXI_NOC3_awburst);
  mp_FPD_AXI_NOC3_transactor->AWLOCK(FPD_AXI_NOC3_awlock);
  mp_FPD_AXI_NOC3_transactor->AWCACHE(FPD_AXI_NOC3_awcache);
  mp_FPD_AXI_NOC3_transactor->AWPROT(FPD_AXI_NOC3_awprot);
  mp_FPD_AXI_NOC3_transactor->AWVALID(FPD_AXI_NOC3_awvalid);
  mp_FPD_AXI_NOC3_transactor->AWUSER(FPD_AXI_NOC3_awuser);
  mp_FPD_AXI_NOC3_transactor->AWREADY(FPD_AXI_NOC3_awready);
  mp_FPD_AXI_NOC3_transactor->WDATA(FPD_AXI_NOC3_wdata);
  mp_FPD_AXI_NOC3_transactor->WSTRB(FPD_AXI_NOC3_wstrb);
  mp_FPD_AXI_NOC3_transactor->WUSER(FPD_AXI_NOC3_wuser);
  mp_FPD_AXI_NOC3_transactor->WLAST(FPD_AXI_NOC3_wlast);
  mp_FPD_AXI_NOC3_transactor->WVALID(FPD_AXI_NOC3_wvalid);
  mp_FPD_AXI_NOC3_transactor->WREADY(FPD_AXI_NOC3_wready);
  mp_FPD_AXI_NOC3_transactor->BID(FPD_AXI_NOC3_bid);
  mp_FPD_AXI_NOC3_transactor->BRESP(FPD_AXI_NOC3_bresp);
  mp_FPD_AXI_NOC3_transactor->BVALID(FPD_AXI_NOC3_bvalid);
  mp_FPD_AXI_NOC3_transactor->BREADY(FPD_AXI_NOC3_bready);
  mp_FPD_AXI_NOC3_transactor->ARID(FPD_AXI_NOC3_arid);
  mp_FPD_AXI_NOC3_transactor->ARADDR(FPD_AXI_NOC3_araddr);
  mp_FPD_AXI_NOC3_transactor->ARLEN(FPD_AXI_NOC3_arlen);
  mp_FPD_AXI_NOC3_transactor->ARSIZE(FPD_AXI_NOC3_arsize);
  mp_FPD_AXI_NOC3_transactor->ARBURST(FPD_AXI_NOC3_arburst);
  mp_FPD_AXI_NOC3_transactor->ARLOCK(FPD_AXI_NOC3_arlock);
  mp_FPD_AXI_NOC3_transactor->ARCACHE(FPD_AXI_NOC3_arcache);
  mp_FPD_AXI_NOC3_transactor->ARPROT(FPD_AXI_NOC3_arprot);
  mp_FPD_AXI_NOC3_transactor->ARVALID(FPD_AXI_NOC3_arvalid);
  mp_FPD_AXI_NOC3_transactor->ARUSER(FPD_AXI_NOC3_aruser);
  mp_FPD_AXI_NOC3_transactor->ARREADY(FPD_AXI_NOC3_arready);
  mp_FPD_AXI_NOC3_transactor->RID(FPD_AXI_NOC3_rid);
  mp_FPD_AXI_NOC3_transactor->RDATA(FPD_AXI_NOC3_rdata);
  mp_FPD_AXI_NOC3_transactor->RRESP(FPD_AXI_NOC3_rresp);
  mp_FPD_AXI_NOC3_transactor->RLAST(FPD_AXI_NOC3_rlast);
  mp_FPD_AXI_NOC3_transactor->RVALID(FPD_AXI_NOC3_rvalid);
  mp_FPD_AXI_NOC3_transactor->RREADY(FPD_AXI_NOC3_rready);
  mp_FPD_AXI_NOC3_transactor->AWQOS(FPD_AXI_NOC3_awqos);
  mp_FPD_AXI_NOC3_transactor->ARQOS(FPD_AXI_NOC3_arqos);
  mp_FPD_AXI_NOC3_transactor->CLK(fpd_axi_noc3_clk);
  mp_FPD_AXI_NOC3_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC4_transactor
    xsc::common_cpp::properties FPD_AXI_NOC4_transactor_param_props;
    FPD_AXI_NOC4_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC4_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC4_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC4_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC4_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC4_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC4_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc4_clk");
    FPD_AXI_NOC4_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC4_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC4_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC4_transactor_param_props.addString("INDEX", "4");

    mp_FPD_AXI_NOC4_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC4_transactor", FPD_AXI_NOC4_transactor_param_props);
  mp_FPD_AXI_NOC4_transactor->AWID(FPD_AXI_NOC4_awid);
  mp_FPD_AXI_NOC4_transactor->AWADDR(FPD_AXI_NOC4_awaddr);
  mp_FPD_AXI_NOC4_transactor->AWLEN(FPD_AXI_NOC4_awlen);
  mp_FPD_AXI_NOC4_transactor->AWSIZE(FPD_AXI_NOC4_awsize);
  mp_FPD_AXI_NOC4_transactor->AWBURST(FPD_AXI_NOC4_awburst);
  mp_FPD_AXI_NOC4_transactor->AWLOCK(FPD_AXI_NOC4_awlock);
  mp_FPD_AXI_NOC4_transactor->AWCACHE(FPD_AXI_NOC4_awcache);
  mp_FPD_AXI_NOC4_transactor->AWPROT(FPD_AXI_NOC4_awprot);
  mp_FPD_AXI_NOC4_transactor->AWVALID(FPD_AXI_NOC4_awvalid);
  mp_FPD_AXI_NOC4_transactor->AWUSER(FPD_AXI_NOC4_awuser);
  mp_FPD_AXI_NOC4_transactor->AWREADY(FPD_AXI_NOC4_awready);
  mp_FPD_AXI_NOC4_transactor->WDATA(FPD_AXI_NOC4_wdata);
  mp_FPD_AXI_NOC4_transactor->WSTRB(FPD_AXI_NOC4_wstrb);
  mp_FPD_AXI_NOC4_transactor->WUSER(FPD_AXI_NOC4_wuser);
  mp_FPD_AXI_NOC4_transactor->WLAST(FPD_AXI_NOC4_wlast);
  mp_FPD_AXI_NOC4_transactor->WVALID(FPD_AXI_NOC4_wvalid);
  mp_FPD_AXI_NOC4_transactor->WREADY(FPD_AXI_NOC4_wready);
  mp_FPD_AXI_NOC4_transactor->BID(FPD_AXI_NOC4_bid);
  mp_FPD_AXI_NOC4_transactor->BRESP(FPD_AXI_NOC4_bresp);
  mp_FPD_AXI_NOC4_transactor->BVALID(FPD_AXI_NOC4_bvalid);
  mp_FPD_AXI_NOC4_transactor->BREADY(FPD_AXI_NOC4_bready);
  mp_FPD_AXI_NOC4_transactor->ARID(FPD_AXI_NOC4_arid);
  mp_FPD_AXI_NOC4_transactor->ARADDR(FPD_AXI_NOC4_araddr);
  mp_FPD_AXI_NOC4_transactor->ARLEN(FPD_AXI_NOC4_arlen);
  mp_FPD_AXI_NOC4_transactor->ARSIZE(FPD_AXI_NOC4_arsize);
  mp_FPD_AXI_NOC4_transactor->ARBURST(FPD_AXI_NOC4_arburst);
  mp_FPD_AXI_NOC4_transactor->ARLOCK(FPD_AXI_NOC4_arlock);
  mp_FPD_AXI_NOC4_transactor->ARCACHE(FPD_AXI_NOC4_arcache);
  mp_FPD_AXI_NOC4_transactor->ARPROT(FPD_AXI_NOC4_arprot);
  mp_FPD_AXI_NOC4_transactor->ARVALID(FPD_AXI_NOC4_arvalid);
  mp_FPD_AXI_NOC4_transactor->ARUSER(FPD_AXI_NOC4_aruser);
  mp_FPD_AXI_NOC4_transactor->ARREADY(FPD_AXI_NOC4_arready);
  mp_FPD_AXI_NOC4_transactor->RID(FPD_AXI_NOC4_rid);
  mp_FPD_AXI_NOC4_transactor->RDATA(FPD_AXI_NOC4_rdata);
  mp_FPD_AXI_NOC4_transactor->RRESP(FPD_AXI_NOC4_rresp);
  mp_FPD_AXI_NOC4_transactor->RLAST(FPD_AXI_NOC4_rlast);
  mp_FPD_AXI_NOC4_transactor->RVALID(FPD_AXI_NOC4_rvalid);
  mp_FPD_AXI_NOC4_transactor->RREADY(FPD_AXI_NOC4_rready);
  mp_FPD_AXI_NOC4_transactor->AWQOS(FPD_AXI_NOC4_awqos);
  mp_FPD_AXI_NOC4_transactor->ARQOS(FPD_AXI_NOC4_arqos);
  mp_FPD_AXI_NOC4_transactor->CLK(fpd_axi_noc4_clk);
  mp_FPD_AXI_NOC4_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC5_transactor
    xsc::common_cpp::properties FPD_AXI_NOC5_transactor_param_props;
    FPD_AXI_NOC5_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC5_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC5_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC5_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC5_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC5_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC5_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc5_clk");
    FPD_AXI_NOC5_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC5_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC5_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC5_transactor_param_props.addString("INDEX", "5");

    mp_FPD_AXI_NOC5_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC5_transactor", FPD_AXI_NOC5_transactor_param_props);
  mp_FPD_AXI_NOC5_transactor->AWID(FPD_AXI_NOC5_awid);
  mp_FPD_AXI_NOC5_transactor->AWADDR(FPD_AXI_NOC5_awaddr);
  mp_FPD_AXI_NOC5_transactor->AWLEN(FPD_AXI_NOC5_awlen);
  mp_FPD_AXI_NOC5_transactor->AWSIZE(FPD_AXI_NOC5_awsize);
  mp_FPD_AXI_NOC5_transactor->AWBURST(FPD_AXI_NOC5_awburst);
  mp_FPD_AXI_NOC5_transactor->AWLOCK(FPD_AXI_NOC5_awlock);
  mp_FPD_AXI_NOC5_transactor->AWCACHE(FPD_AXI_NOC5_awcache);
  mp_FPD_AXI_NOC5_transactor->AWPROT(FPD_AXI_NOC5_awprot);
  mp_FPD_AXI_NOC5_transactor->AWVALID(FPD_AXI_NOC5_awvalid);
  mp_FPD_AXI_NOC5_transactor->AWUSER(FPD_AXI_NOC5_awuser);
  mp_FPD_AXI_NOC5_transactor->AWREADY(FPD_AXI_NOC5_awready);
  mp_FPD_AXI_NOC5_transactor->WDATA(FPD_AXI_NOC5_wdata);
  mp_FPD_AXI_NOC5_transactor->WSTRB(FPD_AXI_NOC5_wstrb);
  mp_FPD_AXI_NOC5_transactor->WUSER(FPD_AXI_NOC5_wuser);
  mp_FPD_AXI_NOC5_transactor->WLAST(FPD_AXI_NOC5_wlast);
  mp_FPD_AXI_NOC5_transactor->WVALID(FPD_AXI_NOC5_wvalid);
  mp_FPD_AXI_NOC5_transactor->WREADY(FPD_AXI_NOC5_wready);
  mp_FPD_AXI_NOC5_transactor->BID(FPD_AXI_NOC5_bid);
  mp_FPD_AXI_NOC5_transactor->BRESP(FPD_AXI_NOC5_bresp);
  mp_FPD_AXI_NOC5_transactor->BVALID(FPD_AXI_NOC5_bvalid);
  mp_FPD_AXI_NOC5_transactor->BREADY(FPD_AXI_NOC5_bready);
  mp_FPD_AXI_NOC5_transactor->ARID(FPD_AXI_NOC5_arid);
  mp_FPD_AXI_NOC5_transactor->ARADDR(FPD_AXI_NOC5_araddr);
  mp_FPD_AXI_NOC5_transactor->ARLEN(FPD_AXI_NOC5_arlen);
  mp_FPD_AXI_NOC5_transactor->ARSIZE(FPD_AXI_NOC5_arsize);
  mp_FPD_AXI_NOC5_transactor->ARBURST(FPD_AXI_NOC5_arburst);
  mp_FPD_AXI_NOC5_transactor->ARLOCK(FPD_AXI_NOC5_arlock);
  mp_FPD_AXI_NOC5_transactor->ARCACHE(FPD_AXI_NOC5_arcache);
  mp_FPD_AXI_NOC5_transactor->ARPROT(FPD_AXI_NOC5_arprot);
  mp_FPD_AXI_NOC5_transactor->ARVALID(FPD_AXI_NOC5_arvalid);
  mp_FPD_AXI_NOC5_transactor->ARUSER(FPD_AXI_NOC5_aruser);
  mp_FPD_AXI_NOC5_transactor->ARREADY(FPD_AXI_NOC5_arready);
  mp_FPD_AXI_NOC5_transactor->RID(FPD_AXI_NOC5_rid);
  mp_FPD_AXI_NOC5_transactor->RDATA(FPD_AXI_NOC5_rdata);
  mp_FPD_AXI_NOC5_transactor->RRESP(FPD_AXI_NOC5_rresp);
  mp_FPD_AXI_NOC5_transactor->RLAST(FPD_AXI_NOC5_rlast);
  mp_FPD_AXI_NOC5_transactor->RVALID(FPD_AXI_NOC5_rvalid);
  mp_FPD_AXI_NOC5_transactor->RREADY(FPD_AXI_NOC5_rready);
  mp_FPD_AXI_NOC5_transactor->AWQOS(FPD_AXI_NOC5_awqos);
  mp_FPD_AXI_NOC5_transactor->ARQOS(FPD_AXI_NOC5_arqos);
  mp_FPD_AXI_NOC5_transactor->CLK(fpd_axi_noc5_clk);
  mp_FPD_AXI_NOC5_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC6_transactor
    xsc::common_cpp::properties FPD_AXI_NOC6_transactor_param_props;
    FPD_AXI_NOC6_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC6_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC6_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC6_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC6_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC6_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC6_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc6_clk");
    FPD_AXI_NOC6_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC6_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC6_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC6_transactor_param_props.addString("INDEX", "6");

    mp_FPD_AXI_NOC6_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC6_transactor", FPD_AXI_NOC6_transactor_param_props);
  mp_FPD_AXI_NOC6_transactor->AWID(FPD_AXI_NOC6_awid);
  mp_FPD_AXI_NOC6_transactor->AWADDR(FPD_AXI_NOC6_awaddr);
  mp_FPD_AXI_NOC6_transactor->AWLEN(FPD_AXI_NOC6_awlen);
  mp_FPD_AXI_NOC6_transactor->AWSIZE(FPD_AXI_NOC6_awsize);
  mp_FPD_AXI_NOC6_transactor->AWBURST(FPD_AXI_NOC6_awburst);
  mp_FPD_AXI_NOC6_transactor->AWLOCK(FPD_AXI_NOC6_awlock);
  mp_FPD_AXI_NOC6_transactor->AWCACHE(FPD_AXI_NOC6_awcache);
  mp_FPD_AXI_NOC6_transactor->AWPROT(FPD_AXI_NOC6_awprot);
  mp_FPD_AXI_NOC6_transactor->AWVALID(FPD_AXI_NOC6_awvalid);
  mp_FPD_AXI_NOC6_transactor->AWUSER(FPD_AXI_NOC6_awuser);
  mp_FPD_AXI_NOC6_transactor->AWREADY(FPD_AXI_NOC6_awready);
  mp_FPD_AXI_NOC6_transactor->WDATA(FPD_AXI_NOC6_wdata);
  mp_FPD_AXI_NOC6_transactor->WSTRB(FPD_AXI_NOC6_wstrb);
  mp_FPD_AXI_NOC6_transactor->WUSER(FPD_AXI_NOC6_wuser);
  mp_FPD_AXI_NOC6_transactor->WLAST(FPD_AXI_NOC6_wlast);
  mp_FPD_AXI_NOC6_transactor->WVALID(FPD_AXI_NOC6_wvalid);
  mp_FPD_AXI_NOC6_transactor->WREADY(FPD_AXI_NOC6_wready);
  mp_FPD_AXI_NOC6_transactor->BID(FPD_AXI_NOC6_bid);
  mp_FPD_AXI_NOC6_transactor->BRESP(FPD_AXI_NOC6_bresp);
  mp_FPD_AXI_NOC6_transactor->BVALID(FPD_AXI_NOC6_bvalid);
  mp_FPD_AXI_NOC6_transactor->BREADY(FPD_AXI_NOC6_bready);
  mp_FPD_AXI_NOC6_transactor->ARID(FPD_AXI_NOC6_arid);
  mp_FPD_AXI_NOC6_transactor->ARADDR(FPD_AXI_NOC6_araddr);
  mp_FPD_AXI_NOC6_transactor->ARLEN(FPD_AXI_NOC6_arlen);
  mp_FPD_AXI_NOC6_transactor->ARSIZE(FPD_AXI_NOC6_arsize);
  mp_FPD_AXI_NOC6_transactor->ARBURST(FPD_AXI_NOC6_arburst);
  mp_FPD_AXI_NOC6_transactor->ARLOCK(FPD_AXI_NOC6_arlock);
  mp_FPD_AXI_NOC6_transactor->ARCACHE(FPD_AXI_NOC6_arcache);
  mp_FPD_AXI_NOC6_transactor->ARPROT(FPD_AXI_NOC6_arprot);
  mp_FPD_AXI_NOC6_transactor->ARVALID(FPD_AXI_NOC6_arvalid);
  mp_FPD_AXI_NOC6_transactor->ARUSER(FPD_AXI_NOC6_aruser);
  mp_FPD_AXI_NOC6_transactor->ARREADY(FPD_AXI_NOC6_arready);
  mp_FPD_AXI_NOC6_transactor->RID(FPD_AXI_NOC6_rid);
  mp_FPD_AXI_NOC6_transactor->RDATA(FPD_AXI_NOC6_rdata);
  mp_FPD_AXI_NOC6_transactor->RRESP(FPD_AXI_NOC6_rresp);
  mp_FPD_AXI_NOC6_transactor->RLAST(FPD_AXI_NOC6_rlast);
  mp_FPD_AXI_NOC6_transactor->RVALID(FPD_AXI_NOC6_rvalid);
  mp_FPD_AXI_NOC6_transactor->RREADY(FPD_AXI_NOC6_rready);
  mp_FPD_AXI_NOC6_transactor->AWQOS(FPD_AXI_NOC6_awqos);
  mp_FPD_AXI_NOC6_transactor->ARQOS(FPD_AXI_NOC6_arqos);
  mp_FPD_AXI_NOC6_transactor->CLK(fpd_axi_noc6_clk);
  mp_FPD_AXI_NOC6_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC7_transactor
    xsc::common_cpp::properties FPD_AXI_NOC7_transactor_param_props;
    FPD_AXI_NOC7_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC7_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC7_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC7_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC7_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC7_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC7_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc7_clk");
    FPD_AXI_NOC7_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC7_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC7_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC7_transactor_param_props.addString("INDEX", "7");

    mp_FPD_AXI_NOC7_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC7_transactor", FPD_AXI_NOC7_transactor_param_props);
  mp_FPD_AXI_NOC7_transactor->AWID(FPD_AXI_NOC7_awid);
  mp_FPD_AXI_NOC7_transactor->AWADDR(FPD_AXI_NOC7_awaddr);
  mp_FPD_AXI_NOC7_transactor->AWLEN(FPD_AXI_NOC7_awlen);
  mp_FPD_AXI_NOC7_transactor->AWSIZE(FPD_AXI_NOC7_awsize);
  mp_FPD_AXI_NOC7_transactor->AWBURST(FPD_AXI_NOC7_awburst);
  mp_FPD_AXI_NOC7_transactor->AWLOCK(FPD_AXI_NOC7_awlock);
  mp_FPD_AXI_NOC7_transactor->AWCACHE(FPD_AXI_NOC7_awcache);
  mp_FPD_AXI_NOC7_transactor->AWPROT(FPD_AXI_NOC7_awprot);
  mp_FPD_AXI_NOC7_transactor->AWVALID(FPD_AXI_NOC7_awvalid);
  mp_FPD_AXI_NOC7_transactor->AWUSER(FPD_AXI_NOC7_awuser);
  mp_FPD_AXI_NOC7_transactor->AWREADY(FPD_AXI_NOC7_awready);
  mp_FPD_AXI_NOC7_transactor->WDATA(FPD_AXI_NOC7_wdata);
  mp_FPD_AXI_NOC7_transactor->WSTRB(FPD_AXI_NOC7_wstrb);
  mp_FPD_AXI_NOC7_transactor->WUSER(FPD_AXI_NOC7_wuser);
  mp_FPD_AXI_NOC7_transactor->WLAST(FPD_AXI_NOC7_wlast);
  mp_FPD_AXI_NOC7_transactor->WVALID(FPD_AXI_NOC7_wvalid);
  mp_FPD_AXI_NOC7_transactor->WREADY(FPD_AXI_NOC7_wready);
  mp_FPD_AXI_NOC7_transactor->BID(FPD_AXI_NOC7_bid);
  mp_FPD_AXI_NOC7_transactor->BRESP(FPD_AXI_NOC7_bresp);
  mp_FPD_AXI_NOC7_transactor->BVALID(FPD_AXI_NOC7_bvalid);
  mp_FPD_AXI_NOC7_transactor->BREADY(FPD_AXI_NOC7_bready);
  mp_FPD_AXI_NOC7_transactor->ARID(FPD_AXI_NOC7_arid);
  mp_FPD_AXI_NOC7_transactor->ARADDR(FPD_AXI_NOC7_araddr);
  mp_FPD_AXI_NOC7_transactor->ARLEN(FPD_AXI_NOC7_arlen);
  mp_FPD_AXI_NOC7_transactor->ARSIZE(FPD_AXI_NOC7_arsize);
  mp_FPD_AXI_NOC7_transactor->ARBURST(FPD_AXI_NOC7_arburst);
  mp_FPD_AXI_NOC7_transactor->ARLOCK(FPD_AXI_NOC7_arlock);
  mp_FPD_AXI_NOC7_transactor->ARCACHE(FPD_AXI_NOC7_arcache);
  mp_FPD_AXI_NOC7_transactor->ARPROT(FPD_AXI_NOC7_arprot);
  mp_FPD_AXI_NOC7_transactor->ARVALID(FPD_AXI_NOC7_arvalid);
  mp_FPD_AXI_NOC7_transactor->ARUSER(FPD_AXI_NOC7_aruser);
  mp_FPD_AXI_NOC7_transactor->ARREADY(FPD_AXI_NOC7_arready);
  mp_FPD_AXI_NOC7_transactor->RID(FPD_AXI_NOC7_rid);
  mp_FPD_AXI_NOC7_transactor->RDATA(FPD_AXI_NOC7_rdata);
  mp_FPD_AXI_NOC7_transactor->RRESP(FPD_AXI_NOC7_rresp);
  mp_FPD_AXI_NOC7_transactor->RLAST(FPD_AXI_NOC7_rlast);
  mp_FPD_AXI_NOC7_transactor->RVALID(FPD_AXI_NOC7_rvalid);
  mp_FPD_AXI_NOC7_transactor->RREADY(FPD_AXI_NOC7_rready);
  mp_FPD_AXI_NOC7_transactor->AWQOS(FPD_AXI_NOC7_awqos);
  mp_FPD_AXI_NOC7_transactor->ARQOS(FPD_AXI_NOC7_arqos);
  mp_FPD_AXI_NOC7_transactor->CLK(fpd_axi_noc7_clk);
  mp_FPD_AXI_NOC7_transactor->RST(pl0_resetn);
  // configure LPD_AXI_NOC0_transactor
    xsc::common_cpp::properties LPD_AXI_NOC0_transactor_param_props;
    LPD_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    LPD_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "874991272");
    LPD_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    LPD_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    LPD_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    LPD_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    LPD_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_lpd_axi_noc0_clk");
    LPD_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    LPD_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_rpu");
    LPD_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_RPU_TO_NOC_NMU");
    LPD_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_LPD_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,1,1,16,1>("LPD_AXI_NOC0_transactor", LPD_AXI_NOC0_transactor_param_props);
  mp_LPD_AXI_NOC0_transactor->AWID(LPD_AXI_NOC0_awid);
  mp_LPD_AXI_NOC0_transactor->AWADDR(LPD_AXI_NOC0_awaddr);
  mp_LPD_AXI_NOC0_transactor->AWLEN(LPD_AXI_NOC0_awlen);
  mp_LPD_AXI_NOC0_transactor->AWSIZE(LPD_AXI_NOC0_awsize);
  mp_LPD_AXI_NOC0_transactor->AWBURST(LPD_AXI_NOC0_awburst);
  mp_LPD_AXI_NOC0_transactor->AWLOCK(LPD_AXI_NOC0_awlock);
  mp_LPD_AXI_NOC0_transactor->AWCACHE(LPD_AXI_NOC0_awcache);
  mp_LPD_AXI_NOC0_transactor->AWPROT(LPD_AXI_NOC0_awprot);
  mp_LPD_AXI_NOC0_transactor->AWVALID(LPD_AXI_NOC0_awvalid);
  mp_LPD_AXI_NOC0_transactor->AWUSER(LPD_AXI_NOC0_awuser);
  mp_LPD_AXI_NOC0_transactor->AWREADY(LPD_AXI_NOC0_awready);
  mp_LPD_AXI_NOC0_transactor->WDATA(LPD_AXI_NOC0_wdata);
  mp_LPD_AXI_NOC0_transactor->WSTRB(LPD_AXI_NOC0_wstrb);
  mp_LPD_AXI_NOC0_transactor->WLAST(LPD_AXI_NOC0_wlast);
  mp_LPD_AXI_NOC0_transactor->WVALID(LPD_AXI_NOC0_wvalid);
  mp_LPD_AXI_NOC0_transactor->WREADY(LPD_AXI_NOC0_wready);
  mp_LPD_AXI_NOC0_transactor->BID(LPD_AXI_NOC0_bid);
  mp_LPD_AXI_NOC0_transactor->BRESP(LPD_AXI_NOC0_bresp);
  mp_LPD_AXI_NOC0_transactor->BVALID(LPD_AXI_NOC0_bvalid);
  mp_LPD_AXI_NOC0_transactor->BREADY(LPD_AXI_NOC0_bready);
  mp_LPD_AXI_NOC0_transactor->ARID(LPD_AXI_NOC0_arid);
  mp_LPD_AXI_NOC0_transactor->ARADDR(LPD_AXI_NOC0_araddr);
  mp_LPD_AXI_NOC0_transactor->ARLEN(LPD_AXI_NOC0_arlen);
  mp_LPD_AXI_NOC0_transactor->ARSIZE(LPD_AXI_NOC0_arsize);
  mp_LPD_AXI_NOC0_transactor->ARBURST(LPD_AXI_NOC0_arburst);
  mp_LPD_AXI_NOC0_transactor->ARLOCK(LPD_AXI_NOC0_arlock);
  mp_LPD_AXI_NOC0_transactor->ARCACHE(LPD_AXI_NOC0_arcache);
  mp_LPD_AXI_NOC0_transactor->ARPROT(LPD_AXI_NOC0_arprot);
  mp_LPD_AXI_NOC0_transactor->ARVALID(LPD_AXI_NOC0_arvalid);
  mp_LPD_AXI_NOC0_transactor->ARUSER(LPD_AXI_NOC0_aruser);
  mp_LPD_AXI_NOC0_transactor->ARREADY(LPD_AXI_NOC0_arready);
  mp_LPD_AXI_NOC0_transactor->RID(LPD_AXI_NOC0_rid);
  mp_LPD_AXI_NOC0_transactor->RDATA(LPD_AXI_NOC0_rdata);
  mp_LPD_AXI_NOC0_transactor->RRESP(LPD_AXI_NOC0_rresp);
  mp_LPD_AXI_NOC0_transactor->RLAST(LPD_AXI_NOC0_rlast);
  mp_LPD_AXI_NOC0_transactor->RVALID(LPD_AXI_NOC0_rvalid);
  mp_LPD_AXI_NOC0_transactor->RREADY(LPD_AXI_NOC0_rready);
  mp_LPD_AXI_NOC0_transactor->AWQOS(LPD_AXI_NOC0_awqos);
  mp_LPD_AXI_NOC0_transactor->ARQOS(LPD_AXI_NOC0_arqos);
  mp_LPD_AXI_NOC0_transactor->CLK(lpd_axi_noc0_clk);
  mp_LPD_AXI_NOC0_transactor->RST(pl0_resetn);
  // configure PMC_AXI_NOC0_transactor
    xsc::common_cpp::properties PMC_AXI_NOC0_transactor_param_props;
    PMC_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    PMC_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "460000000");
    PMC_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    PMC_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    PMC_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    PMC_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    PMC_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    PMC_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_pmc_axi_noc0_clk");
    PMC_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    PMC_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_pmc");
    PMC_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_PMC_TO_NOC_NMU");
    PMC_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_PMC_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,16,16,16>("PMC_AXI_NOC0_transactor", PMC_AXI_NOC0_transactor_param_props);
  mp_PMC_AXI_NOC0_transactor->ARADDR(PMC_AXI_NOC0_araddr);
  mp_PMC_AXI_NOC0_transactor->ARBURST(PMC_AXI_NOC0_arburst);
  mp_PMC_AXI_NOC0_transactor->ARCACHE(PMC_AXI_NOC0_arcache);
  mp_PMC_AXI_NOC0_transactor->ARID(PMC_AXI_NOC0_arid);
  mp_PMC_AXI_NOC0_transactor->ARLEN(PMC_AXI_NOC0_arlen);
  mp_PMC_AXI_NOC0_transactor->ARLOCK(PMC_AXI_NOC0_arlock);
  mp_PMC_AXI_NOC0_transactor->ARPROT(PMC_AXI_NOC0_arprot);
  mp_PMC_AXI_NOC0_transactor->ARQOS(PMC_AXI_NOC0_arqos);
  mp_PMC_AXI_NOC0_transactor->ARREGION(PMC_AXI_NOC0_arregion);
  mp_PMC_AXI_NOC0_transactor->ARSIZE(PMC_AXI_NOC0_arsize);
  mp_PMC_AXI_NOC0_transactor->ARUSER(PMC_AXI_NOC0_aruser);
  mp_PMC_AXI_NOC0_transactor->ARVALID(PMC_AXI_NOC0_arvalid);
  mp_PMC_AXI_NOC0_transactor->AWADDR(PMC_AXI_NOC0_awaddr);
  mp_PMC_AXI_NOC0_transactor->AWBURST(PMC_AXI_NOC0_awburst);
  mp_PMC_AXI_NOC0_transactor->AWCACHE(PMC_AXI_NOC0_awcache);
  mp_PMC_AXI_NOC0_transactor->AWID(PMC_AXI_NOC0_awid);
  mp_PMC_AXI_NOC0_transactor->AWLEN(PMC_AXI_NOC0_awlen);
  mp_PMC_AXI_NOC0_transactor->AWLOCK(PMC_AXI_NOC0_awlock);
  mp_PMC_AXI_NOC0_transactor->AWPROT(PMC_AXI_NOC0_awprot);
  mp_PMC_AXI_NOC0_transactor->AWQOS(PMC_AXI_NOC0_awqos);
  mp_PMC_AXI_NOC0_transactor->AWREGION(PMC_AXI_NOC0_awregion);
  mp_PMC_AXI_NOC0_transactor->AWSIZE(PMC_AXI_NOC0_awsize);
  mp_PMC_AXI_NOC0_transactor->AWUSER(PMC_AXI_NOC0_awuser);
  mp_PMC_AXI_NOC0_transactor->AWVALID(PMC_AXI_NOC0_awvalid);
  mp_PMC_AXI_NOC0_transactor->BREADY(PMC_AXI_NOC0_bready);
  mp_PMC_AXI_NOC0_transactor->RREADY(PMC_AXI_NOC0_rready);
  mp_PMC_AXI_NOC0_transactor->WDATA(PMC_AXI_NOC0_wdata);
  mp_PMC_AXI_NOC0_transactor->WLAST(PMC_AXI_NOC0_wlast);
  mp_PMC_AXI_NOC0_transactor->WSTRB(PMC_AXI_NOC0_wstrb);
  mp_PMC_AXI_NOC0_transactor->WUSER(PMC_AXI_NOC0_wuser);
  mp_PMC_AXI_NOC0_transactor->WVALID(PMC_AXI_NOC0_wvalid);
  mp_PMC_AXI_NOC0_transactor->ARREADY(PMC_AXI_NOC0_arready);
  mp_PMC_AXI_NOC0_transactor->AWREADY(PMC_AXI_NOC0_awready);
  mp_PMC_AXI_NOC0_transactor->BID(PMC_AXI_NOC0_bid);
  mp_PMC_AXI_NOC0_transactor->BRESP(PMC_AXI_NOC0_bresp);
  mp_PMC_AXI_NOC0_transactor->BUSER(PMC_AXI_NOC0_buser);
  mp_PMC_AXI_NOC0_transactor->BVALID(PMC_AXI_NOC0_bvalid);
  mp_PMC_AXI_NOC0_transactor->RDATA(PMC_AXI_NOC0_rdata);
  mp_PMC_AXI_NOC0_transactor->RID(PMC_AXI_NOC0_rid);
  mp_PMC_AXI_NOC0_transactor->RLAST(PMC_AXI_NOC0_rlast);
  mp_PMC_AXI_NOC0_transactor->RRESP(PMC_AXI_NOC0_rresp);
  mp_PMC_AXI_NOC0_transactor->RUSER(PMC_AXI_NOC0_ruser);
  mp_PMC_AXI_NOC0_transactor->RVALID(PMC_AXI_NOC0_rvalid);
  mp_PMC_AXI_NOC0_transactor->WREADY(PMC_AXI_NOC0_wready);
  mp_PMC_AXI_NOC0_transactor->CLK(pmc_axi_noc0_clk);
  mp_PMC_AXI_NOC0_transactor->RST(pl0_resetn);

  // initialize transactors stubs
  FPD_AXI_NOC0_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC0_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC1_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC1_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC2_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC2_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC3_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC3_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC4_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC4_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC5_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC5_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC6_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC6_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC7_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC7_transactor_initiator_rd_socket_stub = nullptr;
  LPD_AXI_NOC0_transactor_initiator_wr_socket_stub = nullptr;
  LPD_AXI_NOC0_transactor_initiator_rd_socket_stub = nullptr;
  PMC_AXI_NOC0_transactor_initiator_wr_socket_stub = nullptr;
  PMC_AXI_NOC0_transactor_initiator_rd_socket_stub = nullptr;

}

void top_led_ps_wizard_0_1::before_end_of_elaboration()
{
  // configure 'FPD_AXI_NOC0' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC0_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC0_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC0_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC0_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC0_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC0_transactor->wr_socket));
    FPD_AXI_NOC0_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC0_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC0_transactor->rd_socket));
    mp_FPD_AXI_NOC0_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC1' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC1_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC1_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC1_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC1_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC1_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC1_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC1_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC1_transactor->wr_socket));
    FPD_AXI_NOC1_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC1_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC1_transactor->rd_socket));
    mp_FPD_AXI_NOC1_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC2' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC2_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC2_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC2_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC2_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC2_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC2_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC2_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC2_transactor->wr_socket));
    FPD_AXI_NOC2_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC2_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC2_transactor->rd_socket));
    mp_FPD_AXI_NOC2_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC3' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC3_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC3_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC3_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC3_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC3_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC3_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC3_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC3_transactor->wr_socket));
    FPD_AXI_NOC3_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC3_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC3_transactor->rd_socket));
    mp_FPD_AXI_NOC3_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC4' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC4_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC4_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC4_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC4_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC4_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC4_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC4_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC4_transactor->wr_socket));
    FPD_AXI_NOC4_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC4_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC4_transactor->rd_socket));
    mp_FPD_AXI_NOC4_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC5' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC5_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC5_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC5_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC5_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC5_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC5_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC5_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC5_transactor->wr_socket));
    FPD_AXI_NOC5_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC5_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC5_transactor->rd_socket));
    mp_FPD_AXI_NOC5_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC6' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC6_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC6_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC6_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC6_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC6_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC6_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC6_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC6_transactor->wr_socket));
    FPD_AXI_NOC6_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC6_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC6_transactor->rd_socket));
    mp_FPD_AXI_NOC6_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC7' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC7_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC7_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC7_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC7_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC7_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC7_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC7_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC7_transactor->wr_socket));
    FPD_AXI_NOC7_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC7_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC7_transactor->rd_socket));
    mp_FPD_AXI_NOC7_transactor->disable_transactor();
  }

  // configure 'LPD_AXI_NOC0' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "LPD_AXI_NOC0_TLM_MODE") != 1)
  {
    mp_impl->LPD_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_LPD_AXI_NOC0_transactor->rd_socket));
    mp_impl->LPD_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_LPD_AXI_NOC0_transactor->wr_socket));
  
  }
  else
  {
    LPD_AXI_NOC0_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    LPD_AXI_NOC0_transactor_initiator_wr_socket_stub->bind(*(mp_LPD_AXI_NOC0_transactor->wr_socket));
    LPD_AXI_NOC0_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    LPD_AXI_NOC0_transactor_initiator_rd_socket_stub->bind(*(mp_LPD_AXI_NOC0_transactor->rd_socket));
    mp_LPD_AXI_NOC0_transactor->disable_transactor();
  }

  // configure 'PMC_AXI_NOC0' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "PMC_AXI_NOC0_TLM_MODE") != 1)
  {
    mp_impl->PMC_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_PMC_AXI_NOC0_transactor->rd_socket));
    mp_impl->PMC_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_PMC_AXI_NOC0_transactor->wr_socket));
  
  }
  else
  {
    PMC_AXI_NOC0_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    PMC_AXI_NOC0_transactor_initiator_wr_socket_stub->bind(*(mp_PMC_AXI_NOC0_transactor->wr_socket));
    PMC_AXI_NOC0_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    PMC_AXI_NOC0_transactor_initiator_rd_socket_stub->bind(*(mp_PMC_AXI_NOC0_transactor->rd_socket));
    mp_PMC_AXI_NOC0_transactor->disable_transactor();
  }

}

#endif // VCSSYSTEMC




#ifdef MTI_SYSTEMC
top_led_ps_wizard_0_1::top_led_ps_wizard_0_1(const sc_core::sc_module_name& nm) : top_led_ps_wizard_0_1_sc(nm),  pl0_ref_clk("pl0_ref_clk"), pl0_resetn("pl0_resetn"), fpd_axi_noc0_clk("fpd_axi_noc0_clk"), fpd_axi_noc1_clk("fpd_axi_noc1_clk"), fpd_axi_noc2_clk("fpd_axi_noc2_clk"), fpd_axi_noc3_clk("fpd_axi_noc3_clk"), fpd_axi_noc4_clk("fpd_axi_noc4_clk"), fpd_axi_noc5_clk("fpd_axi_noc5_clk"), fpd_axi_noc6_clk("fpd_axi_noc6_clk"), fpd_axi_noc7_clk("fpd_axi_noc7_clk"), lpd_axi_noc0_clk("lpd_axi_noc0_clk"), pmc_axi_noc0_clk("pmc_axi_noc0_clk"), FPD_AXI_NOC0_awid("FPD_AXI_NOC0_awid"), FPD_AXI_NOC0_awaddr("FPD_AXI_NOC0_awaddr"), FPD_AXI_NOC0_awlen("FPD_AXI_NOC0_awlen"), FPD_AXI_NOC0_awsize("FPD_AXI_NOC0_awsize"), FPD_AXI_NOC0_awburst("FPD_AXI_NOC0_awburst"), FPD_AXI_NOC0_awlock("FPD_AXI_NOC0_awlock"), FPD_AXI_NOC0_awcache("FPD_AXI_NOC0_awcache"), FPD_AXI_NOC0_awprot("FPD_AXI_NOC0_awprot"), FPD_AXI_NOC0_awvalid("FPD_AXI_NOC0_awvalid"), FPD_AXI_NOC0_awuser("FPD_AXI_NOC0_awuser"), FPD_AXI_NOC0_awready("FPD_AXI_NOC0_awready"), FPD_AXI_NOC0_wdata("FPD_AXI_NOC0_wdata"), FPD_AXI_NOC0_wstrb("FPD_AXI_NOC0_wstrb"), FPD_AXI_NOC0_wuser("FPD_AXI_NOC0_wuser"), FPD_AXI_NOC0_wlast("FPD_AXI_NOC0_wlast"), FPD_AXI_NOC0_wvalid("FPD_AXI_NOC0_wvalid"), FPD_AXI_NOC0_wready("FPD_AXI_NOC0_wready"), FPD_AXI_NOC0_bid("FPD_AXI_NOC0_bid"), FPD_AXI_NOC0_bresp("FPD_AXI_NOC0_bresp"), FPD_AXI_NOC0_bvalid("FPD_AXI_NOC0_bvalid"), FPD_AXI_NOC0_bready("FPD_AXI_NOC0_bready"), FPD_AXI_NOC0_arid("FPD_AXI_NOC0_arid"), FPD_AXI_NOC0_araddr("FPD_AXI_NOC0_araddr"), FPD_AXI_NOC0_arlen("FPD_AXI_NOC0_arlen"), FPD_AXI_NOC0_arsize("FPD_AXI_NOC0_arsize"), FPD_AXI_NOC0_arburst("FPD_AXI_NOC0_arburst"), FPD_AXI_NOC0_arlock("FPD_AXI_NOC0_arlock"), FPD_AXI_NOC0_arcache("FPD_AXI_NOC0_arcache"), FPD_AXI_NOC0_arprot("FPD_AXI_NOC0_arprot"), FPD_AXI_NOC0_arvalid("FPD_AXI_NOC0_arvalid"), FPD_AXI_NOC0_aruser("FPD_AXI_NOC0_aruser"), FPD_AXI_NOC0_arready("FPD_AXI_NOC0_arready"), FPD_AXI_NOC0_rid("FPD_AXI_NOC0_rid"), FPD_AXI_NOC0_rdata("FPD_AXI_NOC0_rdata"), FPD_AXI_NOC0_rresp("FPD_AXI_NOC0_rresp"), FPD_AXI_NOC0_rlast("FPD_AXI_NOC0_rlast"), FPD_AXI_NOC0_rvalid("FPD_AXI_NOC0_rvalid"), FPD_AXI_NOC0_rready("FPD_AXI_NOC0_rready"), FPD_AXI_NOC0_awqos("FPD_AXI_NOC0_awqos"), FPD_AXI_NOC0_arqos("FPD_AXI_NOC0_arqos"), FPD_AXI_NOC1_awid("FPD_AXI_NOC1_awid"), FPD_AXI_NOC1_awaddr("FPD_AXI_NOC1_awaddr"), FPD_AXI_NOC1_awlen("FPD_AXI_NOC1_awlen"), FPD_AXI_NOC1_awsize("FPD_AXI_NOC1_awsize"), FPD_AXI_NOC1_awburst("FPD_AXI_NOC1_awburst"), FPD_AXI_NOC1_awlock("FPD_AXI_NOC1_awlock"), FPD_AXI_NOC1_awcache("FPD_AXI_NOC1_awcache"), FPD_AXI_NOC1_awprot("FPD_AXI_NOC1_awprot"), FPD_AXI_NOC1_awvalid("FPD_AXI_NOC1_awvalid"), FPD_AXI_NOC1_awuser("FPD_AXI_NOC1_awuser"), FPD_AXI_NOC1_awready("FPD_AXI_NOC1_awready"), FPD_AXI_NOC1_wdata("FPD_AXI_NOC1_wdata"), FPD_AXI_NOC1_wstrb("FPD_AXI_NOC1_wstrb"), FPD_AXI_NOC1_wuser("FPD_AXI_NOC1_wuser"), FPD_AXI_NOC1_wlast("FPD_AXI_NOC1_wlast"), FPD_AXI_NOC1_wvalid("FPD_AXI_NOC1_wvalid"), FPD_AXI_NOC1_wready("FPD_AXI_NOC1_wready"), FPD_AXI_NOC1_bid("FPD_AXI_NOC1_bid"), FPD_AXI_NOC1_bresp("FPD_AXI_NOC1_bresp"), FPD_AXI_NOC1_bvalid("FPD_AXI_NOC1_bvalid"), FPD_AXI_NOC1_bready("FPD_AXI_NOC1_bready"), FPD_AXI_NOC1_arid("FPD_AXI_NOC1_arid"), FPD_AXI_NOC1_araddr("FPD_AXI_NOC1_araddr"), FPD_AXI_NOC1_arlen("FPD_AXI_NOC1_arlen"), FPD_AXI_NOC1_arsize("FPD_AXI_NOC1_arsize"), FPD_AXI_NOC1_arburst("FPD_AXI_NOC1_arburst"), FPD_AXI_NOC1_arlock("FPD_AXI_NOC1_arlock"), FPD_AXI_NOC1_arcache("FPD_AXI_NOC1_arcache"), FPD_AXI_NOC1_arprot("FPD_AXI_NOC1_arprot"), FPD_AXI_NOC1_arvalid("FPD_AXI_NOC1_arvalid"), FPD_AXI_NOC1_aruser("FPD_AXI_NOC1_aruser"), FPD_AXI_NOC1_arready("FPD_AXI_NOC1_arready"), FPD_AXI_NOC1_rid("FPD_AXI_NOC1_rid"), FPD_AXI_NOC1_rdata("FPD_AXI_NOC1_rdata"), FPD_AXI_NOC1_rresp("FPD_AXI_NOC1_rresp"), FPD_AXI_NOC1_rlast("FPD_AXI_NOC1_rlast"), FPD_AXI_NOC1_rvalid("FPD_AXI_NOC1_rvalid"), FPD_AXI_NOC1_rready("FPD_AXI_NOC1_rready"), FPD_AXI_NOC1_awqos("FPD_AXI_NOC1_awqos"), FPD_AXI_NOC1_arqos("FPD_AXI_NOC1_arqos"), FPD_AXI_NOC2_awid("FPD_AXI_NOC2_awid"), FPD_AXI_NOC2_awaddr("FPD_AXI_NOC2_awaddr"), FPD_AXI_NOC2_awlen("FPD_AXI_NOC2_awlen"), FPD_AXI_NOC2_awsize("FPD_AXI_NOC2_awsize"), FPD_AXI_NOC2_awburst("FPD_AXI_NOC2_awburst"), FPD_AXI_NOC2_awlock("FPD_AXI_NOC2_awlock"), FPD_AXI_NOC2_awcache("FPD_AXI_NOC2_awcache"), FPD_AXI_NOC2_awprot("FPD_AXI_NOC2_awprot"), FPD_AXI_NOC2_awvalid("FPD_AXI_NOC2_awvalid"), FPD_AXI_NOC2_awuser("FPD_AXI_NOC2_awuser"), FPD_AXI_NOC2_awready("FPD_AXI_NOC2_awready"), FPD_AXI_NOC2_wdata("FPD_AXI_NOC2_wdata"), FPD_AXI_NOC2_wstrb("FPD_AXI_NOC2_wstrb"), FPD_AXI_NOC2_wuser("FPD_AXI_NOC2_wuser"), FPD_AXI_NOC2_wlast("FPD_AXI_NOC2_wlast"), FPD_AXI_NOC2_wvalid("FPD_AXI_NOC2_wvalid"), FPD_AXI_NOC2_wready("FPD_AXI_NOC2_wready"), FPD_AXI_NOC2_bid("FPD_AXI_NOC2_bid"), FPD_AXI_NOC2_bresp("FPD_AXI_NOC2_bresp"), FPD_AXI_NOC2_bvalid("FPD_AXI_NOC2_bvalid"), FPD_AXI_NOC2_bready("FPD_AXI_NOC2_bready"), FPD_AXI_NOC2_arid("FPD_AXI_NOC2_arid"), FPD_AXI_NOC2_araddr("FPD_AXI_NOC2_araddr"), FPD_AXI_NOC2_arlen("FPD_AXI_NOC2_arlen"), FPD_AXI_NOC2_arsize("FPD_AXI_NOC2_arsize"), FPD_AXI_NOC2_arburst("FPD_AXI_NOC2_arburst"), FPD_AXI_NOC2_arlock("FPD_AXI_NOC2_arlock"), FPD_AXI_NOC2_arcache("FPD_AXI_NOC2_arcache"), FPD_AXI_NOC2_arprot("FPD_AXI_NOC2_arprot"), FPD_AXI_NOC2_arvalid("FPD_AXI_NOC2_arvalid"), FPD_AXI_NOC2_aruser("FPD_AXI_NOC2_aruser"), FPD_AXI_NOC2_arready("FPD_AXI_NOC2_arready"), FPD_AXI_NOC2_rid("FPD_AXI_NOC2_rid"), FPD_AXI_NOC2_rdata("FPD_AXI_NOC2_rdata"), FPD_AXI_NOC2_rresp("FPD_AXI_NOC2_rresp"), FPD_AXI_NOC2_rlast("FPD_AXI_NOC2_rlast"), FPD_AXI_NOC2_rvalid("FPD_AXI_NOC2_rvalid"), FPD_AXI_NOC2_rready("FPD_AXI_NOC2_rready"), FPD_AXI_NOC2_awqos("FPD_AXI_NOC2_awqos"), FPD_AXI_NOC2_arqos("FPD_AXI_NOC2_arqos"), FPD_AXI_NOC3_awid("FPD_AXI_NOC3_awid"), FPD_AXI_NOC3_awaddr("FPD_AXI_NOC3_awaddr"), FPD_AXI_NOC3_awlen("FPD_AXI_NOC3_awlen"), FPD_AXI_NOC3_awsize("FPD_AXI_NOC3_awsize"), FPD_AXI_NOC3_awburst("FPD_AXI_NOC3_awburst"), FPD_AXI_NOC3_awlock("FPD_AXI_NOC3_awlock"), FPD_AXI_NOC3_awcache("FPD_AXI_NOC3_awcache"), FPD_AXI_NOC3_awprot("FPD_AXI_NOC3_awprot"), FPD_AXI_NOC3_awvalid("FPD_AXI_NOC3_awvalid"), FPD_AXI_NOC3_awuser("FPD_AXI_NOC3_awuser"), FPD_AXI_NOC3_awready("FPD_AXI_NOC3_awready"), FPD_AXI_NOC3_wdata("FPD_AXI_NOC3_wdata"), FPD_AXI_NOC3_wstrb("FPD_AXI_NOC3_wstrb"), FPD_AXI_NOC3_wuser("FPD_AXI_NOC3_wuser"), FPD_AXI_NOC3_wlast("FPD_AXI_NOC3_wlast"), FPD_AXI_NOC3_wvalid("FPD_AXI_NOC3_wvalid"), FPD_AXI_NOC3_wready("FPD_AXI_NOC3_wready"), FPD_AXI_NOC3_bid("FPD_AXI_NOC3_bid"), FPD_AXI_NOC3_bresp("FPD_AXI_NOC3_bresp"), FPD_AXI_NOC3_bvalid("FPD_AXI_NOC3_bvalid"), FPD_AXI_NOC3_bready("FPD_AXI_NOC3_bready"), FPD_AXI_NOC3_arid("FPD_AXI_NOC3_arid"), FPD_AXI_NOC3_araddr("FPD_AXI_NOC3_araddr"), FPD_AXI_NOC3_arlen("FPD_AXI_NOC3_arlen"), FPD_AXI_NOC3_arsize("FPD_AXI_NOC3_arsize"), FPD_AXI_NOC3_arburst("FPD_AXI_NOC3_arburst"), FPD_AXI_NOC3_arlock("FPD_AXI_NOC3_arlock"), FPD_AXI_NOC3_arcache("FPD_AXI_NOC3_arcache"), FPD_AXI_NOC3_arprot("FPD_AXI_NOC3_arprot"), FPD_AXI_NOC3_arvalid("FPD_AXI_NOC3_arvalid"), FPD_AXI_NOC3_aruser("FPD_AXI_NOC3_aruser"), FPD_AXI_NOC3_arready("FPD_AXI_NOC3_arready"), FPD_AXI_NOC3_rid("FPD_AXI_NOC3_rid"), FPD_AXI_NOC3_rdata("FPD_AXI_NOC3_rdata"), FPD_AXI_NOC3_rresp("FPD_AXI_NOC3_rresp"), FPD_AXI_NOC3_rlast("FPD_AXI_NOC3_rlast"), FPD_AXI_NOC3_rvalid("FPD_AXI_NOC3_rvalid"), FPD_AXI_NOC3_rready("FPD_AXI_NOC3_rready"), FPD_AXI_NOC3_awqos("FPD_AXI_NOC3_awqos"), FPD_AXI_NOC3_arqos("FPD_AXI_NOC3_arqos"), FPD_AXI_NOC4_awid("FPD_AXI_NOC4_awid"), FPD_AXI_NOC4_awaddr("FPD_AXI_NOC4_awaddr"), FPD_AXI_NOC4_awlen("FPD_AXI_NOC4_awlen"), FPD_AXI_NOC4_awsize("FPD_AXI_NOC4_awsize"), FPD_AXI_NOC4_awburst("FPD_AXI_NOC4_awburst"), FPD_AXI_NOC4_awlock("FPD_AXI_NOC4_awlock"), FPD_AXI_NOC4_awcache("FPD_AXI_NOC4_awcache"), FPD_AXI_NOC4_awprot("FPD_AXI_NOC4_awprot"), FPD_AXI_NOC4_awvalid("FPD_AXI_NOC4_awvalid"), FPD_AXI_NOC4_awuser("FPD_AXI_NOC4_awuser"), FPD_AXI_NOC4_awready("FPD_AXI_NOC4_awready"), FPD_AXI_NOC4_wdata("FPD_AXI_NOC4_wdata"), FPD_AXI_NOC4_wstrb("FPD_AXI_NOC4_wstrb"), FPD_AXI_NOC4_wuser("FPD_AXI_NOC4_wuser"), FPD_AXI_NOC4_wlast("FPD_AXI_NOC4_wlast"), FPD_AXI_NOC4_wvalid("FPD_AXI_NOC4_wvalid"), FPD_AXI_NOC4_wready("FPD_AXI_NOC4_wready"), FPD_AXI_NOC4_bid("FPD_AXI_NOC4_bid"), FPD_AXI_NOC4_bresp("FPD_AXI_NOC4_bresp"), FPD_AXI_NOC4_bvalid("FPD_AXI_NOC4_bvalid"), FPD_AXI_NOC4_bready("FPD_AXI_NOC4_bready"), FPD_AXI_NOC4_arid("FPD_AXI_NOC4_arid"), FPD_AXI_NOC4_araddr("FPD_AXI_NOC4_araddr"), FPD_AXI_NOC4_arlen("FPD_AXI_NOC4_arlen"), FPD_AXI_NOC4_arsize("FPD_AXI_NOC4_arsize"), FPD_AXI_NOC4_arburst("FPD_AXI_NOC4_arburst"), FPD_AXI_NOC4_arlock("FPD_AXI_NOC4_arlock"), FPD_AXI_NOC4_arcache("FPD_AXI_NOC4_arcache"), FPD_AXI_NOC4_arprot("FPD_AXI_NOC4_arprot"), FPD_AXI_NOC4_arvalid("FPD_AXI_NOC4_arvalid"), FPD_AXI_NOC4_aruser("FPD_AXI_NOC4_aruser"), FPD_AXI_NOC4_arready("FPD_AXI_NOC4_arready"), FPD_AXI_NOC4_rid("FPD_AXI_NOC4_rid"), FPD_AXI_NOC4_rdata("FPD_AXI_NOC4_rdata"), FPD_AXI_NOC4_rresp("FPD_AXI_NOC4_rresp"), FPD_AXI_NOC4_rlast("FPD_AXI_NOC4_rlast"), FPD_AXI_NOC4_rvalid("FPD_AXI_NOC4_rvalid"), FPD_AXI_NOC4_rready("FPD_AXI_NOC4_rready"), FPD_AXI_NOC4_awqos("FPD_AXI_NOC4_awqos"), FPD_AXI_NOC4_arqos("FPD_AXI_NOC4_arqos"), FPD_AXI_NOC5_awid("FPD_AXI_NOC5_awid"), FPD_AXI_NOC5_awaddr("FPD_AXI_NOC5_awaddr"), FPD_AXI_NOC5_awlen("FPD_AXI_NOC5_awlen"), FPD_AXI_NOC5_awsize("FPD_AXI_NOC5_awsize"), FPD_AXI_NOC5_awburst("FPD_AXI_NOC5_awburst"), FPD_AXI_NOC5_awlock("FPD_AXI_NOC5_awlock"), FPD_AXI_NOC5_awcache("FPD_AXI_NOC5_awcache"), FPD_AXI_NOC5_awprot("FPD_AXI_NOC5_awprot"), FPD_AXI_NOC5_awvalid("FPD_AXI_NOC5_awvalid"), FPD_AXI_NOC5_awuser("FPD_AXI_NOC5_awuser"), FPD_AXI_NOC5_awready("FPD_AXI_NOC5_awready"), FPD_AXI_NOC5_wdata("FPD_AXI_NOC5_wdata"), FPD_AXI_NOC5_wstrb("FPD_AXI_NOC5_wstrb"), FPD_AXI_NOC5_wuser("FPD_AXI_NOC5_wuser"), FPD_AXI_NOC5_wlast("FPD_AXI_NOC5_wlast"), FPD_AXI_NOC5_wvalid("FPD_AXI_NOC5_wvalid"), FPD_AXI_NOC5_wready("FPD_AXI_NOC5_wready"), FPD_AXI_NOC5_bid("FPD_AXI_NOC5_bid"), FPD_AXI_NOC5_bresp("FPD_AXI_NOC5_bresp"), FPD_AXI_NOC5_bvalid("FPD_AXI_NOC5_bvalid"), FPD_AXI_NOC5_bready("FPD_AXI_NOC5_bready"), FPD_AXI_NOC5_arid("FPD_AXI_NOC5_arid"), FPD_AXI_NOC5_araddr("FPD_AXI_NOC5_araddr"), FPD_AXI_NOC5_arlen("FPD_AXI_NOC5_arlen"), FPD_AXI_NOC5_arsize("FPD_AXI_NOC5_arsize"), FPD_AXI_NOC5_arburst("FPD_AXI_NOC5_arburst"), FPD_AXI_NOC5_arlock("FPD_AXI_NOC5_arlock"), FPD_AXI_NOC5_arcache("FPD_AXI_NOC5_arcache"), FPD_AXI_NOC5_arprot("FPD_AXI_NOC5_arprot"), FPD_AXI_NOC5_arvalid("FPD_AXI_NOC5_arvalid"), FPD_AXI_NOC5_aruser("FPD_AXI_NOC5_aruser"), FPD_AXI_NOC5_arready("FPD_AXI_NOC5_arready"), FPD_AXI_NOC5_rid("FPD_AXI_NOC5_rid"), FPD_AXI_NOC5_rdata("FPD_AXI_NOC5_rdata"), FPD_AXI_NOC5_rresp("FPD_AXI_NOC5_rresp"), FPD_AXI_NOC5_rlast("FPD_AXI_NOC5_rlast"), FPD_AXI_NOC5_rvalid("FPD_AXI_NOC5_rvalid"), FPD_AXI_NOC5_rready("FPD_AXI_NOC5_rready"), FPD_AXI_NOC5_awqos("FPD_AXI_NOC5_awqos"), FPD_AXI_NOC5_arqos("FPD_AXI_NOC5_arqos"), FPD_AXI_NOC6_awid("FPD_AXI_NOC6_awid"), FPD_AXI_NOC6_awaddr("FPD_AXI_NOC6_awaddr"), FPD_AXI_NOC6_awlen("FPD_AXI_NOC6_awlen"), FPD_AXI_NOC6_awsize("FPD_AXI_NOC6_awsize"), FPD_AXI_NOC6_awburst("FPD_AXI_NOC6_awburst"), FPD_AXI_NOC6_awlock("FPD_AXI_NOC6_awlock"), FPD_AXI_NOC6_awcache("FPD_AXI_NOC6_awcache"), FPD_AXI_NOC6_awprot("FPD_AXI_NOC6_awprot"), FPD_AXI_NOC6_awvalid("FPD_AXI_NOC6_awvalid"), FPD_AXI_NOC6_awuser("FPD_AXI_NOC6_awuser"), FPD_AXI_NOC6_awready("FPD_AXI_NOC6_awready"), FPD_AXI_NOC6_wdata("FPD_AXI_NOC6_wdata"), FPD_AXI_NOC6_wstrb("FPD_AXI_NOC6_wstrb"), FPD_AXI_NOC6_wuser("FPD_AXI_NOC6_wuser"), FPD_AXI_NOC6_wlast("FPD_AXI_NOC6_wlast"), FPD_AXI_NOC6_wvalid("FPD_AXI_NOC6_wvalid"), FPD_AXI_NOC6_wready("FPD_AXI_NOC6_wready"), FPD_AXI_NOC6_bid("FPD_AXI_NOC6_bid"), FPD_AXI_NOC6_bresp("FPD_AXI_NOC6_bresp"), FPD_AXI_NOC6_bvalid("FPD_AXI_NOC6_bvalid"), FPD_AXI_NOC6_bready("FPD_AXI_NOC6_bready"), FPD_AXI_NOC6_arid("FPD_AXI_NOC6_arid"), FPD_AXI_NOC6_araddr("FPD_AXI_NOC6_araddr"), FPD_AXI_NOC6_arlen("FPD_AXI_NOC6_arlen"), FPD_AXI_NOC6_arsize("FPD_AXI_NOC6_arsize"), FPD_AXI_NOC6_arburst("FPD_AXI_NOC6_arburst"), FPD_AXI_NOC6_arlock("FPD_AXI_NOC6_arlock"), FPD_AXI_NOC6_arcache("FPD_AXI_NOC6_arcache"), FPD_AXI_NOC6_arprot("FPD_AXI_NOC6_arprot"), FPD_AXI_NOC6_arvalid("FPD_AXI_NOC6_arvalid"), FPD_AXI_NOC6_aruser("FPD_AXI_NOC6_aruser"), FPD_AXI_NOC6_arready("FPD_AXI_NOC6_arready"), FPD_AXI_NOC6_rid("FPD_AXI_NOC6_rid"), FPD_AXI_NOC6_rdata("FPD_AXI_NOC6_rdata"), FPD_AXI_NOC6_rresp("FPD_AXI_NOC6_rresp"), FPD_AXI_NOC6_rlast("FPD_AXI_NOC6_rlast"), FPD_AXI_NOC6_rvalid("FPD_AXI_NOC6_rvalid"), FPD_AXI_NOC6_rready("FPD_AXI_NOC6_rready"), FPD_AXI_NOC6_awqos("FPD_AXI_NOC6_awqos"), FPD_AXI_NOC6_arqos("FPD_AXI_NOC6_arqos"), FPD_AXI_NOC7_awid("FPD_AXI_NOC7_awid"), FPD_AXI_NOC7_awaddr("FPD_AXI_NOC7_awaddr"), FPD_AXI_NOC7_awlen("FPD_AXI_NOC7_awlen"), FPD_AXI_NOC7_awsize("FPD_AXI_NOC7_awsize"), FPD_AXI_NOC7_awburst("FPD_AXI_NOC7_awburst"), FPD_AXI_NOC7_awlock("FPD_AXI_NOC7_awlock"), FPD_AXI_NOC7_awcache("FPD_AXI_NOC7_awcache"), FPD_AXI_NOC7_awprot("FPD_AXI_NOC7_awprot"), FPD_AXI_NOC7_awvalid("FPD_AXI_NOC7_awvalid"), FPD_AXI_NOC7_awuser("FPD_AXI_NOC7_awuser"), FPD_AXI_NOC7_awready("FPD_AXI_NOC7_awready"), FPD_AXI_NOC7_wdata("FPD_AXI_NOC7_wdata"), FPD_AXI_NOC7_wstrb("FPD_AXI_NOC7_wstrb"), FPD_AXI_NOC7_wuser("FPD_AXI_NOC7_wuser"), FPD_AXI_NOC7_wlast("FPD_AXI_NOC7_wlast"), FPD_AXI_NOC7_wvalid("FPD_AXI_NOC7_wvalid"), FPD_AXI_NOC7_wready("FPD_AXI_NOC7_wready"), FPD_AXI_NOC7_bid("FPD_AXI_NOC7_bid"), FPD_AXI_NOC7_bresp("FPD_AXI_NOC7_bresp"), FPD_AXI_NOC7_bvalid("FPD_AXI_NOC7_bvalid"), FPD_AXI_NOC7_bready("FPD_AXI_NOC7_bready"), FPD_AXI_NOC7_arid("FPD_AXI_NOC7_arid"), FPD_AXI_NOC7_araddr("FPD_AXI_NOC7_araddr"), FPD_AXI_NOC7_arlen("FPD_AXI_NOC7_arlen"), FPD_AXI_NOC7_arsize("FPD_AXI_NOC7_arsize"), FPD_AXI_NOC7_arburst("FPD_AXI_NOC7_arburst"), FPD_AXI_NOC7_arlock("FPD_AXI_NOC7_arlock"), FPD_AXI_NOC7_arcache("FPD_AXI_NOC7_arcache"), FPD_AXI_NOC7_arprot("FPD_AXI_NOC7_arprot"), FPD_AXI_NOC7_arvalid("FPD_AXI_NOC7_arvalid"), FPD_AXI_NOC7_aruser("FPD_AXI_NOC7_aruser"), FPD_AXI_NOC7_arready("FPD_AXI_NOC7_arready"), FPD_AXI_NOC7_rid("FPD_AXI_NOC7_rid"), FPD_AXI_NOC7_rdata("FPD_AXI_NOC7_rdata"), FPD_AXI_NOC7_rresp("FPD_AXI_NOC7_rresp"), FPD_AXI_NOC7_rlast("FPD_AXI_NOC7_rlast"), FPD_AXI_NOC7_rvalid("FPD_AXI_NOC7_rvalid"), FPD_AXI_NOC7_rready("FPD_AXI_NOC7_rready"), FPD_AXI_NOC7_awqos("FPD_AXI_NOC7_awqos"), FPD_AXI_NOC7_arqos("FPD_AXI_NOC7_arqos"), LPD_AXI_NOC0_awid("LPD_AXI_NOC0_awid"), LPD_AXI_NOC0_awaddr("LPD_AXI_NOC0_awaddr"), LPD_AXI_NOC0_awlen("LPD_AXI_NOC0_awlen"), LPD_AXI_NOC0_awsize("LPD_AXI_NOC0_awsize"), LPD_AXI_NOC0_awburst("LPD_AXI_NOC0_awburst"), LPD_AXI_NOC0_awlock("LPD_AXI_NOC0_awlock"), LPD_AXI_NOC0_awcache("LPD_AXI_NOC0_awcache"), LPD_AXI_NOC0_awprot("LPD_AXI_NOC0_awprot"), LPD_AXI_NOC0_awvalid("LPD_AXI_NOC0_awvalid"), LPD_AXI_NOC0_awuser("LPD_AXI_NOC0_awuser"), LPD_AXI_NOC0_awready("LPD_AXI_NOC0_awready"), LPD_AXI_NOC0_wdata("LPD_AXI_NOC0_wdata"), LPD_AXI_NOC0_wstrb("LPD_AXI_NOC0_wstrb"), LPD_AXI_NOC0_wlast("LPD_AXI_NOC0_wlast"), LPD_AXI_NOC0_wvalid("LPD_AXI_NOC0_wvalid"), LPD_AXI_NOC0_wready("LPD_AXI_NOC0_wready"), LPD_AXI_NOC0_bid("LPD_AXI_NOC0_bid"), LPD_AXI_NOC0_bresp("LPD_AXI_NOC0_bresp"), LPD_AXI_NOC0_bvalid("LPD_AXI_NOC0_bvalid"), LPD_AXI_NOC0_bready("LPD_AXI_NOC0_bready"), LPD_AXI_NOC0_arid("LPD_AXI_NOC0_arid"), LPD_AXI_NOC0_araddr("LPD_AXI_NOC0_araddr"), LPD_AXI_NOC0_arlen("LPD_AXI_NOC0_arlen"), LPD_AXI_NOC0_arsize("LPD_AXI_NOC0_arsize"), LPD_AXI_NOC0_arburst("LPD_AXI_NOC0_arburst"), LPD_AXI_NOC0_arlock("LPD_AXI_NOC0_arlock"), LPD_AXI_NOC0_arcache("LPD_AXI_NOC0_arcache"), LPD_AXI_NOC0_arprot("LPD_AXI_NOC0_arprot"), LPD_AXI_NOC0_arvalid("LPD_AXI_NOC0_arvalid"), LPD_AXI_NOC0_aruser("LPD_AXI_NOC0_aruser"), LPD_AXI_NOC0_arready("LPD_AXI_NOC0_arready"), LPD_AXI_NOC0_rid("LPD_AXI_NOC0_rid"), LPD_AXI_NOC0_rdata("LPD_AXI_NOC0_rdata"), LPD_AXI_NOC0_rresp("LPD_AXI_NOC0_rresp"), LPD_AXI_NOC0_rlast("LPD_AXI_NOC0_rlast"), LPD_AXI_NOC0_rvalid("LPD_AXI_NOC0_rvalid"), LPD_AXI_NOC0_rready("LPD_AXI_NOC0_rready"), LPD_AXI_NOC0_awqos("LPD_AXI_NOC0_awqos"), LPD_AXI_NOC0_arqos("LPD_AXI_NOC0_arqos"), PMC_AXI_NOC0_araddr("PMC_AXI_NOC0_araddr"), PMC_AXI_NOC0_arburst("PMC_AXI_NOC0_arburst"), PMC_AXI_NOC0_arcache("PMC_AXI_NOC0_arcache"), PMC_AXI_NOC0_arid("PMC_AXI_NOC0_arid"), PMC_AXI_NOC0_arlen("PMC_AXI_NOC0_arlen"), PMC_AXI_NOC0_arlock("PMC_AXI_NOC0_arlock"), PMC_AXI_NOC0_arprot("PMC_AXI_NOC0_arprot"), PMC_AXI_NOC0_arqos("PMC_AXI_NOC0_arqos"), PMC_AXI_NOC0_arregion("PMC_AXI_NOC0_arregion"), PMC_AXI_NOC0_arsize("PMC_AXI_NOC0_arsize"), PMC_AXI_NOC0_aruser("PMC_AXI_NOC0_aruser"), PMC_AXI_NOC0_arvalid("PMC_AXI_NOC0_arvalid"), PMC_AXI_NOC0_awaddr("PMC_AXI_NOC0_awaddr"), PMC_AXI_NOC0_awburst("PMC_AXI_NOC0_awburst"), PMC_AXI_NOC0_awcache("PMC_AXI_NOC0_awcache"), PMC_AXI_NOC0_awid("PMC_AXI_NOC0_awid"), PMC_AXI_NOC0_awlen("PMC_AXI_NOC0_awlen"), PMC_AXI_NOC0_awlock("PMC_AXI_NOC0_awlock"), PMC_AXI_NOC0_awprot("PMC_AXI_NOC0_awprot"), PMC_AXI_NOC0_awqos("PMC_AXI_NOC0_awqos"), PMC_AXI_NOC0_awregion("PMC_AXI_NOC0_awregion"), PMC_AXI_NOC0_awsize("PMC_AXI_NOC0_awsize"), PMC_AXI_NOC0_awuser("PMC_AXI_NOC0_awuser"), PMC_AXI_NOC0_awvalid("PMC_AXI_NOC0_awvalid"), PMC_AXI_NOC0_bready("PMC_AXI_NOC0_bready"), PMC_AXI_NOC0_rready("PMC_AXI_NOC0_rready"), PMC_AXI_NOC0_wdata("PMC_AXI_NOC0_wdata"), PMC_AXI_NOC0_wid("PMC_AXI_NOC0_wid"), PMC_AXI_NOC0_wlast("PMC_AXI_NOC0_wlast"), PMC_AXI_NOC0_wstrb("PMC_AXI_NOC0_wstrb"), PMC_AXI_NOC0_wuser("PMC_AXI_NOC0_wuser"), PMC_AXI_NOC0_wvalid("PMC_AXI_NOC0_wvalid"), PMC_AXI_NOC0_arready("PMC_AXI_NOC0_arready"), PMC_AXI_NOC0_awready("PMC_AXI_NOC0_awready"), PMC_AXI_NOC0_bid("PMC_AXI_NOC0_bid"), PMC_AXI_NOC0_bresp("PMC_AXI_NOC0_bresp"), PMC_AXI_NOC0_buser("PMC_AXI_NOC0_buser"), PMC_AXI_NOC0_bvalid("PMC_AXI_NOC0_bvalid"), PMC_AXI_NOC0_rdata("PMC_AXI_NOC0_rdata"), PMC_AXI_NOC0_rid("PMC_AXI_NOC0_rid"), PMC_AXI_NOC0_rlast("PMC_AXI_NOC0_rlast"), PMC_AXI_NOC0_rresp("PMC_AXI_NOC0_rresp"), PMC_AXI_NOC0_ruser("PMC_AXI_NOC0_ruser"), PMC_AXI_NOC0_rvalid("PMC_AXI_NOC0_rvalid"), PMC_AXI_NOC0_wready("PMC_AXI_NOC0_wready")
{
  // initialize pins
  mp_impl->pl0_ref_clk(pl0_ref_clk);
  mp_impl->pl0_resetn(pl0_resetn);
  mp_impl->fpd_axi_noc0_clk(fpd_axi_noc0_clk);
  mp_impl->fpd_axi_noc1_clk(fpd_axi_noc1_clk);
  mp_impl->fpd_axi_noc2_clk(fpd_axi_noc2_clk);
  mp_impl->fpd_axi_noc3_clk(fpd_axi_noc3_clk);
  mp_impl->fpd_axi_noc4_clk(fpd_axi_noc4_clk);
  mp_impl->fpd_axi_noc5_clk(fpd_axi_noc5_clk);
  mp_impl->fpd_axi_noc6_clk(fpd_axi_noc6_clk);
  mp_impl->fpd_axi_noc7_clk(fpd_axi_noc7_clk);
  mp_impl->lpd_axi_noc0_clk(lpd_axi_noc0_clk);
  mp_impl->pmc_axi_noc0_clk(pmc_axi_noc0_clk);

  // initialize transactors
  mp_FPD_AXI_NOC0_transactor = NULL;
  mp_FPD_AXI_NOC1_transactor = NULL;
  mp_FPD_AXI_NOC2_transactor = NULL;
  mp_FPD_AXI_NOC3_transactor = NULL;
  mp_FPD_AXI_NOC4_transactor = NULL;
  mp_FPD_AXI_NOC5_transactor = NULL;
  mp_FPD_AXI_NOC6_transactor = NULL;
  mp_FPD_AXI_NOC7_transactor = NULL;
  mp_LPD_AXI_NOC0_transactor = NULL;
  mp_PMC_AXI_NOC0_transactor = NULL;

  // Instantiate Socket Stubs

  // configure FPD_AXI_NOC0_transactor
    xsc::common_cpp::properties FPD_AXI_NOC0_transactor_param_props;
    FPD_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc0_clk");
    FPD_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_FPD_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC0_transactor", FPD_AXI_NOC0_transactor_param_props);
  mp_FPD_AXI_NOC0_transactor->AWID(FPD_AXI_NOC0_awid);
  mp_FPD_AXI_NOC0_transactor->AWADDR(FPD_AXI_NOC0_awaddr);
  mp_FPD_AXI_NOC0_transactor->AWLEN(FPD_AXI_NOC0_awlen);
  mp_FPD_AXI_NOC0_transactor->AWSIZE(FPD_AXI_NOC0_awsize);
  mp_FPD_AXI_NOC0_transactor->AWBURST(FPD_AXI_NOC0_awburst);
  mp_FPD_AXI_NOC0_transactor->AWLOCK(FPD_AXI_NOC0_awlock);
  mp_FPD_AXI_NOC0_transactor->AWCACHE(FPD_AXI_NOC0_awcache);
  mp_FPD_AXI_NOC0_transactor->AWPROT(FPD_AXI_NOC0_awprot);
  mp_FPD_AXI_NOC0_transactor->AWVALID(FPD_AXI_NOC0_awvalid);
  mp_FPD_AXI_NOC0_transactor->AWUSER(FPD_AXI_NOC0_awuser);
  mp_FPD_AXI_NOC0_transactor->AWREADY(FPD_AXI_NOC0_awready);
  mp_FPD_AXI_NOC0_transactor->WDATA(FPD_AXI_NOC0_wdata);
  mp_FPD_AXI_NOC0_transactor->WSTRB(FPD_AXI_NOC0_wstrb);
  mp_FPD_AXI_NOC0_transactor->WUSER(FPD_AXI_NOC0_wuser);
  mp_FPD_AXI_NOC0_transactor->WLAST(FPD_AXI_NOC0_wlast);
  mp_FPD_AXI_NOC0_transactor->WVALID(FPD_AXI_NOC0_wvalid);
  mp_FPD_AXI_NOC0_transactor->WREADY(FPD_AXI_NOC0_wready);
  mp_FPD_AXI_NOC0_transactor->BID(FPD_AXI_NOC0_bid);
  mp_FPD_AXI_NOC0_transactor->BRESP(FPD_AXI_NOC0_bresp);
  mp_FPD_AXI_NOC0_transactor->BVALID(FPD_AXI_NOC0_bvalid);
  mp_FPD_AXI_NOC0_transactor->BREADY(FPD_AXI_NOC0_bready);
  mp_FPD_AXI_NOC0_transactor->ARID(FPD_AXI_NOC0_arid);
  mp_FPD_AXI_NOC0_transactor->ARADDR(FPD_AXI_NOC0_araddr);
  mp_FPD_AXI_NOC0_transactor->ARLEN(FPD_AXI_NOC0_arlen);
  mp_FPD_AXI_NOC0_transactor->ARSIZE(FPD_AXI_NOC0_arsize);
  mp_FPD_AXI_NOC0_transactor->ARBURST(FPD_AXI_NOC0_arburst);
  mp_FPD_AXI_NOC0_transactor->ARLOCK(FPD_AXI_NOC0_arlock);
  mp_FPD_AXI_NOC0_transactor->ARCACHE(FPD_AXI_NOC0_arcache);
  mp_FPD_AXI_NOC0_transactor->ARPROT(FPD_AXI_NOC0_arprot);
  mp_FPD_AXI_NOC0_transactor->ARVALID(FPD_AXI_NOC0_arvalid);
  mp_FPD_AXI_NOC0_transactor->ARUSER(FPD_AXI_NOC0_aruser);
  mp_FPD_AXI_NOC0_transactor->ARREADY(FPD_AXI_NOC0_arready);
  mp_FPD_AXI_NOC0_transactor->RID(FPD_AXI_NOC0_rid);
  mp_FPD_AXI_NOC0_transactor->RDATA(FPD_AXI_NOC0_rdata);
  mp_FPD_AXI_NOC0_transactor->RRESP(FPD_AXI_NOC0_rresp);
  mp_FPD_AXI_NOC0_transactor->RLAST(FPD_AXI_NOC0_rlast);
  mp_FPD_AXI_NOC0_transactor->RVALID(FPD_AXI_NOC0_rvalid);
  mp_FPD_AXI_NOC0_transactor->RREADY(FPD_AXI_NOC0_rready);
  mp_FPD_AXI_NOC0_transactor->AWQOS(FPD_AXI_NOC0_awqos);
  mp_FPD_AXI_NOC0_transactor->ARQOS(FPD_AXI_NOC0_arqos);
  mp_FPD_AXI_NOC0_transactor->CLK(fpd_axi_noc0_clk);
  mp_FPD_AXI_NOC0_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC1_transactor
    xsc::common_cpp::properties FPD_AXI_NOC1_transactor_param_props;
    FPD_AXI_NOC1_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC1_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC1_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC1_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC1_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC1_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC1_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC1_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC1_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC1_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc1_clk");
    FPD_AXI_NOC1_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC1_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC1_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC1_transactor_param_props.addString("INDEX", "1");

    mp_FPD_AXI_NOC1_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC1_transactor", FPD_AXI_NOC1_transactor_param_props);
  mp_FPD_AXI_NOC1_transactor->AWID(FPD_AXI_NOC1_awid);
  mp_FPD_AXI_NOC1_transactor->AWADDR(FPD_AXI_NOC1_awaddr);
  mp_FPD_AXI_NOC1_transactor->AWLEN(FPD_AXI_NOC1_awlen);
  mp_FPD_AXI_NOC1_transactor->AWSIZE(FPD_AXI_NOC1_awsize);
  mp_FPD_AXI_NOC1_transactor->AWBURST(FPD_AXI_NOC1_awburst);
  mp_FPD_AXI_NOC1_transactor->AWLOCK(FPD_AXI_NOC1_awlock);
  mp_FPD_AXI_NOC1_transactor->AWCACHE(FPD_AXI_NOC1_awcache);
  mp_FPD_AXI_NOC1_transactor->AWPROT(FPD_AXI_NOC1_awprot);
  mp_FPD_AXI_NOC1_transactor->AWVALID(FPD_AXI_NOC1_awvalid);
  mp_FPD_AXI_NOC1_transactor->AWUSER(FPD_AXI_NOC1_awuser);
  mp_FPD_AXI_NOC1_transactor->AWREADY(FPD_AXI_NOC1_awready);
  mp_FPD_AXI_NOC1_transactor->WDATA(FPD_AXI_NOC1_wdata);
  mp_FPD_AXI_NOC1_transactor->WSTRB(FPD_AXI_NOC1_wstrb);
  mp_FPD_AXI_NOC1_transactor->WUSER(FPD_AXI_NOC1_wuser);
  mp_FPD_AXI_NOC1_transactor->WLAST(FPD_AXI_NOC1_wlast);
  mp_FPD_AXI_NOC1_transactor->WVALID(FPD_AXI_NOC1_wvalid);
  mp_FPD_AXI_NOC1_transactor->WREADY(FPD_AXI_NOC1_wready);
  mp_FPD_AXI_NOC1_transactor->BID(FPD_AXI_NOC1_bid);
  mp_FPD_AXI_NOC1_transactor->BRESP(FPD_AXI_NOC1_bresp);
  mp_FPD_AXI_NOC1_transactor->BVALID(FPD_AXI_NOC1_bvalid);
  mp_FPD_AXI_NOC1_transactor->BREADY(FPD_AXI_NOC1_bready);
  mp_FPD_AXI_NOC1_transactor->ARID(FPD_AXI_NOC1_arid);
  mp_FPD_AXI_NOC1_transactor->ARADDR(FPD_AXI_NOC1_araddr);
  mp_FPD_AXI_NOC1_transactor->ARLEN(FPD_AXI_NOC1_arlen);
  mp_FPD_AXI_NOC1_transactor->ARSIZE(FPD_AXI_NOC1_arsize);
  mp_FPD_AXI_NOC1_transactor->ARBURST(FPD_AXI_NOC1_arburst);
  mp_FPD_AXI_NOC1_transactor->ARLOCK(FPD_AXI_NOC1_arlock);
  mp_FPD_AXI_NOC1_transactor->ARCACHE(FPD_AXI_NOC1_arcache);
  mp_FPD_AXI_NOC1_transactor->ARPROT(FPD_AXI_NOC1_arprot);
  mp_FPD_AXI_NOC1_transactor->ARVALID(FPD_AXI_NOC1_arvalid);
  mp_FPD_AXI_NOC1_transactor->ARUSER(FPD_AXI_NOC1_aruser);
  mp_FPD_AXI_NOC1_transactor->ARREADY(FPD_AXI_NOC1_arready);
  mp_FPD_AXI_NOC1_transactor->RID(FPD_AXI_NOC1_rid);
  mp_FPD_AXI_NOC1_transactor->RDATA(FPD_AXI_NOC1_rdata);
  mp_FPD_AXI_NOC1_transactor->RRESP(FPD_AXI_NOC1_rresp);
  mp_FPD_AXI_NOC1_transactor->RLAST(FPD_AXI_NOC1_rlast);
  mp_FPD_AXI_NOC1_transactor->RVALID(FPD_AXI_NOC1_rvalid);
  mp_FPD_AXI_NOC1_transactor->RREADY(FPD_AXI_NOC1_rready);
  mp_FPD_AXI_NOC1_transactor->AWQOS(FPD_AXI_NOC1_awqos);
  mp_FPD_AXI_NOC1_transactor->ARQOS(FPD_AXI_NOC1_arqos);
  mp_FPD_AXI_NOC1_transactor->CLK(fpd_axi_noc1_clk);
  mp_FPD_AXI_NOC1_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC2_transactor
    xsc::common_cpp::properties FPD_AXI_NOC2_transactor_param_props;
    FPD_AXI_NOC2_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC2_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC2_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC2_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC2_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC2_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC2_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC2_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC2_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC2_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc2_clk");
    FPD_AXI_NOC2_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC2_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC2_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC2_transactor_param_props.addString("INDEX", "2");

    mp_FPD_AXI_NOC2_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC2_transactor", FPD_AXI_NOC2_transactor_param_props);
  mp_FPD_AXI_NOC2_transactor->AWID(FPD_AXI_NOC2_awid);
  mp_FPD_AXI_NOC2_transactor->AWADDR(FPD_AXI_NOC2_awaddr);
  mp_FPD_AXI_NOC2_transactor->AWLEN(FPD_AXI_NOC2_awlen);
  mp_FPD_AXI_NOC2_transactor->AWSIZE(FPD_AXI_NOC2_awsize);
  mp_FPD_AXI_NOC2_transactor->AWBURST(FPD_AXI_NOC2_awburst);
  mp_FPD_AXI_NOC2_transactor->AWLOCK(FPD_AXI_NOC2_awlock);
  mp_FPD_AXI_NOC2_transactor->AWCACHE(FPD_AXI_NOC2_awcache);
  mp_FPD_AXI_NOC2_transactor->AWPROT(FPD_AXI_NOC2_awprot);
  mp_FPD_AXI_NOC2_transactor->AWVALID(FPD_AXI_NOC2_awvalid);
  mp_FPD_AXI_NOC2_transactor->AWUSER(FPD_AXI_NOC2_awuser);
  mp_FPD_AXI_NOC2_transactor->AWREADY(FPD_AXI_NOC2_awready);
  mp_FPD_AXI_NOC2_transactor->WDATA(FPD_AXI_NOC2_wdata);
  mp_FPD_AXI_NOC2_transactor->WSTRB(FPD_AXI_NOC2_wstrb);
  mp_FPD_AXI_NOC2_transactor->WUSER(FPD_AXI_NOC2_wuser);
  mp_FPD_AXI_NOC2_transactor->WLAST(FPD_AXI_NOC2_wlast);
  mp_FPD_AXI_NOC2_transactor->WVALID(FPD_AXI_NOC2_wvalid);
  mp_FPD_AXI_NOC2_transactor->WREADY(FPD_AXI_NOC2_wready);
  mp_FPD_AXI_NOC2_transactor->BID(FPD_AXI_NOC2_bid);
  mp_FPD_AXI_NOC2_transactor->BRESP(FPD_AXI_NOC2_bresp);
  mp_FPD_AXI_NOC2_transactor->BVALID(FPD_AXI_NOC2_bvalid);
  mp_FPD_AXI_NOC2_transactor->BREADY(FPD_AXI_NOC2_bready);
  mp_FPD_AXI_NOC2_transactor->ARID(FPD_AXI_NOC2_arid);
  mp_FPD_AXI_NOC2_transactor->ARADDR(FPD_AXI_NOC2_araddr);
  mp_FPD_AXI_NOC2_transactor->ARLEN(FPD_AXI_NOC2_arlen);
  mp_FPD_AXI_NOC2_transactor->ARSIZE(FPD_AXI_NOC2_arsize);
  mp_FPD_AXI_NOC2_transactor->ARBURST(FPD_AXI_NOC2_arburst);
  mp_FPD_AXI_NOC2_transactor->ARLOCK(FPD_AXI_NOC2_arlock);
  mp_FPD_AXI_NOC2_transactor->ARCACHE(FPD_AXI_NOC2_arcache);
  mp_FPD_AXI_NOC2_transactor->ARPROT(FPD_AXI_NOC2_arprot);
  mp_FPD_AXI_NOC2_transactor->ARVALID(FPD_AXI_NOC2_arvalid);
  mp_FPD_AXI_NOC2_transactor->ARUSER(FPD_AXI_NOC2_aruser);
  mp_FPD_AXI_NOC2_transactor->ARREADY(FPD_AXI_NOC2_arready);
  mp_FPD_AXI_NOC2_transactor->RID(FPD_AXI_NOC2_rid);
  mp_FPD_AXI_NOC2_transactor->RDATA(FPD_AXI_NOC2_rdata);
  mp_FPD_AXI_NOC2_transactor->RRESP(FPD_AXI_NOC2_rresp);
  mp_FPD_AXI_NOC2_transactor->RLAST(FPD_AXI_NOC2_rlast);
  mp_FPD_AXI_NOC2_transactor->RVALID(FPD_AXI_NOC2_rvalid);
  mp_FPD_AXI_NOC2_transactor->RREADY(FPD_AXI_NOC2_rready);
  mp_FPD_AXI_NOC2_transactor->AWQOS(FPD_AXI_NOC2_awqos);
  mp_FPD_AXI_NOC2_transactor->ARQOS(FPD_AXI_NOC2_arqos);
  mp_FPD_AXI_NOC2_transactor->CLK(fpd_axi_noc2_clk);
  mp_FPD_AXI_NOC2_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC3_transactor
    xsc::common_cpp::properties FPD_AXI_NOC3_transactor_param_props;
    FPD_AXI_NOC3_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC3_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC3_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC3_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC3_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC3_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC3_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC3_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC3_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC3_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc3_clk");
    FPD_AXI_NOC3_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC3_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC3_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC3_transactor_param_props.addString("INDEX", "3");

    mp_FPD_AXI_NOC3_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC3_transactor", FPD_AXI_NOC3_transactor_param_props);
  mp_FPD_AXI_NOC3_transactor->AWID(FPD_AXI_NOC3_awid);
  mp_FPD_AXI_NOC3_transactor->AWADDR(FPD_AXI_NOC3_awaddr);
  mp_FPD_AXI_NOC3_transactor->AWLEN(FPD_AXI_NOC3_awlen);
  mp_FPD_AXI_NOC3_transactor->AWSIZE(FPD_AXI_NOC3_awsize);
  mp_FPD_AXI_NOC3_transactor->AWBURST(FPD_AXI_NOC3_awburst);
  mp_FPD_AXI_NOC3_transactor->AWLOCK(FPD_AXI_NOC3_awlock);
  mp_FPD_AXI_NOC3_transactor->AWCACHE(FPD_AXI_NOC3_awcache);
  mp_FPD_AXI_NOC3_transactor->AWPROT(FPD_AXI_NOC3_awprot);
  mp_FPD_AXI_NOC3_transactor->AWVALID(FPD_AXI_NOC3_awvalid);
  mp_FPD_AXI_NOC3_transactor->AWUSER(FPD_AXI_NOC3_awuser);
  mp_FPD_AXI_NOC3_transactor->AWREADY(FPD_AXI_NOC3_awready);
  mp_FPD_AXI_NOC3_transactor->WDATA(FPD_AXI_NOC3_wdata);
  mp_FPD_AXI_NOC3_transactor->WSTRB(FPD_AXI_NOC3_wstrb);
  mp_FPD_AXI_NOC3_transactor->WUSER(FPD_AXI_NOC3_wuser);
  mp_FPD_AXI_NOC3_transactor->WLAST(FPD_AXI_NOC3_wlast);
  mp_FPD_AXI_NOC3_transactor->WVALID(FPD_AXI_NOC3_wvalid);
  mp_FPD_AXI_NOC3_transactor->WREADY(FPD_AXI_NOC3_wready);
  mp_FPD_AXI_NOC3_transactor->BID(FPD_AXI_NOC3_bid);
  mp_FPD_AXI_NOC3_transactor->BRESP(FPD_AXI_NOC3_bresp);
  mp_FPD_AXI_NOC3_transactor->BVALID(FPD_AXI_NOC3_bvalid);
  mp_FPD_AXI_NOC3_transactor->BREADY(FPD_AXI_NOC3_bready);
  mp_FPD_AXI_NOC3_transactor->ARID(FPD_AXI_NOC3_arid);
  mp_FPD_AXI_NOC3_transactor->ARADDR(FPD_AXI_NOC3_araddr);
  mp_FPD_AXI_NOC3_transactor->ARLEN(FPD_AXI_NOC3_arlen);
  mp_FPD_AXI_NOC3_transactor->ARSIZE(FPD_AXI_NOC3_arsize);
  mp_FPD_AXI_NOC3_transactor->ARBURST(FPD_AXI_NOC3_arburst);
  mp_FPD_AXI_NOC3_transactor->ARLOCK(FPD_AXI_NOC3_arlock);
  mp_FPD_AXI_NOC3_transactor->ARCACHE(FPD_AXI_NOC3_arcache);
  mp_FPD_AXI_NOC3_transactor->ARPROT(FPD_AXI_NOC3_arprot);
  mp_FPD_AXI_NOC3_transactor->ARVALID(FPD_AXI_NOC3_arvalid);
  mp_FPD_AXI_NOC3_transactor->ARUSER(FPD_AXI_NOC3_aruser);
  mp_FPD_AXI_NOC3_transactor->ARREADY(FPD_AXI_NOC3_arready);
  mp_FPD_AXI_NOC3_transactor->RID(FPD_AXI_NOC3_rid);
  mp_FPD_AXI_NOC3_transactor->RDATA(FPD_AXI_NOC3_rdata);
  mp_FPD_AXI_NOC3_transactor->RRESP(FPD_AXI_NOC3_rresp);
  mp_FPD_AXI_NOC3_transactor->RLAST(FPD_AXI_NOC3_rlast);
  mp_FPD_AXI_NOC3_transactor->RVALID(FPD_AXI_NOC3_rvalid);
  mp_FPD_AXI_NOC3_transactor->RREADY(FPD_AXI_NOC3_rready);
  mp_FPD_AXI_NOC3_transactor->AWQOS(FPD_AXI_NOC3_awqos);
  mp_FPD_AXI_NOC3_transactor->ARQOS(FPD_AXI_NOC3_arqos);
  mp_FPD_AXI_NOC3_transactor->CLK(fpd_axi_noc3_clk);
  mp_FPD_AXI_NOC3_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC4_transactor
    xsc::common_cpp::properties FPD_AXI_NOC4_transactor_param_props;
    FPD_AXI_NOC4_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC4_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC4_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC4_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC4_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC4_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC4_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC4_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC4_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC4_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc4_clk");
    FPD_AXI_NOC4_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC4_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC4_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC4_transactor_param_props.addString("INDEX", "4");

    mp_FPD_AXI_NOC4_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC4_transactor", FPD_AXI_NOC4_transactor_param_props);
  mp_FPD_AXI_NOC4_transactor->AWID(FPD_AXI_NOC4_awid);
  mp_FPD_AXI_NOC4_transactor->AWADDR(FPD_AXI_NOC4_awaddr);
  mp_FPD_AXI_NOC4_transactor->AWLEN(FPD_AXI_NOC4_awlen);
  mp_FPD_AXI_NOC4_transactor->AWSIZE(FPD_AXI_NOC4_awsize);
  mp_FPD_AXI_NOC4_transactor->AWBURST(FPD_AXI_NOC4_awburst);
  mp_FPD_AXI_NOC4_transactor->AWLOCK(FPD_AXI_NOC4_awlock);
  mp_FPD_AXI_NOC4_transactor->AWCACHE(FPD_AXI_NOC4_awcache);
  mp_FPD_AXI_NOC4_transactor->AWPROT(FPD_AXI_NOC4_awprot);
  mp_FPD_AXI_NOC4_transactor->AWVALID(FPD_AXI_NOC4_awvalid);
  mp_FPD_AXI_NOC4_transactor->AWUSER(FPD_AXI_NOC4_awuser);
  mp_FPD_AXI_NOC4_transactor->AWREADY(FPD_AXI_NOC4_awready);
  mp_FPD_AXI_NOC4_transactor->WDATA(FPD_AXI_NOC4_wdata);
  mp_FPD_AXI_NOC4_transactor->WSTRB(FPD_AXI_NOC4_wstrb);
  mp_FPD_AXI_NOC4_transactor->WUSER(FPD_AXI_NOC4_wuser);
  mp_FPD_AXI_NOC4_transactor->WLAST(FPD_AXI_NOC4_wlast);
  mp_FPD_AXI_NOC4_transactor->WVALID(FPD_AXI_NOC4_wvalid);
  mp_FPD_AXI_NOC4_transactor->WREADY(FPD_AXI_NOC4_wready);
  mp_FPD_AXI_NOC4_transactor->BID(FPD_AXI_NOC4_bid);
  mp_FPD_AXI_NOC4_transactor->BRESP(FPD_AXI_NOC4_bresp);
  mp_FPD_AXI_NOC4_transactor->BVALID(FPD_AXI_NOC4_bvalid);
  mp_FPD_AXI_NOC4_transactor->BREADY(FPD_AXI_NOC4_bready);
  mp_FPD_AXI_NOC4_transactor->ARID(FPD_AXI_NOC4_arid);
  mp_FPD_AXI_NOC4_transactor->ARADDR(FPD_AXI_NOC4_araddr);
  mp_FPD_AXI_NOC4_transactor->ARLEN(FPD_AXI_NOC4_arlen);
  mp_FPD_AXI_NOC4_transactor->ARSIZE(FPD_AXI_NOC4_arsize);
  mp_FPD_AXI_NOC4_transactor->ARBURST(FPD_AXI_NOC4_arburst);
  mp_FPD_AXI_NOC4_transactor->ARLOCK(FPD_AXI_NOC4_arlock);
  mp_FPD_AXI_NOC4_transactor->ARCACHE(FPD_AXI_NOC4_arcache);
  mp_FPD_AXI_NOC4_transactor->ARPROT(FPD_AXI_NOC4_arprot);
  mp_FPD_AXI_NOC4_transactor->ARVALID(FPD_AXI_NOC4_arvalid);
  mp_FPD_AXI_NOC4_transactor->ARUSER(FPD_AXI_NOC4_aruser);
  mp_FPD_AXI_NOC4_transactor->ARREADY(FPD_AXI_NOC4_arready);
  mp_FPD_AXI_NOC4_transactor->RID(FPD_AXI_NOC4_rid);
  mp_FPD_AXI_NOC4_transactor->RDATA(FPD_AXI_NOC4_rdata);
  mp_FPD_AXI_NOC4_transactor->RRESP(FPD_AXI_NOC4_rresp);
  mp_FPD_AXI_NOC4_transactor->RLAST(FPD_AXI_NOC4_rlast);
  mp_FPD_AXI_NOC4_transactor->RVALID(FPD_AXI_NOC4_rvalid);
  mp_FPD_AXI_NOC4_transactor->RREADY(FPD_AXI_NOC4_rready);
  mp_FPD_AXI_NOC4_transactor->AWQOS(FPD_AXI_NOC4_awqos);
  mp_FPD_AXI_NOC4_transactor->ARQOS(FPD_AXI_NOC4_arqos);
  mp_FPD_AXI_NOC4_transactor->CLK(fpd_axi_noc4_clk);
  mp_FPD_AXI_NOC4_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC5_transactor
    xsc::common_cpp::properties FPD_AXI_NOC5_transactor_param_props;
    FPD_AXI_NOC5_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC5_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC5_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC5_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC5_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC5_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC5_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC5_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC5_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC5_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc5_clk");
    FPD_AXI_NOC5_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC5_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC5_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC5_transactor_param_props.addString("INDEX", "5");

    mp_FPD_AXI_NOC5_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC5_transactor", FPD_AXI_NOC5_transactor_param_props);
  mp_FPD_AXI_NOC5_transactor->AWID(FPD_AXI_NOC5_awid);
  mp_FPD_AXI_NOC5_transactor->AWADDR(FPD_AXI_NOC5_awaddr);
  mp_FPD_AXI_NOC5_transactor->AWLEN(FPD_AXI_NOC5_awlen);
  mp_FPD_AXI_NOC5_transactor->AWSIZE(FPD_AXI_NOC5_awsize);
  mp_FPD_AXI_NOC5_transactor->AWBURST(FPD_AXI_NOC5_awburst);
  mp_FPD_AXI_NOC5_transactor->AWLOCK(FPD_AXI_NOC5_awlock);
  mp_FPD_AXI_NOC5_transactor->AWCACHE(FPD_AXI_NOC5_awcache);
  mp_FPD_AXI_NOC5_transactor->AWPROT(FPD_AXI_NOC5_awprot);
  mp_FPD_AXI_NOC5_transactor->AWVALID(FPD_AXI_NOC5_awvalid);
  mp_FPD_AXI_NOC5_transactor->AWUSER(FPD_AXI_NOC5_awuser);
  mp_FPD_AXI_NOC5_transactor->AWREADY(FPD_AXI_NOC5_awready);
  mp_FPD_AXI_NOC5_transactor->WDATA(FPD_AXI_NOC5_wdata);
  mp_FPD_AXI_NOC5_transactor->WSTRB(FPD_AXI_NOC5_wstrb);
  mp_FPD_AXI_NOC5_transactor->WUSER(FPD_AXI_NOC5_wuser);
  mp_FPD_AXI_NOC5_transactor->WLAST(FPD_AXI_NOC5_wlast);
  mp_FPD_AXI_NOC5_transactor->WVALID(FPD_AXI_NOC5_wvalid);
  mp_FPD_AXI_NOC5_transactor->WREADY(FPD_AXI_NOC5_wready);
  mp_FPD_AXI_NOC5_transactor->BID(FPD_AXI_NOC5_bid);
  mp_FPD_AXI_NOC5_transactor->BRESP(FPD_AXI_NOC5_bresp);
  mp_FPD_AXI_NOC5_transactor->BVALID(FPD_AXI_NOC5_bvalid);
  mp_FPD_AXI_NOC5_transactor->BREADY(FPD_AXI_NOC5_bready);
  mp_FPD_AXI_NOC5_transactor->ARID(FPD_AXI_NOC5_arid);
  mp_FPD_AXI_NOC5_transactor->ARADDR(FPD_AXI_NOC5_araddr);
  mp_FPD_AXI_NOC5_transactor->ARLEN(FPD_AXI_NOC5_arlen);
  mp_FPD_AXI_NOC5_transactor->ARSIZE(FPD_AXI_NOC5_arsize);
  mp_FPD_AXI_NOC5_transactor->ARBURST(FPD_AXI_NOC5_arburst);
  mp_FPD_AXI_NOC5_transactor->ARLOCK(FPD_AXI_NOC5_arlock);
  mp_FPD_AXI_NOC5_transactor->ARCACHE(FPD_AXI_NOC5_arcache);
  mp_FPD_AXI_NOC5_transactor->ARPROT(FPD_AXI_NOC5_arprot);
  mp_FPD_AXI_NOC5_transactor->ARVALID(FPD_AXI_NOC5_arvalid);
  mp_FPD_AXI_NOC5_transactor->ARUSER(FPD_AXI_NOC5_aruser);
  mp_FPD_AXI_NOC5_transactor->ARREADY(FPD_AXI_NOC5_arready);
  mp_FPD_AXI_NOC5_transactor->RID(FPD_AXI_NOC5_rid);
  mp_FPD_AXI_NOC5_transactor->RDATA(FPD_AXI_NOC5_rdata);
  mp_FPD_AXI_NOC5_transactor->RRESP(FPD_AXI_NOC5_rresp);
  mp_FPD_AXI_NOC5_transactor->RLAST(FPD_AXI_NOC5_rlast);
  mp_FPD_AXI_NOC5_transactor->RVALID(FPD_AXI_NOC5_rvalid);
  mp_FPD_AXI_NOC5_transactor->RREADY(FPD_AXI_NOC5_rready);
  mp_FPD_AXI_NOC5_transactor->AWQOS(FPD_AXI_NOC5_awqos);
  mp_FPD_AXI_NOC5_transactor->ARQOS(FPD_AXI_NOC5_arqos);
  mp_FPD_AXI_NOC5_transactor->CLK(fpd_axi_noc5_clk);
  mp_FPD_AXI_NOC5_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC6_transactor
    xsc::common_cpp::properties FPD_AXI_NOC6_transactor_param_props;
    FPD_AXI_NOC6_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC6_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC6_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC6_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC6_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC6_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC6_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC6_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC6_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC6_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc6_clk");
    FPD_AXI_NOC6_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC6_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC6_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC6_transactor_param_props.addString("INDEX", "6");

    mp_FPD_AXI_NOC6_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC6_transactor", FPD_AXI_NOC6_transactor_param_props);
  mp_FPD_AXI_NOC6_transactor->AWID(FPD_AXI_NOC6_awid);
  mp_FPD_AXI_NOC6_transactor->AWADDR(FPD_AXI_NOC6_awaddr);
  mp_FPD_AXI_NOC6_transactor->AWLEN(FPD_AXI_NOC6_awlen);
  mp_FPD_AXI_NOC6_transactor->AWSIZE(FPD_AXI_NOC6_awsize);
  mp_FPD_AXI_NOC6_transactor->AWBURST(FPD_AXI_NOC6_awburst);
  mp_FPD_AXI_NOC6_transactor->AWLOCK(FPD_AXI_NOC6_awlock);
  mp_FPD_AXI_NOC6_transactor->AWCACHE(FPD_AXI_NOC6_awcache);
  mp_FPD_AXI_NOC6_transactor->AWPROT(FPD_AXI_NOC6_awprot);
  mp_FPD_AXI_NOC6_transactor->AWVALID(FPD_AXI_NOC6_awvalid);
  mp_FPD_AXI_NOC6_transactor->AWUSER(FPD_AXI_NOC6_awuser);
  mp_FPD_AXI_NOC6_transactor->AWREADY(FPD_AXI_NOC6_awready);
  mp_FPD_AXI_NOC6_transactor->WDATA(FPD_AXI_NOC6_wdata);
  mp_FPD_AXI_NOC6_transactor->WSTRB(FPD_AXI_NOC6_wstrb);
  mp_FPD_AXI_NOC6_transactor->WUSER(FPD_AXI_NOC6_wuser);
  mp_FPD_AXI_NOC6_transactor->WLAST(FPD_AXI_NOC6_wlast);
  mp_FPD_AXI_NOC6_transactor->WVALID(FPD_AXI_NOC6_wvalid);
  mp_FPD_AXI_NOC6_transactor->WREADY(FPD_AXI_NOC6_wready);
  mp_FPD_AXI_NOC6_transactor->BID(FPD_AXI_NOC6_bid);
  mp_FPD_AXI_NOC6_transactor->BRESP(FPD_AXI_NOC6_bresp);
  mp_FPD_AXI_NOC6_transactor->BVALID(FPD_AXI_NOC6_bvalid);
  mp_FPD_AXI_NOC6_transactor->BREADY(FPD_AXI_NOC6_bready);
  mp_FPD_AXI_NOC6_transactor->ARID(FPD_AXI_NOC6_arid);
  mp_FPD_AXI_NOC6_transactor->ARADDR(FPD_AXI_NOC6_araddr);
  mp_FPD_AXI_NOC6_transactor->ARLEN(FPD_AXI_NOC6_arlen);
  mp_FPD_AXI_NOC6_transactor->ARSIZE(FPD_AXI_NOC6_arsize);
  mp_FPD_AXI_NOC6_transactor->ARBURST(FPD_AXI_NOC6_arburst);
  mp_FPD_AXI_NOC6_transactor->ARLOCK(FPD_AXI_NOC6_arlock);
  mp_FPD_AXI_NOC6_transactor->ARCACHE(FPD_AXI_NOC6_arcache);
  mp_FPD_AXI_NOC6_transactor->ARPROT(FPD_AXI_NOC6_arprot);
  mp_FPD_AXI_NOC6_transactor->ARVALID(FPD_AXI_NOC6_arvalid);
  mp_FPD_AXI_NOC6_transactor->ARUSER(FPD_AXI_NOC6_aruser);
  mp_FPD_AXI_NOC6_transactor->ARREADY(FPD_AXI_NOC6_arready);
  mp_FPD_AXI_NOC6_transactor->RID(FPD_AXI_NOC6_rid);
  mp_FPD_AXI_NOC6_transactor->RDATA(FPD_AXI_NOC6_rdata);
  mp_FPD_AXI_NOC6_transactor->RRESP(FPD_AXI_NOC6_rresp);
  mp_FPD_AXI_NOC6_transactor->RLAST(FPD_AXI_NOC6_rlast);
  mp_FPD_AXI_NOC6_transactor->RVALID(FPD_AXI_NOC6_rvalid);
  mp_FPD_AXI_NOC6_transactor->RREADY(FPD_AXI_NOC6_rready);
  mp_FPD_AXI_NOC6_transactor->AWQOS(FPD_AXI_NOC6_awqos);
  mp_FPD_AXI_NOC6_transactor->ARQOS(FPD_AXI_NOC6_arqos);
  mp_FPD_AXI_NOC6_transactor->CLK(fpd_axi_noc6_clk);
  mp_FPD_AXI_NOC6_transactor->RST(pl0_resetn);
  // configure FPD_AXI_NOC7_transactor
    xsc::common_cpp::properties FPD_AXI_NOC7_transactor_param_props;
    FPD_AXI_NOC7_transactor_param_props.addLong("DATA_WIDTH", "128");
    FPD_AXI_NOC7_transactor_param_props.addLong("FREQ_HZ", "933323975");
    FPD_AXI_NOC7_transactor_param_props.addLong("ID_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("ADDR_WIDTH", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("WUSER_WIDTH", "16");
    FPD_AXI_NOC7_transactor_param_props.addLong("RUSER_WIDTH", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("BUSER_WIDTH", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_BURST", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_LOCK", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_PROT", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_CACHE", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_QOS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_REGION", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_WSTRB", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_BRESP", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_RRESP", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    FPD_AXI_NOC7_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_SIZE", "1");
    FPD_AXI_NOC7_transactor_param_props.addLong("HAS_RESET", "1");
    FPD_AXI_NOC7_transactor_param_props.addFloat("PHASE", "0.0");
    FPD_AXI_NOC7_transactor_param_props.addString("PROTOCOL", "AXI4");
    FPD_AXI_NOC7_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    FPD_AXI_NOC7_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_fpd_axi_noc7_clk");
    FPD_AXI_NOC7_transactor_param_props.addString("CATEGORY", "noc");
    FPD_AXI_NOC7_transactor_param_props.addString("MY_CATEGORY", "ps_cci");
    FPD_AXI_NOC7_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_CCI_TO_NOC_NMU");
    FPD_AXI_NOC7_transactor_param_props.addString("INDEX", "7");

    mp_FPD_AXI_NOC7_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,1,16,1>("FPD_AXI_NOC7_transactor", FPD_AXI_NOC7_transactor_param_props);
  mp_FPD_AXI_NOC7_transactor->AWID(FPD_AXI_NOC7_awid);
  mp_FPD_AXI_NOC7_transactor->AWADDR(FPD_AXI_NOC7_awaddr);
  mp_FPD_AXI_NOC7_transactor->AWLEN(FPD_AXI_NOC7_awlen);
  mp_FPD_AXI_NOC7_transactor->AWSIZE(FPD_AXI_NOC7_awsize);
  mp_FPD_AXI_NOC7_transactor->AWBURST(FPD_AXI_NOC7_awburst);
  mp_FPD_AXI_NOC7_transactor->AWLOCK(FPD_AXI_NOC7_awlock);
  mp_FPD_AXI_NOC7_transactor->AWCACHE(FPD_AXI_NOC7_awcache);
  mp_FPD_AXI_NOC7_transactor->AWPROT(FPD_AXI_NOC7_awprot);
  mp_FPD_AXI_NOC7_transactor->AWVALID(FPD_AXI_NOC7_awvalid);
  mp_FPD_AXI_NOC7_transactor->AWUSER(FPD_AXI_NOC7_awuser);
  mp_FPD_AXI_NOC7_transactor->AWREADY(FPD_AXI_NOC7_awready);
  mp_FPD_AXI_NOC7_transactor->WDATA(FPD_AXI_NOC7_wdata);
  mp_FPD_AXI_NOC7_transactor->WSTRB(FPD_AXI_NOC7_wstrb);
  mp_FPD_AXI_NOC7_transactor->WUSER(FPD_AXI_NOC7_wuser);
  mp_FPD_AXI_NOC7_transactor->WLAST(FPD_AXI_NOC7_wlast);
  mp_FPD_AXI_NOC7_transactor->WVALID(FPD_AXI_NOC7_wvalid);
  mp_FPD_AXI_NOC7_transactor->WREADY(FPD_AXI_NOC7_wready);
  mp_FPD_AXI_NOC7_transactor->BID(FPD_AXI_NOC7_bid);
  mp_FPD_AXI_NOC7_transactor->BRESP(FPD_AXI_NOC7_bresp);
  mp_FPD_AXI_NOC7_transactor->BVALID(FPD_AXI_NOC7_bvalid);
  mp_FPD_AXI_NOC7_transactor->BREADY(FPD_AXI_NOC7_bready);
  mp_FPD_AXI_NOC7_transactor->ARID(FPD_AXI_NOC7_arid);
  mp_FPD_AXI_NOC7_transactor->ARADDR(FPD_AXI_NOC7_araddr);
  mp_FPD_AXI_NOC7_transactor->ARLEN(FPD_AXI_NOC7_arlen);
  mp_FPD_AXI_NOC7_transactor->ARSIZE(FPD_AXI_NOC7_arsize);
  mp_FPD_AXI_NOC7_transactor->ARBURST(FPD_AXI_NOC7_arburst);
  mp_FPD_AXI_NOC7_transactor->ARLOCK(FPD_AXI_NOC7_arlock);
  mp_FPD_AXI_NOC7_transactor->ARCACHE(FPD_AXI_NOC7_arcache);
  mp_FPD_AXI_NOC7_transactor->ARPROT(FPD_AXI_NOC7_arprot);
  mp_FPD_AXI_NOC7_transactor->ARVALID(FPD_AXI_NOC7_arvalid);
  mp_FPD_AXI_NOC7_transactor->ARUSER(FPD_AXI_NOC7_aruser);
  mp_FPD_AXI_NOC7_transactor->ARREADY(FPD_AXI_NOC7_arready);
  mp_FPD_AXI_NOC7_transactor->RID(FPD_AXI_NOC7_rid);
  mp_FPD_AXI_NOC7_transactor->RDATA(FPD_AXI_NOC7_rdata);
  mp_FPD_AXI_NOC7_transactor->RRESP(FPD_AXI_NOC7_rresp);
  mp_FPD_AXI_NOC7_transactor->RLAST(FPD_AXI_NOC7_rlast);
  mp_FPD_AXI_NOC7_transactor->RVALID(FPD_AXI_NOC7_rvalid);
  mp_FPD_AXI_NOC7_transactor->RREADY(FPD_AXI_NOC7_rready);
  mp_FPD_AXI_NOC7_transactor->AWQOS(FPD_AXI_NOC7_awqos);
  mp_FPD_AXI_NOC7_transactor->ARQOS(FPD_AXI_NOC7_arqos);
  mp_FPD_AXI_NOC7_transactor->CLK(fpd_axi_noc7_clk);
  mp_FPD_AXI_NOC7_transactor->RST(pl0_resetn);
  // configure LPD_AXI_NOC0_transactor
    xsc::common_cpp::properties LPD_AXI_NOC0_transactor_param_props;
    LPD_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    LPD_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "874991272");
    LPD_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    LPD_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    LPD_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    LPD_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    LPD_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    LPD_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    LPD_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    LPD_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_lpd_axi_noc0_clk");
    LPD_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    LPD_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_rpu");
    LPD_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_RPU_TO_NOC_NMU");
    LPD_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_LPD_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,1,1,16,1>("LPD_AXI_NOC0_transactor", LPD_AXI_NOC0_transactor_param_props);
  mp_LPD_AXI_NOC0_transactor->AWID(LPD_AXI_NOC0_awid);
  mp_LPD_AXI_NOC0_transactor->AWADDR(LPD_AXI_NOC0_awaddr);
  mp_LPD_AXI_NOC0_transactor->AWLEN(LPD_AXI_NOC0_awlen);
  mp_LPD_AXI_NOC0_transactor->AWSIZE(LPD_AXI_NOC0_awsize);
  mp_LPD_AXI_NOC0_transactor->AWBURST(LPD_AXI_NOC0_awburst);
  mp_LPD_AXI_NOC0_transactor->AWLOCK(LPD_AXI_NOC0_awlock);
  mp_LPD_AXI_NOC0_transactor->AWCACHE(LPD_AXI_NOC0_awcache);
  mp_LPD_AXI_NOC0_transactor->AWPROT(LPD_AXI_NOC0_awprot);
  mp_LPD_AXI_NOC0_transactor->AWVALID(LPD_AXI_NOC0_awvalid);
  mp_LPD_AXI_NOC0_transactor->AWUSER(LPD_AXI_NOC0_awuser);
  mp_LPD_AXI_NOC0_transactor->AWREADY(LPD_AXI_NOC0_awready);
  mp_LPD_AXI_NOC0_transactor->WDATA(LPD_AXI_NOC0_wdata);
  mp_LPD_AXI_NOC0_transactor->WSTRB(LPD_AXI_NOC0_wstrb);
  mp_LPD_AXI_NOC0_transactor->WLAST(LPD_AXI_NOC0_wlast);
  mp_LPD_AXI_NOC0_transactor->WVALID(LPD_AXI_NOC0_wvalid);
  mp_LPD_AXI_NOC0_transactor->WREADY(LPD_AXI_NOC0_wready);
  mp_LPD_AXI_NOC0_transactor->BID(LPD_AXI_NOC0_bid);
  mp_LPD_AXI_NOC0_transactor->BRESP(LPD_AXI_NOC0_bresp);
  mp_LPD_AXI_NOC0_transactor->BVALID(LPD_AXI_NOC0_bvalid);
  mp_LPD_AXI_NOC0_transactor->BREADY(LPD_AXI_NOC0_bready);
  mp_LPD_AXI_NOC0_transactor->ARID(LPD_AXI_NOC0_arid);
  mp_LPD_AXI_NOC0_transactor->ARADDR(LPD_AXI_NOC0_araddr);
  mp_LPD_AXI_NOC0_transactor->ARLEN(LPD_AXI_NOC0_arlen);
  mp_LPD_AXI_NOC0_transactor->ARSIZE(LPD_AXI_NOC0_arsize);
  mp_LPD_AXI_NOC0_transactor->ARBURST(LPD_AXI_NOC0_arburst);
  mp_LPD_AXI_NOC0_transactor->ARLOCK(LPD_AXI_NOC0_arlock);
  mp_LPD_AXI_NOC0_transactor->ARCACHE(LPD_AXI_NOC0_arcache);
  mp_LPD_AXI_NOC0_transactor->ARPROT(LPD_AXI_NOC0_arprot);
  mp_LPD_AXI_NOC0_transactor->ARVALID(LPD_AXI_NOC0_arvalid);
  mp_LPD_AXI_NOC0_transactor->ARUSER(LPD_AXI_NOC0_aruser);
  mp_LPD_AXI_NOC0_transactor->ARREADY(LPD_AXI_NOC0_arready);
  mp_LPD_AXI_NOC0_transactor->RID(LPD_AXI_NOC0_rid);
  mp_LPD_AXI_NOC0_transactor->RDATA(LPD_AXI_NOC0_rdata);
  mp_LPD_AXI_NOC0_transactor->RRESP(LPD_AXI_NOC0_rresp);
  mp_LPD_AXI_NOC0_transactor->RLAST(LPD_AXI_NOC0_rlast);
  mp_LPD_AXI_NOC0_transactor->RVALID(LPD_AXI_NOC0_rvalid);
  mp_LPD_AXI_NOC0_transactor->RREADY(LPD_AXI_NOC0_rready);
  mp_LPD_AXI_NOC0_transactor->AWQOS(LPD_AXI_NOC0_awqos);
  mp_LPD_AXI_NOC0_transactor->ARQOS(LPD_AXI_NOC0_arqos);
  mp_LPD_AXI_NOC0_transactor->CLK(lpd_axi_noc0_clk);
  mp_LPD_AXI_NOC0_transactor->RST(pl0_resetn);
  // configure PMC_AXI_NOC0_transactor
    xsc::common_cpp::properties PMC_AXI_NOC0_transactor_param_props;
    PMC_AXI_NOC0_transactor_param_props.addLong("DATA_WIDTH", "128");
    PMC_AXI_NOC0_transactor_param_props.addLong("FREQ_HZ", "460000000");
    PMC_AXI_NOC0_transactor_param_props.addLong("ID_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("ADDR_WIDTH", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("AWUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("ARUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("WUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("RUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("BUSER_WIDTH", "16");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_BURST", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_LOCK", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_PROT", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_CACHE", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_QOS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_REGION", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_WSTRB", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_BRESP", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_RRESP", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("SUPPORTS_NARROW_BURST", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_READ_OUTSTANDING", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_OUTSTANDING", "64");
    PMC_AXI_NOC0_transactor_param_props.addLong("MAX_BURST_LENGTH", "256");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_READ_THREADS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("NUM_WRITE_THREADS", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("RUSER_BITS_PER_BYTE", "0");
    PMC_AXI_NOC0_transactor_param_props.addLong("WUSER_BITS_PER_BYTE", "0");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_SIZE", "1");
    PMC_AXI_NOC0_transactor_param_props.addLong("HAS_RESET", "1");
    PMC_AXI_NOC0_transactor_param_props.addFloat("PHASE", "0.0");
    PMC_AXI_NOC0_transactor_param_props.addString("PROTOCOL", "AXI4");
    PMC_AXI_NOC0_transactor_param_props.addString("READ_WRITE_MODE", "READ_WRITE");
    PMC_AXI_NOC0_transactor_param_props.addString("CLK_DOMAIN", "bd_7f7a_ps11_0_0_pmc_axi_noc0_clk");
    PMC_AXI_NOC0_transactor_param_props.addString("CATEGORY", "noc");
    PMC_AXI_NOC0_transactor_param_props.addString("MY_CATEGORY", "ps_pmc");
    PMC_AXI_NOC0_transactor_param_props.addString("PHYSICAL_CHANNEL", "PS_PMC_TO_NOC_NMU");
    PMC_AXI_NOC0_transactor_param_props.addString("INDEX", "0");

    mp_PMC_AXI_NOC0_transactor = new xtlm::xaximm_xtlm2pin_t<128,64,16,16,16,16,16,16>("PMC_AXI_NOC0_transactor", PMC_AXI_NOC0_transactor_param_props);
  mp_PMC_AXI_NOC0_transactor->ARADDR(PMC_AXI_NOC0_araddr);
  mp_PMC_AXI_NOC0_transactor->ARBURST(PMC_AXI_NOC0_arburst);
  mp_PMC_AXI_NOC0_transactor->ARCACHE(PMC_AXI_NOC0_arcache);
  mp_PMC_AXI_NOC0_transactor->ARID(PMC_AXI_NOC0_arid);
  mp_PMC_AXI_NOC0_transactor->ARLEN(PMC_AXI_NOC0_arlen);
  mp_PMC_AXI_NOC0_transactor->ARLOCK(PMC_AXI_NOC0_arlock);
  mp_PMC_AXI_NOC0_transactor->ARPROT(PMC_AXI_NOC0_arprot);
  mp_PMC_AXI_NOC0_transactor->ARQOS(PMC_AXI_NOC0_arqos);
  mp_PMC_AXI_NOC0_transactor->ARREGION(PMC_AXI_NOC0_arregion);
  mp_PMC_AXI_NOC0_transactor->ARSIZE(PMC_AXI_NOC0_arsize);
  mp_PMC_AXI_NOC0_transactor->ARUSER(PMC_AXI_NOC0_aruser);
  mp_PMC_AXI_NOC0_transactor->ARVALID(PMC_AXI_NOC0_arvalid);
  mp_PMC_AXI_NOC0_transactor->AWADDR(PMC_AXI_NOC0_awaddr);
  mp_PMC_AXI_NOC0_transactor->AWBURST(PMC_AXI_NOC0_awburst);
  mp_PMC_AXI_NOC0_transactor->AWCACHE(PMC_AXI_NOC0_awcache);
  mp_PMC_AXI_NOC0_transactor->AWID(PMC_AXI_NOC0_awid);
  mp_PMC_AXI_NOC0_transactor->AWLEN(PMC_AXI_NOC0_awlen);
  mp_PMC_AXI_NOC0_transactor->AWLOCK(PMC_AXI_NOC0_awlock);
  mp_PMC_AXI_NOC0_transactor->AWPROT(PMC_AXI_NOC0_awprot);
  mp_PMC_AXI_NOC0_transactor->AWQOS(PMC_AXI_NOC0_awqos);
  mp_PMC_AXI_NOC0_transactor->AWREGION(PMC_AXI_NOC0_awregion);
  mp_PMC_AXI_NOC0_transactor->AWSIZE(PMC_AXI_NOC0_awsize);
  mp_PMC_AXI_NOC0_transactor->AWUSER(PMC_AXI_NOC0_awuser);
  mp_PMC_AXI_NOC0_transactor->AWVALID(PMC_AXI_NOC0_awvalid);
  mp_PMC_AXI_NOC0_transactor->BREADY(PMC_AXI_NOC0_bready);
  mp_PMC_AXI_NOC0_transactor->RREADY(PMC_AXI_NOC0_rready);
  mp_PMC_AXI_NOC0_transactor->WDATA(PMC_AXI_NOC0_wdata);
  mp_PMC_AXI_NOC0_transactor->WLAST(PMC_AXI_NOC0_wlast);
  mp_PMC_AXI_NOC0_transactor->WSTRB(PMC_AXI_NOC0_wstrb);
  mp_PMC_AXI_NOC0_transactor->WUSER(PMC_AXI_NOC0_wuser);
  mp_PMC_AXI_NOC0_transactor->WVALID(PMC_AXI_NOC0_wvalid);
  mp_PMC_AXI_NOC0_transactor->ARREADY(PMC_AXI_NOC0_arready);
  mp_PMC_AXI_NOC0_transactor->AWREADY(PMC_AXI_NOC0_awready);
  mp_PMC_AXI_NOC0_transactor->BID(PMC_AXI_NOC0_bid);
  mp_PMC_AXI_NOC0_transactor->BRESP(PMC_AXI_NOC0_bresp);
  mp_PMC_AXI_NOC0_transactor->BUSER(PMC_AXI_NOC0_buser);
  mp_PMC_AXI_NOC0_transactor->BVALID(PMC_AXI_NOC0_bvalid);
  mp_PMC_AXI_NOC0_transactor->RDATA(PMC_AXI_NOC0_rdata);
  mp_PMC_AXI_NOC0_transactor->RID(PMC_AXI_NOC0_rid);
  mp_PMC_AXI_NOC0_transactor->RLAST(PMC_AXI_NOC0_rlast);
  mp_PMC_AXI_NOC0_transactor->RRESP(PMC_AXI_NOC0_rresp);
  mp_PMC_AXI_NOC0_transactor->RUSER(PMC_AXI_NOC0_ruser);
  mp_PMC_AXI_NOC0_transactor->RVALID(PMC_AXI_NOC0_rvalid);
  mp_PMC_AXI_NOC0_transactor->WREADY(PMC_AXI_NOC0_wready);
  mp_PMC_AXI_NOC0_transactor->CLK(pmc_axi_noc0_clk);
  mp_PMC_AXI_NOC0_transactor->RST(pl0_resetn);

  // initialize transactors stubs
  FPD_AXI_NOC0_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC0_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC1_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC1_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC2_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC2_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC3_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC3_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC4_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC4_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC5_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC5_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC6_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC6_transactor_initiator_rd_socket_stub = nullptr;
  FPD_AXI_NOC7_transactor_initiator_wr_socket_stub = nullptr;
  FPD_AXI_NOC7_transactor_initiator_rd_socket_stub = nullptr;
  LPD_AXI_NOC0_transactor_initiator_wr_socket_stub = nullptr;
  LPD_AXI_NOC0_transactor_initiator_rd_socket_stub = nullptr;
  PMC_AXI_NOC0_transactor_initiator_wr_socket_stub = nullptr;
  PMC_AXI_NOC0_transactor_initiator_rd_socket_stub = nullptr;

}

void top_led_ps_wizard_0_1::before_end_of_elaboration()
{
  // configure 'FPD_AXI_NOC0' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC0_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC0_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC0_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC0_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC0_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC0_transactor->wr_socket));
    FPD_AXI_NOC0_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC0_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC0_transactor->rd_socket));
    mp_FPD_AXI_NOC0_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC1' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC1_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC1_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC1_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC1_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC1_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC1_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC1_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC1_transactor->wr_socket));
    FPD_AXI_NOC1_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC1_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC1_transactor->rd_socket));
    mp_FPD_AXI_NOC1_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC2' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC2_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC2_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC2_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC2_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC2_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC2_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC2_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC2_transactor->wr_socket));
    FPD_AXI_NOC2_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC2_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC2_transactor->rd_socket));
    mp_FPD_AXI_NOC2_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC3' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC3_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC3_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC3_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC3_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC3_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC3_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC3_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC3_transactor->wr_socket));
    FPD_AXI_NOC3_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC3_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC3_transactor->rd_socket));
    mp_FPD_AXI_NOC3_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC4' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC4_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC4_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC4_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC4_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC4_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC4_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC4_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC4_transactor->wr_socket));
    FPD_AXI_NOC4_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC4_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC4_transactor->rd_socket));
    mp_FPD_AXI_NOC4_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC5' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC5_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC5_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC5_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC5_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC5_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC5_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC5_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC5_transactor->wr_socket));
    FPD_AXI_NOC5_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC5_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC5_transactor->rd_socket));
    mp_FPD_AXI_NOC5_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC6' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC6_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC6_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC6_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC6_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC6_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC6_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC6_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC6_transactor->wr_socket));
    FPD_AXI_NOC6_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC6_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC6_transactor->rd_socket));
    mp_FPD_AXI_NOC6_transactor->disable_transactor();
  }

  // configure 'FPD_AXI_NOC7' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "FPD_AXI_NOC7_TLM_MODE") != 1)
  {
    mp_impl->FPD_AXI_NOC7_tlm_aximm_read_socket->bind(*(mp_FPD_AXI_NOC7_transactor->rd_socket));
    mp_impl->FPD_AXI_NOC7_tlm_aximm_write_socket->bind(*(mp_FPD_AXI_NOC7_transactor->wr_socket));
  
  }
  else
  {
    FPD_AXI_NOC7_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    FPD_AXI_NOC7_transactor_initiator_wr_socket_stub->bind(*(mp_FPD_AXI_NOC7_transactor->wr_socket));
    FPD_AXI_NOC7_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    FPD_AXI_NOC7_transactor_initiator_rd_socket_stub->bind(*(mp_FPD_AXI_NOC7_transactor->rd_socket));
    mp_FPD_AXI_NOC7_transactor->disable_transactor();
  }

  // configure 'LPD_AXI_NOC0' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "LPD_AXI_NOC0_TLM_MODE") != 1)
  {
    mp_impl->LPD_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_LPD_AXI_NOC0_transactor->rd_socket));
    mp_impl->LPD_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_LPD_AXI_NOC0_transactor->wr_socket));
  
  }
  else
  {
    LPD_AXI_NOC0_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    LPD_AXI_NOC0_transactor_initiator_wr_socket_stub->bind(*(mp_LPD_AXI_NOC0_transactor->wr_socket));
    LPD_AXI_NOC0_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    LPD_AXI_NOC0_transactor_initiator_rd_socket_stub->bind(*(mp_LPD_AXI_NOC0_transactor->rd_socket));
    mp_LPD_AXI_NOC0_transactor->disable_transactor();
  }

  // configure 'PMC_AXI_NOC0' transactor
  if (xsc::utils::xsc_sim_manager::getInstanceParameterInt("top_led_ps_wizard_0_1", "PMC_AXI_NOC0_TLM_MODE") != 1)
  {
    mp_impl->PMC_AXI_NOC0_tlm_aximm_read_socket->bind(*(mp_PMC_AXI_NOC0_transactor->rd_socket));
    mp_impl->PMC_AXI_NOC0_tlm_aximm_write_socket->bind(*(mp_PMC_AXI_NOC0_transactor->wr_socket));
  
  }
  else
  {
    PMC_AXI_NOC0_transactor_initiator_wr_socket_stub = new xtlm::xtlm_aximm_initiator_stub("wr_socket",0);
    PMC_AXI_NOC0_transactor_initiator_wr_socket_stub->bind(*(mp_PMC_AXI_NOC0_transactor->wr_socket));
    PMC_AXI_NOC0_transactor_initiator_rd_socket_stub = new xtlm::xtlm_aximm_initiator_stub("rd_socket",0);
    PMC_AXI_NOC0_transactor_initiator_rd_socket_stub->bind(*(mp_PMC_AXI_NOC0_transactor->rd_socket));
    mp_PMC_AXI_NOC0_transactor->disable_transactor();
  }

}

#endif // MTI_SYSTEMC




top_led_ps_wizard_0_1::~top_led_ps_wizard_0_1()
{
  delete mp_FPD_AXI_NOC0_transactor;

  delete mp_FPD_AXI_NOC1_transactor;

  delete mp_FPD_AXI_NOC2_transactor;

  delete mp_FPD_AXI_NOC3_transactor;

  delete mp_FPD_AXI_NOC4_transactor;

  delete mp_FPD_AXI_NOC5_transactor;

  delete mp_FPD_AXI_NOC6_transactor;

  delete mp_FPD_AXI_NOC7_transactor;

  delete mp_LPD_AXI_NOC0_transactor;

  delete mp_PMC_AXI_NOC0_transactor;

}

#ifdef MTI_SYSTEMC
SC_MODULE_EXPORT(top_led_ps_wizard_0_1);
#endif

#ifdef XM_SYSTEMC
XMSC_MODULE_EXPORT(top_led_ps_wizard_0_1);
#endif

#ifdef RIVIERA
SC_MODULE_EXPORT(top_led_ps_wizard_0_1);
SC_REGISTER_BV(128);
#endif

