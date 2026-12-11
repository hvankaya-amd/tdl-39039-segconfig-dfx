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


// IP VLNV: xilinx.com:ip:ps11:1.0
// IP Revision: 5

(* X_CORE_INFO = "ps11_v1_0_5_ps11,Vivado 2026.1" *)
(* CHECK_LICENSE_TYPE = "bd_3838_ps11_0_0,ps11_v1_0_5_ps11,{}" *)
(* CORE_GENERATION_INFO = "bd_3838_ps11_0_0,ps11_v1_0_5_ps11,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=ps11,x_ipVersion=1.0,x_ipCoreRevision=5,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,C_FPD_AXI_PL_DATA_WIDTH=32,C_LPD_AXI_PL_DATA_WIDTH=32,C_DIFF_RW_CLK_PL_AXI_FPD=0,C_DIFF_RW_CLK_PL_AXI_LPD=0,C_PL_AXI_FPD0_DATA_WIDTH=32,C_PL_AXI_FPD1_DATA_WIDTH=32,C_PL_AXI_FPD2_DATA_WIDTH=32,C_PL_AXI_FPD3_DATA_WIDTH=32,C_PL_AXI_LPD_DATA_WIDTH=32,C_PL_ACP_APU_DATA_WIDTH=128,C_PS_NOC_CCI_DATA_WIDTH=128,C_PS_NO\
C_NCI_DATA_WIDTH=128,C_NOC_PS_CCI_DATA_WIDTH=128,C_PS_NOC_PMC_DATA_WIDTH=128,C_NOC_PS_PMC_DATA_WIDTH=128,C_PS_NOC_RPU_DATA_WIDTH=128,C_LPD_EMIO_GPIO0_WIDTH=32,C_LPD_GPIO0_EMIO_ENABLE=0,C_LPD_EMIO_GPIO1_WIDTH=32,C_LPD_GPIO1_EMIO_ENABLE=0,C_PS_DTI0_ENABLE=0,C_PS_DTI1_ENABLE=0,C_PMC_GPO_ENABLE=0,C_PMC_PL_GPO_ENABLE=0,C_PS_LPX_AFIFM_COH_DISABLE=0,C_PMC_GPO_WIDTH=32,C_PMC_GPI_WIDTH=32,C_PMC_NOC_ADDR_WIDTH=64,C_PMC_NOC_DATA_WIDTH=128,C_NOC_PMC_ADDR_WIDTH=64,C_NOC_PMC_DATA_WIDTH=128,C_XDEVICE=xc2ve3858\
,C_SIM_DEVICE=VERSAL_AI_EDGE_2,C_NUM_F2P0_INTR_INPUTS=1,C_NUM_F2P1_INTR_INPUTS=1,C_PMCPL_CLK0_BUF=1,C_PMCPL_CLK1_BUF=0,C_PMCPL_CLK2_BUF=0,C_PMCPL_CLK3_BUF=0,C_PMC_REF_CLK_BUF=0,C_PMCPL_IRO_CLK_BUF=0,C_PS_GEM_TSU_CLK_PORT_PAIR_BUF=0,C_ACE_LITE0=0,C_ACE_LITE1=0,C_ACE_LITE2=0,C_ACE_LITE3=0,C_PS_USE_PL_AXI_FPD0=0,C_PS_USE_PL_AXI_FPD1=0,C_PS_USE_PL_AXI_FPD2=0,C_PS_USE_PL_AXI_FPD3=0,C_AXI4_EXT_USER_BITS=0,C_SUBCORE_NAME=design_2_versal_cips_0_0_gt_quad_base,C_VIP_SUBCORE_NAME=ps11_vip,C_CORE_NAME=desi\
gn_2_versal_cips_0_0,C_SDIO_DATA_WIDTH=4,C_EMMC_DATA_WIDTH=4,C_PS_TRACE_WIDTH=32,C_PS_TRACE_PERIPHERAL=0,C_PS_USE_STARTUP=0,C_PS_USE_CAPTURE=0,C_PS_USE_RPU_INTERRUPT=0,C_PS_PCIE_EP_RESET1_IO=PS_MIO_3,C_PS_PCIE_EP_RESET2_IO=PS_MIO_8,C_PS_PCIE_EP_RESET3_IO=PS_MIO_20,C_PS_PCIE_EP_RESET4_IO=PS_MIO_21,C_PS_I2C0_PERIPHERAL_ENABLE=0,C_PS_I2C1_PERIPHERAL_ENABLE=0,C_PS_I3C0_PERIPHERAL_ENABLE=0,C_PS_I3C1_PERIPHERAL_ENABLE=0,C_PS_I2C2_PERIPHERAL_ENABLE=0,C_PS_I2C3_PERIPHERAL_ENABLE=0,C_PS_I3C2_PERIPHERAL_E\
NABLE=0,C_PS_I3C3_PERIPHERAL_ENABLE=0,C_PS_I2C4_PERIPHERAL_ENABLE=0,C_PS_I2C5_PERIPHERAL_ENABLE=0,C_PS_I3C4_PERIPHERAL_ENABLE=0,C_PS_I3C5_PERIPHERAL_ENABLE=0,C_PS_I2C6_PERIPHERAL_ENABLE=0,C_PS_I2C7_PERIPHERAL_ENABLE=0,C_PS_I3C6_PERIPHERAL_ENABLE=0,C_PS_I3C7_PERIPHERAL_ENABLE=0,C_GEM0_TSU_INC_CTRL=3,C_GEM1_TSU_INC_CTRL=3,C_GEM_TSU_ENABLE=1,C_PS_TIE_MJTAG_TCK_TO_GND=1,C_PMC_GPIO_EMIO_ENABLE=0,C_PMC_EMIO_GPIO_WIDTH=32}" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
(* DONT_TOUCH = "true" *)
module bd_3838_ps11_0_0 (
  pl0_ref_clk,
  pl0_resetn,
  fpd_axi_noc0_clk,
  fpd_axi_noc0_awid,
  fpd_axi_noc0_awaddr,
  fpd_axi_noc0_awlen,
  fpd_axi_noc0_awsize,
  fpd_axi_noc0_awburst,
  fpd_axi_noc0_awlock,
  fpd_axi_noc0_awcache,
  fpd_axi_noc0_awprot,
  fpd_axi_noc0_awvalid,
  fpd_axi_noc0_awuser,
  fpd_axi_noc0_awready,
  fpd_axi_noc0_wdata,
  fpd_axi_noc0_wstrb,
  fpd_axi_noc0_wuser,
  fpd_axi_noc0_wlast,
  fpd_axi_noc0_wvalid,
  fpd_axi_noc0_wready,
  fpd_axi_noc0_bid,
  fpd_axi_noc0_bresp,
  fpd_axi_noc0_bvalid,
  fpd_axi_noc0_bready,
  fpd_axi_noc0_arid,
  fpd_axi_noc0_araddr,
  fpd_axi_noc0_arlen,
  fpd_axi_noc0_arsize,
  fpd_axi_noc0_arburst,
  fpd_axi_noc0_arlock,
  fpd_axi_noc0_arcache,
  fpd_axi_noc0_arprot,
  fpd_axi_noc0_arvalid,
  fpd_axi_noc0_aruser,
  fpd_axi_noc0_arready,
  fpd_axi_noc0_rid,
  fpd_axi_noc0_rdata,
  fpd_axi_noc0_rresp,
  fpd_axi_noc0_rlast,
  fpd_axi_noc0_rvalid,
  fpd_axi_noc0_rready,
  fpd_axi_noc0_awqos,
  fpd_axi_noc0_arqos,
  fpd_axi_noc1_clk,
  fpd_axi_noc1_awid,
  fpd_axi_noc1_awaddr,
  fpd_axi_noc1_awlen,
  fpd_axi_noc1_awsize,
  fpd_axi_noc1_awburst,
  fpd_axi_noc1_awlock,
  fpd_axi_noc1_awcache,
  fpd_axi_noc1_awprot,
  fpd_axi_noc1_awvalid,
  fpd_axi_noc1_awuser,
  fpd_axi_noc1_awready,
  fpd_axi_noc1_wdata,
  fpd_axi_noc1_wstrb,
  fpd_axi_noc1_wuser,
  fpd_axi_noc1_wlast,
  fpd_axi_noc1_wvalid,
  fpd_axi_noc1_wready,
  fpd_axi_noc1_bid,
  fpd_axi_noc1_bresp,
  fpd_axi_noc1_bvalid,
  fpd_axi_noc1_bready,
  fpd_axi_noc1_arid,
  fpd_axi_noc1_araddr,
  fpd_axi_noc1_arlen,
  fpd_axi_noc1_arsize,
  fpd_axi_noc1_arburst,
  fpd_axi_noc1_arlock,
  fpd_axi_noc1_arcache,
  fpd_axi_noc1_arprot,
  fpd_axi_noc1_arvalid,
  fpd_axi_noc1_aruser,
  fpd_axi_noc1_arready,
  fpd_axi_noc1_rid,
  fpd_axi_noc1_rdata,
  fpd_axi_noc1_rresp,
  fpd_axi_noc1_rlast,
  fpd_axi_noc1_rvalid,
  fpd_axi_noc1_rready,
  fpd_axi_noc1_awqos,
  fpd_axi_noc1_arqos,
  fpd_axi_noc2_clk,
  fpd_axi_noc2_awid,
  fpd_axi_noc2_awaddr,
  fpd_axi_noc2_awlen,
  fpd_axi_noc2_awsize,
  fpd_axi_noc2_awburst,
  fpd_axi_noc2_awlock,
  fpd_axi_noc2_awcache,
  fpd_axi_noc2_awprot,
  fpd_axi_noc2_awvalid,
  fpd_axi_noc2_awuser,
  fpd_axi_noc2_awready,
  fpd_axi_noc2_wdata,
  fpd_axi_noc2_wstrb,
  fpd_axi_noc2_wuser,
  fpd_axi_noc2_wlast,
  fpd_axi_noc2_wvalid,
  fpd_axi_noc2_wready,
  fpd_axi_noc2_bid,
  fpd_axi_noc2_bresp,
  fpd_axi_noc2_bvalid,
  fpd_axi_noc2_bready,
  fpd_axi_noc2_arid,
  fpd_axi_noc2_araddr,
  fpd_axi_noc2_arlen,
  fpd_axi_noc2_arsize,
  fpd_axi_noc2_arburst,
  fpd_axi_noc2_arlock,
  fpd_axi_noc2_arcache,
  fpd_axi_noc2_arprot,
  fpd_axi_noc2_arvalid,
  fpd_axi_noc2_aruser,
  fpd_axi_noc2_arready,
  fpd_axi_noc2_rid,
  fpd_axi_noc2_rdata,
  fpd_axi_noc2_rresp,
  fpd_axi_noc2_rlast,
  fpd_axi_noc2_rvalid,
  fpd_axi_noc2_rready,
  fpd_axi_noc2_awqos,
  fpd_axi_noc2_arqos,
  fpd_axi_noc3_clk,
  fpd_axi_noc3_awid,
  fpd_axi_noc3_awaddr,
  fpd_axi_noc3_awlen,
  fpd_axi_noc3_awsize,
  fpd_axi_noc3_awburst,
  fpd_axi_noc3_awlock,
  fpd_axi_noc3_awcache,
  fpd_axi_noc3_awprot,
  fpd_axi_noc3_awvalid,
  fpd_axi_noc3_awuser,
  fpd_axi_noc3_awready,
  fpd_axi_noc3_wdata,
  fpd_axi_noc3_wstrb,
  fpd_axi_noc3_wuser,
  fpd_axi_noc3_wlast,
  fpd_axi_noc3_wvalid,
  fpd_axi_noc3_wready,
  fpd_axi_noc3_bid,
  fpd_axi_noc3_bresp,
  fpd_axi_noc3_bvalid,
  fpd_axi_noc3_bready,
  fpd_axi_noc3_arid,
  fpd_axi_noc3_araddr,
  fpd_axi_noc3_arlen,
  fpd_axi_noc3_arsize,
  fpd_axi_noc3_arburst,
  fpd_axi_noc3_arlock,
  fpd_axi_noc3_arcache,
  fpd_axi_noc3_arprot,
  fpd_axi_noc3_arvalid,
  fpd_axi_noc3_aruser,
  fpd_axi_noc3_arready,
  fpd_axi_noc3_rid,
  fpd_axi_noc3_rdata,
  fpd_axi_noc3_rresp,
  fpd_axi_noc3_rlast,
  fpd_axi_noc3_rvalid,
  fpd_axi_noc3_rready,
  fpd_axi_noc3_awqos,
  fpd_axi_noc3_arqos,
  fpd_axi_noc4_clk,
  fpd_axi_noc4_awid,
  fpd_axi_noc4_awaddr,
  fpd_axi_noc4_awlen,
  fpd_axi_noc4_awsize,
  fpd_axi_noc4_awburst,
  fpd_axi_noc4_awlock,
  fpd_axi_noc4_awcache,
  fpd_axi_noc4_awprot,
  fpd_axi_noc4_awvalid,
  fpd_axi_noc4_awuser,
  fpd_axi_noc4_awready,
  fpd_axi_noc4_wdata,
  fpd_axi_noc4_wstrb,
  fpd_axi_noc4_wuser,
  fpd_axi_noc4_wlast,
  fpd_axi_noc4_wvalid,
  fpd_axi_noc4_wready,
  fpd_axi_noc4_bid,
  fpd_axi_noc4_bresp,
  fpd_axi_noc4_bvalid,
  fpd_axi_noc4_bready,
  fpd_axi_noc4_arid,
  fpd_axi_noc4_araddr,
  fpd_axi_noc4_arlen,
  fpd_axi_noc4_arsize,
  fpd_axi_noc4_arburst,
  fpd_axi_noc4_arlock,
  fpd_axi_noc4_arcache,
  fpd_axi_noc4_arprot,
  fpd_axi_noc4_arvalid,
  fpd_axi_noc4_aruser,
  fpd_axi_noc4_arready,
  fpd_axi_noc4_rid,
  fpd_axi_noc4_rdata,
  fpd_axi_noc4_rresp,
  fpd_axi_noc4_rlast,
  fpd_axi_noc4_rvalid,
  fpd_axi_noc4_rready,
  fpd_axi_noc4_awqos,
  fpd_axi_noc4_arqos,
  fpd_axi_noc5_clk,
  fpd_axi_noc5_awid,
  fpd_axi_noc5_awaddr,
  fpd_axi_noc5_awlen,
  fpd_axi_noc5_awsize,
  fpd_axi_noc5_awburst,
  fpd_axi_noc5_awlock,
  fpd_axi_noc5_awcache,
  fpd_axi_noc5_awprot,
  fpd_axi_noc5_awvalid,
  fpd_axi_noc5_awuser,
  fpd_axi_noc5_awready,
  fpd_axi_noc5_wdata,
  fpd_axi_noc5_wstrb,
  fpd_axi_noc5_wuser,
  fpd_axi_noc5_wlast,
  fpd_axi_noc5_wvalid,
  fpd_axi_noc5_wready,
  fpd_axi_noc5_bid,
  fpd_axi_noc5_bresp,
  fpd_axi_noc5_bvalid,
  fpd_axi_noc5_bready,
  fpd_axi_noc5_arid,
  fpd_axi_noc5_araddr,
  fpd_axi_noc5_arlen,
  fpd_axi_noc5_arsize,
  fpd_axi_noc5_arburst,
  fpd_axi_noc5_arlock,
  fpd_axi_noc5_arcache,
  fpd_axi_noc5_arprot,
  fpd_axi_noc5_arvalid,
  fpd_axi_noc5_aruser,
  fpd_axi_noc5_arready,
  fpd_axi_noc5_rid,
  fpd_axi_noc5_rdata,
  fpd_axi_noc5_rresp,
  fpd_axi_noc5_rlast,
  fpd_axi_noc5_rvalid,
  fpd_axi_noc5_rready,
  fpd_axi_noc5_awqos,
  fpd_axi_noc5_arqos,
  fpd_axi_noc6_clk,
  fpd_axi_noc6_awid,
  fpd_axi_noc6_awaddr,
  fpd_axi_noc6_awlen,
  fpd_axi_noc6_awsize,
  fpd_axi_noc6_awburst,
  fpd_axi_noc6_awlock,
  fpd_axi_noc6_awcache,
  fpd_axi_noc6_awprot,
  fpd_axi_noc6_awvalid,
  fpd_axi_noc6_awuser,
  fpd_axi_noc6_awready,
  fpd_axi_noc6_wdata,
  fpd_axi_noc6_wstrb,
  fpd_axi_noc6_wuser,
  fpd_axi_noc6_wlast,
  fpd_axi_noc6_wvalid,
  fpd_axi_noc6_wready,
  fpd_axi_noc6_bid,
  fpd_axi_noc6_bresp,
  fpd_axi_noc6_bvalid,
  fpd_axi_noc6_bready,
  fpd_axi_noc6_arid,
  fpd_axi_noc6_araddr,
  fpd_axi_noc6_arlen,
  fpd_axi_noc6_arsize,
  fpd_axi_noc6_arburst,
  fpd_axi_noc6_arlock,
  fpd_axi_noc6_arcache,
  fpd_axi_noc6_arprot,
  fpd_axi_noc6_arvalid,
  fpd_axi_noc6_aruser,
  fpd_axi_noc6_arready,
  fpd_axi_noc6_rid,
  fpd_axi_noc6_rdata,
  fpd_axi_noc6_rresp,
  fpd_axi_noc6_rlast,
  fpd_axi_noc6_rvalid,
  fpd_axi_noc6_rready,
  fpd_axi_noc6_awqos,
  fpd_axi_noc6_arqos,
  fpd_axi_noc7_clk,
  fpd_axi_noc7_awid,
  fpd_axi_noc7_awaddr,
  fpd_axi_noc7_awlen,
  fpd_axi_noc7_awsize,
  fpd_axi_noc7_awburst,
  fpd_axi_noc7_awlock,
  fpd_axi_noc7_awcache,
  fpd_axi_noc7_awprot,
  fpd_axi_noc7_awvalid,
  fpd_axi_noc7_awuser,
  fpd_axi_noc7_awready,
  fpd_axi_noc7_wdata,
  fpd_axi_noc7_wstrb,
  fpd_axi_noc7_wuser,
  fpd_axi_noc7_wlast,
  fpd_axi_noc7_wvalid,
  fpd_axi_noc7_wready,
  fpd_axi_noc7_bid,
  fpd_axi_noc7_bresp,
  fpd_axi_noc7_bvalid,
  fpd_axi_noc7_bready,
  fpd_axi_noc7_arid,
  fpd_axi_noc7_araddr,
  fpd_axi_noc7_arlen,
  fpd_axi_noc7_arsize,
  fpd_axi_noc7_arburst,
  fpd_axi_noc7_arlock,
  fpd_axi_noc7_arcache,
  fpd_axi_noc7_arprot,
  fpd_axi_noc7_arvalid,
  fpd_axi_noc7_aruser,
  fpd_axi_noc7_arready,
  fpd_axi_noc7_rid,
  fpd_axi_noc7_rdata,
  fpd_axi_noc7_rresp,
  fpd_axi_noc7_rlast,
  fpd_axi_noc7_rvalid,
  fpd_axi_noc7_rready,
  fpd_axi_noc7_awqos,
  fpd_axi_noc7_arqos,
  lpd_axi_noc0_clk,
  lpd_axi_noc0_awid,
  lpd_axi_noc0_awaddr,
  lpd_axi_noc0_awlen,
  lpd_axi_noc0_awsize,
  lpd_axi_noc0_awburst,
  lpd_axi_noc0_awlock,
  lpd_axi_noc0_awcache,
  lpd_axi_noc0_awprot,
  lpd_axi_noc0_awvalid,
  lpd_axi_noc0_awuser,
  lpd_axi_noc0_awready,
  lpd_axi_noc0_wdata,
  lpd_axi_noc0_wstrb,
  lpd_axi_noc0_wlast,
  lpd_axi_noc0_wvalid,
  lpd_axi_noc0_wready,
  lpd_axi_noc0_bid,
  lpd_axi_noc0_bresp,
  lpd_axi_noc0_bvalid,
  lpd_axi_noc0_bready,
  lpd_axi_noc0_arid,
  lpd_axi_noc0_araddr,
  lpd_axi_noc0_arlen,
  lpd_axi_noc0_arsize,
  lpd_axi_noc0_arburst,
  lpd_axi_noc0_arlock,
  lpd_axi_noc0_arcache,
  lpd_axi_noc0_arprot,
  lpd_axi_noc0_arvalid,
  lpd_axi_noc0_aruser,
  lpd_axi_noc0_arready,
  lpd_axi_noc0_rid,
  lpd_axi_noc0_rdata,
  lpd_axi_noc0_rresp,
  lpd_axi_noc0_rlast,
  lpd_axi_noc0_rvalid,
  lpd_axi_noc0_rready,
  lpd_axi_noc0_awqos,
  lpd_axi_noc0_arqos,
  pmc_axi_noc0_clk,
  pmc_axi_noc0_araddr,
  pmc_axi_noc0_arburst,
  pmc_axi_noc0_arcache,
  pmc_axi_noc0_arid,
  pmc_axi_noc0_arlen,
  pmc_axi_noc0_arlock,
  pmc_axi_noc0_arprot,
  pmc_axi_noc0_arqos,
  pmc_axi_noc0_arregion,
  pmc_axi_noc0_arsize,
  pmc_axi_noc0_aruser,
  pmc_axi_noc0_arvalid,
  pmc_axi_noc0_awaddr,
  pmc_axi_noc0_awburst,
  pmc_axi_noc0_awcache,
  pmc_axi_noc0_awid,
  pmc_axi_noc0_awlen,
  pmc_axi_noc0_awlock,
  pmc_axi_noc0_awprot,
  pmc_axi_noc0_awqos,
  pmc_axi_noc0_awregion,
  pmc_axi_noc0_awsize,
  pmc_axi_noc0_awuser,
  pmc_axi_noc0_awvalid,
  pmc_axi_noc0_bready,
  pmc_axi_noc0_rready,
  pmc_axi_noc0_wdata,
  pmc_axi_noc0_wid,
  pmc_axi_noc0_wlast,
  pmc_axi_noc0_wstrb,
  pmc_axi_noc0_wuser,
  pmc_axi_noc0_wvalid,
  pmc_axi_noc0_arready,
  pmc_axi_noc0_awready,
  pmc_axi_noc0_bid,
  pmc_axi_noc0_bresp,
  pmc_axi_noc0_buser,
  pmc_axi_noc0_bvalid,
  pmc_axi_noc0_rdata,
  pmc_axi_noc0_rid,
  pmc_axi_noc0_rlast,
  pmc_axi_noc0_rresp,
  pmc_axi_noc0_ruser,
  pmc_axi_noc0_rvalid,
  pmc_axi_noc0_wready,
  if_ps_mmi_pcie_axi_arvalid,
  if_ps_mmi_pcie_axi_arid,
  if_ps_mmi_pcie_axi_araddr,
  if_ps_mmi_pcie_axi_arlen,
  if_ps_mmi_pcie_axi_arsize,
  if_ps_mmi_pcie_axi_arburst,
  if_ps_mmi_pcie_axi_arlock,
  if_ps_mmi_pcie_axi_arcache,
  if_ps_mmi_pcie_axi_arprot,
  if_ps_mmi_pcie_axi_arqos,
  if_ps_mmi_pcie_axi_aruser,
  if_ps_mmi_pcie_axi_awvalid,
  if_ps_mmi_pcie_axi_awid,
  if_ps_mmi_pcie_axi_awaddr,
  if_ps_mmi_pcie_axi_awlen,
  if_ps_mmi_pcie_axi_awsize,
  if_ps_mmi_pcie_axi_awburst,
  if_ps_mmi_pcie_axi_awlock,
  if_ps_mmi_pcie_axi_awcache,
  if_ps_mmi_pcie_axi_awprot,
  if_ps_mmi_pcie_axi_awqos,
  if_ps_mmi_pcie_axi_awuser,
  if_ps_mmi_pcie_axi_wvalid,
  if_ps_mmi_pcie_axi_wlast,
  if_ps_mmi_pcie_axi_wdata,
  if_ps_mmi_pcie_axi_wstrb,
  if_ps_mmi_pcie_axi_wuser,
  if_ps_mmi_pcie_axi_rready,
  if_ps_mmi_pcie_axi_bready,
  if_ps_mmi_pcie_axi_arready,
  if_ps_mmi_pcie_axi_awready,
  if_ps_mmi_pcie_axi_wready,
  if_ps_mmi_pcie_axi_rvalid,
  if_ps_mmi_pcie_axi_rlast,
  if_ps_mmi_pcie_axi_rid,
  if_ps_mmi_pcie_axi_rresp,
  if_ps_mmi_pcie_axi_rdata,
  if_ps_mmi_pcie_axi_ruser,
  if_ps_mmi_pcie_axi_bvalid,
  if_ps_mmi_pcie_axi_bid,
  if_ps_mmi_pcie_axi_bresp,
  if_ps_mmi_pcie_axi_buser,
  if_mmi_ps_pcie_axi_arready,
  if_mmi_ps_pcie_axi_awready,
  if_mmi_ps_pcie_axi_wready,
  if_mmi_ps_pcie_axi_rvalid,
  if_mmi_ps_pcie_axi_rlast,
  if_mmi_ps_pcie_axi_rid,
  if_mmi_ps_pcie_axi_rresp,
  if_mmi_ps_pcie_axi_rdata,
  if_mmi_ps_pcie_axi_ruser,
  if_mmi_ps_pcie_axi_bvalid,
  if_mmi_ps_pcie_axi_bid,
  if_mmi_ps_pcie_axi_bresp,
  if_mmi_ps_pcie_axi_buser,
  if_mmi_ps_pcie_axi_arvalid,
  if_mmi_ps_pcie_axi_arid,
  if_mmi_ps_pcie_axi_araddr,
  if_mmi_ps_pcie_axi_arlen,
  if_mmi_ps_pcie_axi_arsize,
  if_mmi_ps_pcie_axi_arburst,
  if_mmi_ps_pcie_axi_arlock,
  if_mmi_ps_pcie_axi_arcache,
  if_mmi_ps_pcie_axi_arprot,
  if_mmi_ps_pcie_axi_arqos,
  if_mmi_ps_pcie_axi_aruser,
  if_mmi_ps_pcie_axi_awvalid,
  if_mmi_ps_pcie_axi_awid,
  if_mmi_ps_pcie_axi_awaddr,
  if_mmi_ps_pcie_axi_awlen,
  if_mmi_ps_pcie_axi_awsize,
  if_mmi_ps_pcie_axi_awburst,
  if_mmi_ps_pcie_axi_awlock,
  if_mmi_ps_pcie_axi_awcache,
  if_mmi_ps_pcie_axi_awprot,
  if_mmi_ps_pcie_axi_awqos,
  if_mmi_ps_pcie_axi_awuser,
  if_mmi_ps_pcie_axi_wvalid,
  if_mmi_ps_pcie_axi_wlast,
  if_mmi_ps_pcie_axi_wdata,
  if_mmi_ps_pcie_axi_wstrb,
  if_mmi_ps_pcie_axi_wuser,
  if_mmi_ps_pcie_axi_rready,
  if_mmi_ps_pcie_axi_bready,
  if_mmi_ps_merged_axi_arready,
  if_mmi_ps_merged_axi_awready,
  if_mmi_ps_merged_axi_wready,
  if_mmi_ps_merged_axi_rvalid,
  if_mmi_ps_merged_axi_rlast,
  if_mmi_ps_merged_axi_rid,
  if_mmi_ps_merged_axi_rresp,
  if_mmi_ps_merged_axi_rdata,
  if_mmi_ps_merged_axi_ruser,
  if_mmi_ps_merged_axi_bvalid,
  if_mmi_ps_merged_axi_bid,
  if_mmi_ps_merged_axi_bresp,
  if_mmi_ps_merged_axi_buser,
  if_mmi_ps_merged_axi_arvalid,
  if_mmi_ps_merged_axi_arid,
  if_mmi_ps_merged_axi_araddr,
  if_mmi_ps_merged_axi_arlen,
  if_mmi_ps_merged_axi_arsize,
  if_mmi_ps_merged_axi_arburst,
  if_mmi_ps_merged_axi_arlock,
  if_mmi_ps_merged_axi_arcache,
  if_mmi_ps_merged_axi_arprot,
  if_mmi_ps_merged_axi_arqos,
  if_mmi_ps_merged_axi_aruser,
  if_mmi_ps_merged_axi_awvalid,
  if_mmi_ps_merged_axi_awid,
  if_mmi_ps_merged_axi_awaddr,
  if_mmi_ps_merged_axi_awlen,
  if_mmi_ps_merged_axi_awsize,
  if_mmi_ps_merged_axi_awburst,
  if_mmi_ps_merged_axi_awlock,
  if_mmi_ps_merged_axi_awcache,
  if_mmi_ps_merged_axi_awprot,
  if_mmi_ps_merged_axi_awqos,
  if_mmi_ps_merged_axi_awuser,
  if_mmi_ps_merged_axi_wvalid,
  if_mmi_ps_merged_axi_wlast,
  if_mmi_ps_merged_axi_wdata,
  if_mmi_ps_merged_axi_wstrb,
  if_mmi_ps_merged_axi_wuser,
  if_mmi_ps_merged_axi_rready,
  if_mmi_ps_merged_axi_bready,
  if_mmi_ps_dc_axi_arready,
  if_mmi_ps_dc_axi_awready,
  if_mmi_ps_dc_axi_wready,
  if_mmi_ps_dc_axi_rvalid,
  if_mmi_ps_dc_axi_rlast,
  if_mmi_ps_dc_axi_rid,
  if_mmi_ps_dc_axi_rresp,
  if_mmi_ps_dc_axi_rdata,
  if_mmi_ps_dc_axi_ruser,
  if_mmi_ps_dc_axi_bvalid,
  if_mmi_ps_dc_axi_bid,
  if_mmi_ps_dc_axi_bresp,
  if_mmi_ps_dc_axi_buser,
  if_mmi_ps_dc_axi_arvalid,
  if_mmi_ps_dc_axi_arid,
  if_mmi_ps_dc_axi_araddr,
  if_mmi_ps_dc_axi_arlen,
  if_mmi_ps_dc_axi_arsize,
  if_mmi_ps_dc_axi_arburst,
  if_mmi_ps_dc_axi_arlock,
  if_mmi_ps_dc_axi_arcache,
  if_mmi_ps_dc_axi_arprot,
  if_mmi_ps_dc_axi_arqos,
  if_mmi_ps_dc_axi_aruser,
  if_mmi_ps_dc_axi_awvalid,
  if_mmi_ps_dc_axi_awid,
  if_mmi_ps_dc_axi_awaddr,
  if_mmi_ps_dc_axi_awlen,
  if_mmi_ps_dc_axi_awsize,
  if_mmi_ps_dc_axi_awburst,
  if_mmi_ps_dc_axi_awlock,
  if_mmi_ps_dc_axi_awcache,
  if_mmi_ps_dc_axi_awprot,
  if_mmi_ps_dc_axi_awqos,
  if_mmi_ps_dc_axi_awuser,
  if_mmi_ps_dc_axi_wvalid,
  if_mmi_ps_dc_axi_wlast,
  if_mmi_ps_dc_axi_wdata,
  if_mmi_ps_dc_axi_wstrb,
  if_mmi_ps_dc_axi_wuser,
  if_mmi_ps_dc_axi_rready,
  if_mmi_ps_dc_axi_bready,
  if_mmi_ps_gpu_acelite_awready,
  if_mmi_ps_gpu_acelite_wready,
  if_mmi_ps_gpu_acelite_bid,
  if_mmi_ps_gpu_acelite_bresp,
  if_mmi_ps_gpu_acelite_bvalid,
  if_mmi_ps_gpu_acelite_arready,
  if_mmi_ps_gpu_acelite_rid,
  if_mmi_ps_gpu_acelite_rdata,
  if_mmi_ps_gpu_acelite_rvalid,
  if_mmi_ps_gpu_acelite_rlast,
  if_mmi_ps_gpu_acelite_rresp,
  if_mmi_ps_gpu_acelite_awsnoop,
  if_mmi_ps_gpu_acelite_awdomain,
  if_mmi_ps_gpu_acelite_awuser,
  if_mmi_ps_gpu_acelite_awid,
  if_mmi_ps_gpu_acelite_awaddr,
  if_mmi_ps_gpu_acelite_awlen,
  if_mmi_ps_gpu_acelite_awsize,
  if_mmi_ps_gpu_acelite_awburst,
  if_mmi_ps_gpu_acelite_awlock,
  if_mmi_ps_gpu_acelite_awcache,
  if_mmi_ps_gpu_acelite_awprot,
  if_mmi_ps_gpu_acelite_awvalid,
  if_mmi_ps_gpu_acelite_awqos,
  if_mmi_ps_gpu_acelite_wstrb,
  if_mmi_ps_gpu_acelite_wlast,
  if_mmi_ps_gpu_acelite_wdata,
  if_mmi_ps_gpu_acelite_wvalid,
  if_mmi_ps_gpu_acelite_bready,
  if_mmi_ps_gpu_acelite_aruser,
  if_mmi_ps_gpu_acelite_arid,
  if_mmi_ps_gpu_acelite_araddr,
  if_mmi_ps_gpu_acelite_arlen,
  if_mmi_ps_gpu_acelite_arsize,
  if_mmi_ps_gpu_acelite_arburst,
  if_mmi_ps_gpu_acelite_arlock,
  if_mmi_ps_gpu_acelite_arcache,
  if_mmi_ps_gpu_acelite_arprot,
  if_mmi_ps_gpu_acelite_arvalid,
  if_mmi_ps_gpu_acelite_arsnoop,
  if_mmi_ps_gpu_acelite_ardomain,
  if_mmi_ps_gpu_acelite_arqos,
  if_mmi_ps_gpu_acelite_rready,
  pl_ps_mmi_irq0,
  pl_ps_mmi_irq1,
  ps_axi_cfg_clk,
  if_ps_mmi_cfg_axi_arvalid,
  if_ps_mmi_cfg_axi_arid,
  if_ps_mmi_cfg_axi_araddr,
  if_ps_mmi_cfg_axi_arlen,
  if_ps_mmi_cfg_axi_arsize,
  if_ps_mmi_cfg_axi_arburst,
  if_ps_mmi_cfg_axi_arcache,
  if_ps_mmi_cfg_axi_arprot,
  if_ps_mmi_cfg_axi_aruser,
  if_ps_mmi_cfg_axi_awvalid,
  if_ps_mmi_cfg_axi_awid,
  if_ps_mmi_cfg_axi_awaddr,
  if_ps_mmi_cfg_axi_awlen,
  if_ps_mmi_cfg_axi_awsize,
  if_ps_mmi_cfg_axi_awburst,
  if_ps_mmi_cfg_axi_awcache,
  if_ps_mmi_cfg_axi_awprot,
  if_ps_mmi_cfg_axi_awuser,
  if_ps_mmi_cfg_axi_wvalid,
  if_ps_mmi_cfg_axi_wlast,
  if_ps_mmi_cfg_axi_wdata,
  if_ps_mmi_cfg_axi_wstrb,
  if_ps_mmi_cfg_axi_wuser,
  if_ps_mmi_cfg_axi_rready,
  if_ps_mmi_cfg_axi_bready,
  if_ps_mmi_cfg_axi_arready,
  if_ps_mmi_cfg_axi_awready,
  if_ps_mmi_cfg_axi_wready,
  if_ps_mmi_cfg_axi_rvalid,
  if_ps_mmi_cfg_axi_rlast,
  if_ps_mmi_cfg_axi_rid,
  if_ps_mmi_cfg_axi_rresp,
  if_ps_mmi_cfg_axi_rdata,
  if_ps_mmi_cfg_axi_ruser,
  if_ps_mmi_cfg_axi_bvalid,
  if_ps_mmi_cfg_axi_bid,
  if_ps_mmi_cfg_axi_bresp,
  pcie0_perst_n,
  pcie1_perst_n,
  if_ps_mmi_pcsr_pcr_initstate,
  if_ps_mmi_pcsr_pcr_holdstate,
  if_ps_mmi_pcsr_pcr_fabricen,
  if_ps_mmi_pcsr_pcr_mmi_other_scanclr,
  if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr,
  if_mmi_ps_gpu_acelite_awreadychk,
  if_mmi_ps_gpu_acelite_wreadychk,
  if_mmi_ps_gpu_acelite_bvalidchk,
  if_mmi_ps_gpu_acelite_bidchk,
  if_mmi_ps_gpu_acelite_brespchk,
  if_mmi_ps_gpu_acelite_arreadychk,
  if_mmi_ps_gpu_acelite_rvalidchk,
  if_mmi_ps_gpu_acelite_rdatachk,
  if_mmi_ps_gpu_acelite_rrespchk,
  if_mmi_ps_gpu_acelite_rlastchk,
  if_mmi_ps_gpu_acelite_ridchk,
  if_mmi_ps_dc_axi_arreadychk,
  if_mmi_ps_dc_axi_awreadychk,
  if_mmi_ps_dc_axi_wreadychk,
  if_mmi_ps_dc_axi_rvalidchk,
  if_mmi_ps_dc_axi_rdatachk,
  if_mmi_ps_dc_axi_rrespchk,
  if_mmi_ps_dc_axi_rlastchk,
  if_mmi_ps_dc_axi_ruserchk,
  if_mmi_ps_dc_axi_ridchk,
  if_mmi_ps_dc_axi_bvalidchk,
  if_mmi_ps_dc_axi_bidchk,
  if_mmi_ps_dc_axi_brespchk,
  if_mmi_ps_dc_axi_buserchk,
  hsdp_perst_n,
  ps_gt_hsdp_pipeclk,
  ps_gt_hsdp_rxusrclk,
  ps_mmi_dc_t10mode_clk,
  ps_mmi_dc_t10mode_i2s_clk,
  if_ps_gtyp_hsdp_txdata,
  if_ps_gtyp_hsdp_powerdown,
  if_ps_gtyp_hsdp_rxpolarity,
  if_ps_gtyp_hsdp_txdeemph,
  if_ps_gtyp_hsdp_txmargin,
  if_ps_gtyp_hsdp_txswing,
  if_ps_gtyp_hsdp_txprecursor,
  if_ps_gtyp_hsdp_txpostcursor,
  if_ps_gtyp_hsdp_txmaincursor,
  if_ps_gtyp_hsdp_rxtermination,
  if_ps_gtyp_hsdp_txheader,
  if_ps_gtyp_hsdp_txsequence,
  if_ps_gtyp_hsdp_rxgearboxslip,
  if_ps_gtyp_hsdp_rxpcsreset,
  if_pl_gtyp_fti64_dmonfiforeset,
  if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone,
  if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass,
  if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone,
  if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass,
  if_mmi_ps_isr_corr_event,
  if_mmi_ps_isr_uncorr_event,
  if_mmi_ps_isr_misc_event,
  if_mmi_ps_isr_pcie0_misc_event,
  if_mmi_ps_isr_pcie1_misc_event,
  if_mmi_ps_isr_gem_misc_event,
  if_mmi_ps_isr_hdcp_misc_event,
  if_mmi_ps_isr_dp_misc_event,
  if_mmi_ps_isr_dc_misc_event,
  if_mmi_ps_isr_usbdrd_misc_event,
  if_mmi_ps_isr_usbphy_misc_event,
  if_mmi_ps_isr_pcie0_cor_event,
  if_mmi_ps_isr_pcie1_cor_event,
  if_mmi_ps_isr_gem_cor_event,
  if_mmi_ps_isr_dc_cor_event,
  if_mmi_ps_isr_udh_cor_event,
  if_mmi_ps_isr_udh_misc_event,
  if_mmi_ps_isr_gpu_cor_event,
  if_mmi_ps_isr_gpu_misc_event,
  if_mmi_ps_gpu_acelite_awakeup,
  if_mmi_ps_gpu_acelite_awvalidchk,
  if_mmi_ps_gpu_acelite_awidchk,
  if_mmi_ps_gpu_acelite_awaddrchk,
  if_mmi_ps_gpu_acelite_awlenchk,
  if_mmi_ps_gpu_acelite_awctlchk0,
  if_mmi_ps_gpu_acelite_awctlchk1,
  if_mmi_ps_gpu_acelite_awctlchk2,
  if_mmi_ps_gpu_acelite_awuserchk,
  if_mmi_ps_gpu_acelite_wvalidchk,
  if_mmi_ps_gpu_acelite_wdatachk,
  if_mmi_ps_gpu_acelite_wlastchk,
  if_mmi_ps_gpu_acelite_wstrbchk,
  if_mmi_ps_gpu_acelite_breadychk,
  if_mmi_ps_gpu_acelite_arvalidchk,
  if_mmi_ps_gpu_acelite_aridchk,
  if_mmi_ps_gpu_acelite_araddrchk,
  if_mmi_ps_gpu_acelite_arlenchk,
  if_mmi_ps_gpu_acelite_arctlchk0,
  if_mmi_ps_gpu_acelite_arctlchk1,
  if_mmi_ps_gpu_acelite_arctlchk2,
  if_mmi_ps_gpu_acelite_aruserchk,
  if_mmi_ps_gpu_acelite_rreadychk,
  if_mmi_ps_gpu_acelite_awakeupchk,
  if_mmi_ps_dc_axi_arvalidchk,
  if_mmi_ps_dc_axi_aridchk,
  if_mmi_ps_dc_axi_araddrchk,
  if_mmi_ps_dc_axi_arlenchk,
  if_mmi_ps_dc_axi_arctlchk0,
  if_mmi_ps_dc_axi_arctlchk1,
  if_mmi_ps_dc_axi_aruserchk,
  if_mmi_ps_dc_axi_awvalidchk,
  if_mmi_ps_dc_axi_awidchk,
  if_mmi_ps_dc_axi_awaddrchk,
  if_mmi_ps_dc_axi_awlenchk,
  if_mmi_ps_dc_axi_awctlchk0,
  if_mmi_ps_dc_axi_awctlchk1,
  if_mmi_ps_dc_axi_awuserchk,
  if_mmi_ps_dc_axi_wvalidchk,
  if_mmi_ps_dc_axi_wdatachk,
  if_mmi_ps_dc_axi_wstrbchk,
  if_mmi_ps_dc_axi_wlastchk,
  if_mmi_ps_dc_axi_wuserchk,
  if_mmi_ps_dc_axi_rreadychk,
  if_mmi_ps_dc_axi_breadychk,
  gt_ps_hsdp_txoutclk,
  gt_ps_hsdp_rxoutclk,
  mmi_rclk_0,
  if_ps_gtyp_hsdp_rxdata,
  if_ps_gtyp_hsdp_rxdatavalid,
  if_ps_gtyp_hsdp_rxheader,
  if_ps_gtyp_hsdp_rxheadervalid,
  if_ps_gtyp_hsdp_txresetdone,
  if_ps_gtyp_hsdp_rxresetdone,
  if_ps_gtyp_hsdp_phyready,
  if_pl_gtyp_fti64_dmonitorout,
  ps_mmi_ref_clk,
  ps_mmi_dbg_raw_rst_n,
  fpd_mmi_por_n,
  fpx_mmi_topsw_clk,
  ps_mmi_stc_100mhz_clk,
  ps_mmi_stc_cnt_load,
  pspl_mmi_aux_ref_clk,
  fpd_init_vccaux_lvlsh_b,
  ps_tsu_clk,
  ps_gem_tsu_rstn,
  ps_mmi_ext_tsu_timer,
  pspl_mmi_gem_tsu_inc_ctrl,
  ps_mmi_mdio_in,
  lpd_mmi_switch_timeout_cnt,
  mmi_ps_mdc,
  mmi_ps_mdio_en,
  mmi_ps_mdio_out,
  ps_mmi_mio_dp_sink_hpd_i,
  ps_mmi_sysmon_clk,
  pspl_mmi_gt_fti_dmonitor_clk
);

(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 PL0_REF_CLK CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME PL0_REF_CLK, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, INSERT_VIP 0" *)
output wire pl0_ref_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 PL0_RESETN RESET" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME PL0_RESETN, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
output wire pl0_resetn;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fpd_axi_noc0_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME fpd_axi_noc0_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc0_clk, ASSOCIATED_BUSIF FPD_AXI_NOC0, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc0_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC0, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc0_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 0" *)
output wire [15 : 0] fpd_axi_noc0_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWADDR" *)
output wire [63 : 0] fpd_axi_noc0_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWLEN" *)
output wire [7 : 0] fpd_axi_noc0_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWSIZE" *)
output wire [2 : 0] fpd_axi_noc0_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWBURST" *)
output wire [1 : 0] fpd_axi_noc0_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWLOCK" *)
output wire fpd_axi_noc0_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWCACHE" *)
output wire [3 : 0] fpd_axi_noc0_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWPROT" *)
output wire [2 : 0] fpd_axi_noc0_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWVALID" *)
output wire fpd_axi_noc0_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWUSER" *)
output wire [15 : 0] fpd_axi_noc0_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWREADY" *)
input wire fpd_axi_noc0_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WDATA" *)
output wire [127 : 0] fpd_axi_noc0_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WSTRB" *)
output wire [15 : 0] fpd_axi_noc0_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WUSER" *)
output wire [15 : 0] fpd_axi_noc0_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WLAST" *)
output wire fpd_axi_noc0_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WVALID" *)
output wire fpd_axi_noc0_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WREADY" *)
input wire fpd_axi_noc0_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BID" *)
input wire [15 : 0] fpd_axi_noc0_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BRESP" *)
input wire [1 : 0] fpd_axi_noc0_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BVALID" *)
input wire fpd_axi_noc0_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BREADY" *)
output wire fpd_axi_noc0_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARID" *)
output wire [15 : 0] fpd_axi_noc0_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARADDR" *)
output wire [63 : 0] fpd_axi_noc0_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARLEN" *)
output wire [7 : 0] fpd_axi_noc0_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARSIZE" *)
output wire [2 : 0] fpd_axi_noc0_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARBURST" *)
output wire [1 : 0] fpd_axi_noc0_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARLOCK" *)
output wire fpd_axi_noc0_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARCACHE" *)
output wire [3 : 0] fpd_axi_noc0_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARPROT" *)
output wire [2 : 0] fpd_axi_noc0_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARVALID" *)
output wire fpd_axi_noc0_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARUSER" *)
output wire [15 : 0] fpd_axi_noc0_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARREADY" *)
input wire fpd_axi_noc0_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RID" *)
input wire [15 : 0] fpd_axi_noc0_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RDATA" *)
input wire [127 : 0] fpd_axi_noc0_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RRESP" *)
input wire [1 : 0] fpd_axi_noc0_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RLAST" *)
input wire fpd_axi_noc0_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RVALID" *)
input wire fpd_axi_noc0_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RREADY" *)
output wire fpd_axi_noc0_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWQOS" *)
output wire [3 : 0] fpd_axi_noc0_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARQOS" *)
output wire [3 : 0] fpd_axi_noc0_arqos;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fpd_axi_noc1_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME fpd_axi_noc1_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc1_clk, ASSOCIATED_BUSIF FPD_AXI_NOC1, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc1_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC1, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc1_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 1" *)
output wire [15 : 0] fpd_axi_noc1_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWADDR" *)
output wire [63 : 0] fpd_axi_noc1_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWLEN" *)
output wire [7 : 0] fpd_axi_noc1_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWSIZE" *)
output wire [2 : 0] fpd_axi_noc1_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWBURST" *)
output wire [1 : 0] fpd_axi_noc1_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWLOCK" *)
output wire fpd_axi_noc1_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWCACHE" *)
output wire [3 : 0] fpd_axi_noc1_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWPROT" *)
output wire [2 : 0] fpd_axi_noc1_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWVALID" *)
output wire fpd_axi_noc1_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWUSER" *)
output wire [15 : 0] fpd_axi_noc1_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWREADY" *)
input wire fpd_axi_noc1_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WDATA" *)
output wire [127 : 0] fpd_axi_noc1_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WSTRB" *)
output wire [15 : 0] fpd_axi_noc1_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WUSER" *)
output wire [15 : 0] fpd_axi_noc1_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WLAST" *)
output wire fpd_axi_noc1_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WVALID" *)
output wire fpd_axi_noc1_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WREADY" *)
input wire fpd_axi_noc1_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BID" *)
input wire [15 : 0] fpd_axi_noc1_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BRESP" *)
input wire [1 : 0] fpd_axi_noc1_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BVALID" *)
input wire fpd_axi_noc1_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BREADY" *)
output wire fpd_axi_noc1_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARID" *)
output wire [15 : 0] fpd_axi_noc1_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARADDR" *)
output wire [63 : 0] fpd_axi_noc1_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARLEN" *)
output wire [7 : 0] fpd_axi_noc1_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARSIZE" *)
output wire [2 : 0] fpd_axi_noc1_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARBURST" *)
output wire [1 : 0] fpd_axi_noc1_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARLOCK" *)
output wire fpd_axi_noc1_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARCACHE" *)
output wire [3 : 0] fpd_axi_noc1_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARPROT" *)
output wire [2 : 0] fpd_axi_noc1_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARVALID" *)
output wire fpd_axi_noc1_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARUSER" *)
output wire [15 : 0] fpd_axi_noc1_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARREADY" *)
input wire fpd_axi_noc1_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RID" *)
input wire [15 : 0] fpd_axi_noc1_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RDATA" *)
input wire [127 : 0] fpd_axi_noc1_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RRESP" *)
input wire [1 : 0] fpd_axi_noc1_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RLAST" *)
input wire fpd_axi_noc1_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RVALID" *)
input wire fpd_axi_noc1_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RREADY" *)
output wire fpd_axi_noc1_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWQOS" *)
output wire [3 : 0] fpd_axi_noc1_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARQOS" *)
output wire [3 : 0] fpd_axi_noc1_arqos;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fpd_axi_noc2_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME fpd_axi_noc2_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc2_clk, ASSOCIATED_BUSIF FPD_AXI_NOC2, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc2_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC2, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc2_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 2" *)
output wire [15 : 0] fpd_axi_noc2_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWADDR" *)
output wire [63 : 0] fpd_axi_noc2_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWLEN" *)
output wire [7 : 0] fpd_axi_noc2_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWSIZE" *)
output wire [2 : 0] fpd_axi_noc2_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWBURST" *)
output wire [1 : 0] fpd_axi_noc2_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWLOCK" *)
output wire fpd_axi_noc2_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWCACHE" *)
output wire [3 : 0] fpd_axi_noc2_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWPROT" *)
output wire [2 : 0] fpd_axi_noc2_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWVALID" *)
output wire fpd_axi_noc2_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWUSER" *)
output wire [15 : 0] fpd_axi_noc2_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWREADY" *)
input wire fpd_axi_noc2_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WDATA" *)
output wire [127 : 0] fpd_axi_noc2_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WSTRB" *)
output wire [15 : 0] fpd_axi_noc2_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WUSER" *)
output wire [15 : 0] fpd_axi_noc2_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WLAST" *)
output wire fpd_axi_noc2_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WVALID" *)
output wire fpd_axi_noc2_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WREADY" *)
input wire fpd_axi_noc2_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BID" *)
input wire [15 : 0] fpd_axi_noc2_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BRESP" *)
input wire [1 : 0] fpd_axi_noc2_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BVALID" *)
input wire fpd_axi_noc2_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BREADY" *)
output wire fpd_axi_noc2_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARID" *)
output wire [15 : 0] fpd_axi_noc2_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARADDR" *)
output wire [63 : 0] fpd_axi_noc2_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARLEN" *)
output wire [7 : 0] fpd_axi_noc2_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARSIZE" *)
output wire [2 : 0] fpd_axi_noc2_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARBURST" *)
output wire [1 : 0] fpd_axi_noc2_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARLOCK" *)
output wire fpd_axi_noc2_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARCACHE" *)
output wire [3 : 0] fpd_axi_noc2_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARPROT" *)
output wire [2 : 0] fpd_axi_noc2_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARVALID" *)
output wire fpd_axi_noc2_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARUSER" *)
output wire [15 : 0] fpd_axi_noc2_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARREADY" *)
input wire fpd_axi_noc2_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RID" *)
input wire [15 : 0] fpd_axi_noc2_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RDATA" *)
input wire [127 : 0] fpd_axi_noc2_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RRESP" *)
input wire [1 : 0] fpd_axi_noc2_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RLAST" *)
input wire fpd_axi_noc2_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RVALID" *)
input wire fpd_axi_noc2_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RREADY" *)
output wire fpd_axi_noc2_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWQOS" *)
output wire [3 : 0] fpd_axi_noc2_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARQOS" *)
output wire [3 : 0] fpd_axi_noc2_arqos;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fpd_axi_noc3_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME fpd_axi_noc3_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc3_clk, ASSOCIATED_BUSIF FPD_AXI_NOC3, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc3_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC3, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc3_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 3" *)
output wire [15 : 0] fpd_axi_noc3_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWADDR" *)
output wire [63 : 0] fpd_axi_noc3_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWLEN" *)
output wire [7 : 0] fpd_axi_noc3_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWSIZE" *)
output wire [2 : 0] fpd_axi_noc3_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWBURST" *)
output wire [1 : 0] fpd_axi_noc3_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWLOCK" *)
output wire fpd_axi_noc3_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWCACHE" *)
output wire [3 : 0] fpd_axi_noc3_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWPROT" *)
output wire [2 : 0] fpd_axi_noc3_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWVALID" *)
output wire fpd_axi_noc3_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWUSER" *)
output wire [15 : 0] fpd_axi_noc3_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWREADY" *)
input wire fpd_axi_noc3_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WDATA" *)
output wire [127 : 0] fpd_axi_noc3_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WSTRB" *)
output wire [15 : 0] fpd_axi_noc3_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WUSER" *)
output wire [15 : 0] fpd_axi_noc3_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WLAST" *)
output wire fpd_axi_noc3_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WVALID" *)
output wire fpd_axi_noc3_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WREADY" *)
input wire fpd_axi_noc3_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BID" *)
input wire [15 : 0] fpd_axi_noc3_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BRESP" *)
input wire [1 : 0] fpd_axi_noc3_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BVALID" *)
input wire fpd_axi_noc3_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BREADY" *)
output wire fpd_axi_noc3_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARID" *)
output wire [15 : 0] fpd_axi_noc3_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARADDR" *)
output wire [63 : 0] fpd_axi_noc3_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARLEN" *)
output wire [7 : 0] fpd_axi_noc3_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARSIZE" *)
output wire [2 : 0] fpd_axi_noc3_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARBURST" *)
output wire [1 : 0] fpd_axi_noc3_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARLOCK" *)
output wire fpd_axi_noc3_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARCACHE" *)
output wire [3 : 0] fpd_axi_noc3_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARPROT" *)
output wire [2 : 0] fpd_axi_noc3_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARVALID" *)
output wire fpd_axi_noc3_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARUSER" *)
output wire [15 : 0] fpd_axi_noc3_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARREADY" *)
input wire fpd_axi_noc3_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RID" *)
input wire [15 : 0] fpd_axi_noc3_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RDATA" *)
input wire [127 : 0] fpd_axi_noc3_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RRESP" *)
input wire [1 : 0] fpd_axi_noc3_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RLAST" *)
input wire fpd_axi_noc3_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RVALID" *)
input wire fpd_axi_noc3_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RREADY" *)
output wire fpd_axi_noc3_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWQOS" *)
output wire [3 : 0] fpd_axi_noc3_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARQOS" *)
output wire [3 : 0] fpd_axi_noc3_arqos;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fpd_axi_noc4_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME fpd_axi_noc4_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc4_clk, ASSOCIATED_BUSIF FPD_AXI_NOC4, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc4_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC4, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc4_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 4" *)
output wire [15 : 0] fpd_axi_noc4_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWADDR" *)
output wire [63 : 0] fpd_axi_noc4_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWLEN" *)
output wire [7 : 0] fpd_axi_noc4_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWSIZE" *)
output wire [2 : 0] fpd_axi_noc4_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWBURST" *)
output wire [1 : 0] fpd_axi_noc4_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWLOCK" *)
output wire fpd_axi_noc4_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWCACHE" *)
output wire [3 : 0] fpd_axi_noc4_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWPROT" *)
output wire [2 : 0] fpd_axi_noc4_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWVALID" *)
output wire fpd_axi_noc4_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWUSER" *)
output wire [15 : 0] fpd_axi_noc4_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWREADY" *)
input wire fpd_axi_noc4_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WDATA" *)
output wire [127 : 0] fpd_axi_noc4_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WSTRB" *)
output wire [15 : 0] fpd_axi_noc4_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WUSER" *)
output wire [15 : 0] fpd_axi_noc4_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WLAST" *)
output wire fpd_axi_noc4_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WVALID" *)
output wire fpd_axi_noc4_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WREADY" *)
input wire fpd_axi_noc4_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BID" *)
input wire [15 : 0] fpd_axi_noc4_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BRESP" *)
input wire [1 : 0] fpd_axi_noc4_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BVALID" *)
input wire fpd_axi_noc4_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BREADY" *)
output wire fpd_axi_noc4_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARID" *)
output wire [15 : 0] fpd_axi_noc4_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARADDR" *)
output wire [63 : 0] fpd_axi_noc4_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARLEN" *)
output wire [7 : 0] fpd_axi_noc4_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARSIZE" *)
output wire [2 : 0] fpd_axi_noc4_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARBURST" *)
output wire [1 : 0] fpd_axi_noc4_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARLOCK" *)
output wire fpd_axi_noc4_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARCACHE" *)
output wire [3 : 0] fpd_axi_noc4_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARPROT" *)
output wire [2 : 0] fpd_axi_noc4_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARVALID" *)
output wire fpd_axi_noc4_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARUSER" *)
output wire [15 : 0] fpd_axi_noc4_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARREADY" *)
input wire fpd_axi_noc4_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RID" *)
input wire [15 : 0] fpd_axi_noc4_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RDATA" *)
input wire [127 : 0] fpd_axi_noc4_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RRESP" *)
input wire [1 : 0] fpd_axi_noc4_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RLAST" *)
input wire fpd_axi_noc4_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RVALID" *)
input wire fpd_axi_noc4_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RREADY" *)
output wire fpd_axi_noc4_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWQOS" *)
output wire [3 : 0] fpd_axi_noc4_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARQOS" *)
output wire [3 : 0] fpd_axi_noc4_arqos;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fpd_axi_noc5_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME fpd_axi_noc5_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc5_clk, ASSOCIATED_BUSIF FPD_AXI_NOC5, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc5_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC5, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc5_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 5" *)
output wire [15 : 0] fpd_axi_noc5_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWADDR" *)
output wire [63 : 0] fpd_axi_noc5_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWLEN" *)
output wire [7 : 0] fpd_axi_noc5_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWSIZE" *)
output wire [2 : 0] fpd_axi_noc5_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWBURST" *)
output wire [1 : 0] fpd_axi_noc5_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWLOCK" *)
output wire fpd_axi_noc5_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWCACHE" *)
output wire [3 : 0] fpd_axi_noc5_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWPROT" *)
output wire [2 : 0] fpd_axi_noc5_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWVALID" *)
output wire fpd_axi_noc5_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWUSER" *)
output wire [15 : 0] fpd_axi_noc5_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWREADY" *)
input wire fpd_axi_noc5_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WDATA" *)
output wire [127 : 0] fpd_axi_noc5_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WSTRB" *)
output wire [15 : 0] fpd_axi_noc5_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WUSER" *)
output wire [15 : 0] fpd_axi_noc5_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WLAST" *)
output wire fpd_axi_noc5_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WVALID" *)
output wire fpd_axi_noc5_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WREADY" *)
input wire fpd_axi_noc5_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BID" *)
input wire [15 : 0] fpd_axi_noc5_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BRESP" *)
input wire [1 : 0] fpd_axi_noc5_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BVALID" *)
input wire fpd_axi_noc5_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BREADY" *)
output wire fpd_axi_noc5_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARID" *)
output wire [15 : 0] fpd_axi_noc5_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARADDR" *)
output wire [63 : 0] fpd_axi_noc5_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARLEN" *)
output wire [7 : 0] fpd_axi_noc5_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARSIZE" *)
output wire [2 : 0] fpd_axi_noc5_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARBURST" *)
output wire [1 : 0] fpd_axi_noc5_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARLOCK" *)
output wire fpd_axi_noc5_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARCACHE" *)
output wire [3 : 0] fpd_axi_noc5_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARPROT" *)
output wire [2 : 0] fpd_axi_noc5_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARVALID" *)
output wire fpd_axi_noc5_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARUSER" *)
output wire [15 : 0] fpd_axi_noc5_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARREADY" *)
input wire fpd_axi_noc5_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RID" *)
input wire [15 : 0] fpd_axi_noc5_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RDATA" *)
input wire [127 : 0] fpd_axi_noc5_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RRESP" *)
input wire [1 : 0] fpd_axi_noc5_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RLAST" *)
input wire fpd_axi_noc5_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RVALID" *)
input wire fpd_axi_noc5_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RREADY" *)
output wire fpd_axi_noc5_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWQOS" *)
output wire [3 : 0] fpd_axi_noc5_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARQOS" *)
output wire [3 : 0] fpd_axi_noc5_arqos;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fpd_axi_noc6_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME fpd_axi_noc6_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc6_clk, ASSOCIATED_BUSIF FPD_AXI_NOC6, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc6_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC6, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc6_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 6" *)
output wire [15 : 0] fpd_axi_noc6_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWADDR" *)
output wire [63 : 0] fpd_axi_noc6_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWLEN" *)
output wire [7 : 0] fpd_axi_noc6_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWSIZE" *)
output wire [2 : 0] fpd_axi_noc6_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWBURST" *)
output wire [1 : 0] fpd_axi_noc6_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWLOCK" *)
output wire fpd_axi_noc6_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWCACHE" *)
output wire [3 : 0] fpd_axi_noc6_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWPROT" *)
output wire [2 : 0] fpd_axi_noc6_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWVALID" *)
output wire fpd_axi_noc6_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWUSER" *)
output wire [15 : 0] fpd_axi_noc6_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWREADY" *)
input wire fpd_axi_noc6_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WDATA" *)
output wire [127 : 0] fpd_axi_noc6_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WSTRB" *)
output wire [15 : 0] fpd_axi_noc6_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WUSER" *)
output wire [15 : 0] fpd_axi_noc6_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WLAST" *)
output wire fpd_axi_noc6_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WVALID" *)
output wire fpd_axi_noc6_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WREADY" *)
input wire fpd_axi_noc6_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BID" *)
input wire [15 : 0] fpd_axi_noc6_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BRESP" *)
input wire [1 : 0] fpd_axi_noc6_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BVALID" *)
input wire fpd_axi_noc6_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BREADY" *)
output wire fpd_axi_noc6_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARID" *)
output wire [15 : 0] fpd_axi_noc6_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARADDR" *)
output wire [63 : 0] fpd_axi_noc6_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARLEN" *)
output wire [7 : 0] fpd_axi_noc6_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARSIZE" *)
output wire [2 : 0] fpd_axi_noc6_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARBURST" *)
output wire [1 : 0] fpd_axi_noc6_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARLOCK" *)
output wire fpd_axi_noc6_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARCACHE" *)
output wire [3 : 0] fpd_axi_noc6_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARPROT" *)
output wire [2 : 0] fpd_axi_noc6_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARVALID" *)
output wire fpd_axi_noc6_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARUSER" *)
output wire [15 : 0] fpd_axi_noc6_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARREADY" *)
input wire fpd_axi_noc6_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RID" *)
input wire [15 : 0] fpd_axi_noc6_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RDATA" *)
input wire [127 : 0] fpd_axi_noc6_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RRESP" *)
input wire [1 : 0] fpd_axi_noc6_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RLAST" *)
input wire fpd_axi_noc6_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RVALID" *)
input wire fpd_axi_noc6_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RREADY" *)
output wire fpd_axi_noc6_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWQOS" *)
output wire [3 : 0] fpd_axi_noc6_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARQOS" *)
output wire [3 : 0] fpd_axi_noc6_arqos;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fpd_axi_noc7_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME fpd_axi_noc7_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc7_clk, ASSOCIATED_BUSIF FPD_AXI_NOC7, INSERT_VIP 0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *)
output wire fpd_axi_noc7_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC7, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpd_axi_noc7_clk, NUM_READ_THRE\
ADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_cci, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, INDEX 7" *)
output wire [15 : 0] fpd_axi_noc7_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWADDR" *)
output wire [63 : 0] fpd_axi_noc7_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWLEN" *)
output wire [7 : 0] fpd_axi_noc7_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWSIZE" *)
output wire [2 : 0] fpd_axi_noc7_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWBURST" *)
output wire [1 : 0] fpd_axi_noc7_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWLOCK" *)
output wire fpd_axi_noc7_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWCACHE" *)
output wire [3 : 0] fpd_axi_noc7_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWPROT" *)
output wire [2 : 0] fpd_axi_noc7_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWVALID" *)
output wire fpd_axi_noc7_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWUSER" *)
output wire [15 : 0] fpd_axi_noc7_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWREADY" *)
input wire fpd_axi_noc7_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WDATA" *)
output wire [127 : 0] fpd_axi_noc7_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WSTRB" *)
output wire [15 : 0] fpd_axi_noc7_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WUSER" *)
output wire [15 : 0] fpd_axi_noc7_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WLAST" *)
output wire fpd_axi_noc7_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WVALID" *)
output wire fpd_axi_noc7_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WREADY" *)
input wire fpd_axi_noc7_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BID" *)
input wire [15 : 0] fpd_axi_noc7_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BRESP" *)
input wire [1 : 0] fpd_axi_noc7_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BVALID" *)
input wire fpd_axi_noc7_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BREADY" *)
output wire fpd_axi_noc7_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARID" *)
output wire [15 : 0] fpd_axi_noc7_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARADDR" *)
output wire [63 : 0] fpd_axi_noc7_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARLEN" *)
output wire [7 : 0] fpd_axi_noc7_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARSIZE" *)
output wire [2 : 0] fpd_axi_noc7_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARBURST" *)
output wire [1 : 0] fpd_axi_noc7_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARLOCK" *)
output wire fpd_axi_noc7_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARCACHE" *)
output wire [3 : 0] fpd_axi_noc7_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARPROT" *)
output wire [2 : 0] fpd_axi_noc7_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARVALID" *)
output wire fpd_axi_noc7_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARUSER" *)
output wire [15 : 0] fpd_axi_noc7_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARREADY" *)
input wire fpd_axi_noc7_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RID" *)
input wire [15 : 0] fpd_axi_noc7_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RDATA" *)
input wire [127 : 0] fpd_axi_noc7_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RRESP" *)
input wire [1 : 0] fpd_axi_noc7_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RLAST" *)
input wire fpd_axi_noc7_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RVALID" *)
input wire fpd_axi_noc7_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RREADY" *)
output wire fpd_axi_noc7_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWQOS" *)
output wire [3 : 0] fpd_axi_noc7_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARQOS" *)
output wire [3 : 0] fpd_axi_noc7_arqos;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 lpd_axi_noc0_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME lpd_axi_noc0_clk, FREQ_HZ 874991272, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_lpd_axi_noc0_clk, ASSOCIATED_BUSIF LPD_AXI_NOC0, INSERT_VIP 0, PHYSICAL_CHANNEL PS_RPU_TO_NOC_NMU" *)
output wire lpd_axi_noc0_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME LPD_AXI_NOC0, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_lpd_axi_noc0_clk, NUM_READ_THREA\
DS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_rpu, PHYSICAL_CHANNEL PS_RPU_TO_NOC_NMU, INDEX 0" *)
output wire [15 : 0] lpd_axi_noc0_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWADDR" *)
output wire [63 : 0] lpd_axi_noc0_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWLEN" *)
output wire [7 : 0] lpd_axi_noc0_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWSIZE" *)
output wire [2 : 0] lpd_axi_noc0_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWBURST" *)
output wire [1 : 0] lpd_axi_noc0_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWLOCK" *)
output wire lpd_axi_noc0_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWCACHE" *)
output wire [3 : 0] lpd_axi_noc0_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWPROT" *)
output wire [2 : 0] lpd_axi_noc0_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWVALID" *)
output wire lpd_axi_noc0_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWUSER" *)
output wire [15 : 0] lpd_axi_noc0_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWREADY" *)
input wire lpd_axi_noc0_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WDATA" *)
output wire [127 : 0] lpd_axi_noc0_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WSTRB" *)
output wire [15 : 0] lpd_axi_noc0_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WLAST" *)
output wire lpd_axi_noc0_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WVALID" *)
output wire lpd_axi_noc0_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WREADY" *)
input wire lpd_axi_noc0_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BID" *)
input wire [15 : 0] lpd_axi_noc0_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BRESP" *)
input wire [1 : 0] lpd_axi_noc0_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BVALID" *)
input wire lpd_axi_noc0_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BREADY" *)
output wire lpd_axi_noc0_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARID" *)
output wire [15 : 0] lpd_axi_noc0_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARADDR" *)
output wire [63 : 0] lpd_axi_noc0_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARLEN" *)
output wire [7 : 0] lpd_axi_noc0_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARSIZE" *)
output wire [2 : 0] lpd_axi_noc0_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARBURST" *)
output wire [1 : 0] lpd_axi_noc0_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARLOCK" *)
output wire lpd_axi_noc0_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARCACHE" *)
output wire [3 : 0] lpd_axi_noc0_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARPROT" *)
output wire [2 : 0] lpd_axi_noc0_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARVALID" *)
output wire lpd_axi_noc0_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARUSER" *)
output wire [15 : 0] lpd_axi_noc0_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARREADY" *)
input wire lpd_axi_noc0_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RID" *)
input wire [15 : 0] lpd_axi_noc0_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RDATA" *)
input wire [127 : 0] lpd_axi_noc0_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RRESP" *)
input wire [1 : 0] lpd_axi_noc0_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RLAST" *)
input wire lpd_axi_noc0_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RVALID" *)
input wire lpd_axi_noc0_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RREADY" *)
output wire lpd_axi_noc0_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWQOS" *)
output wire [3 : 0] lpd_axi_noc0_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARQOS" *)
output wire [3 : 0] lpd_axi_noc0_arqos;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pmc_axi_noc0_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pmc_axi_noc0_clk, FREQ_HZ 460000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pmc_axi_noc0_clk, ASSOCIATED_BUSIF PMC_AXI_NOC0, INSERT_VIP 0, PHYSICAL_CHANNEL PS_PMC_TO_NOC_NMU" *)
output wire pmc_axi_noc0_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARADDR" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME PMC_AXI_NOC0, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 16, RUSER_WIDTH 16, BUSER_WIDTH 16, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pmc_axi_noc0_clk, NUM_READ_TH\
READS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, CATEGORY noc, MY_CATEGORY ps_pmc, PHYSICAL_CHANNEL PS_PMC_TO_NOC_NMU, INDEX 0" *)
output wire [63 : 0] pmc_axi_noc0_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARBURST" *)
output wire [1 : 0] pmc_axi_noc0_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARCACHE" *)
output wire [3 : 0] pmc_axi_noc0_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARID" *)
output wire [15 : 0] pmc_axi_noc0_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARLEN" *)
output wire [7 : 0] pmc_axi_noc0_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARLOCK" *)
output wire pmc_axi_noc0_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARPROT" *)
output wire [2 : 0] pmc_axi_noc0_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARQOS" *)
output wire [3 : 0] pmc_axi_noc0_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARREGION" *)
output wire [3 : 0] pmc_axi_noc0_arregion;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARSIZE" *)
output wire [2 : 0] pmc_axi_noc0_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARUSER" *)
output wire [15 : 0] pmc_axi_noc0_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARVALID" *)
output wire pmc_axi_noc0_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWADDR" *)
output wire [63 : 0] pmc_axi_noc0_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWBURST" *)
output wire [1 : 0] pmc_axi_noc0_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWCACHE" *)
output wire [3 : 0] pmc_axi_noc0_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWID" *)
output wire [15 : 0] pmc_axi_noc0_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWLEN" *)
output wire [7 : 0] pmc_axi_noc0_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWLOCK" *)
output wire pmc_axi_noc0_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWPROT" *)
output wire [2 : 0] pmc_axi_noc0_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWQOS" *)
output wire [3 : 0] pmc_axi_noc0_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWREGION" *)
output wire [3 : 0] pmc_axi_noc0_awregion;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWSIZE" *)
output wire [2 : 0] pmc_axi_noc0_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWUSER" *)
output wire [15 : 0] pmc_axi_noc0_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWVALID" *)
output wire pmc_axi_noc0_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BREADY" *)
output wire pmc_axi_noc0_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RREADY" *)
output wire pmc_axi_noc0_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WDATA" *)
output wire [127 : 0] pmc_axi_noc0_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WID" *)
output wire [15 : 0] pmc_axi_noc0_wid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WLAST" *)
output wire pmc_axi_noc0_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WSTRB" *)
output wire [15 : 0] pmc_axi_noc0_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WUSER" *)
output wire [15 : 0] pmc_axi_noc0_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WVALID" *)
output wire pmc_axi_noc0_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARREADY" *)
input wire pmc_axi_noc0_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWREADY" *)
input wire pmc_axi_noc0_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BID" *)
input wire [15 : 0] pmc_axi_noc0_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BRESP" *)
input wire [1 : 0] pmc_axi_noc0_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BUSER" *)
input wire [15 : 0] pmc_axi_noc0_buser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BVALID" *)
input wire pmc_axi_noc0_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RDATA" *)
input wire [127 : 0] pmc_axi_noc0_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RID" *)
input wire [15 : 0] pmc_axi_noc0_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RLAST" *)
input wire pmc_axi_noc0_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RRESP" *)
input wire [1 : 0] pmc_axi_noc0_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RUSER" *)
input wire [15 : 0] pmc_axi_noc0_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RVALID" *)
input wire pmc_axi_noc0_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WREADY" *)
input wire pmc_axi_noc0_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARVALID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME PCIE_OUTBOUND, DATA_WIDTH 256, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 12, ADDR_WIDTH 52, AWUSER_WIDTH 32, ARUSER_WIDTH 32, WUSER_WIDTH 34, RUSER_WIDTH 34, BUSER_WIDTH 1, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYT\
E 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
output wire if_ps_mmi_pcie_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARID" *)
output wire [11 : 0] if_ps_mmi_pcie_axi_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARADDR" *)
output wire [51 : 0] if_ps_mmi_pcie_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARLEN" *)
output wire [7 : 0] if_ps_mmi_pcie_axi_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARSIZE" *)
output wire [2 : 0] if_ps_mmi_pcie_axi_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARBURST" *)
output wire [1 : 0] if_ps_mmi_pcie_axi_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARLOCK" *)
output wire if_ps_mmi_pcie_axi_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARCACHE" *)
output wire [3 : 0] if_ps_mmi_pcie_axi_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARPROT" *)
output wire [2 : 0] if_ps_mmi_pcie_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARQOS" *)
output wire [3 : 0] if_ps_mmi_pcie_axi_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARUSER" *)
output wire [31 : 0] if_ps_mmi_pcie_axi_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWVALID" *)
output wire if_ps_mmi_pcie_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWID" *)
output wire [11 : 0] if_ps_mmi_pcie_axi_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWADDR" *)
output wire [51 : 0] if_ps_mmi_pcie_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWLEN" *)
output wire [7 : 0] if_ps_mmi_pcie_axi_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWSIZE" *)
output wire [2 : 0] if_ps_mmi_pcie_axi_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWBURST" *)
output wire [1 : 0] if_ps_mmi_pcie_axi_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWLOCK" *)
output wire if_ps_mmi_pcie_axi_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWCACHE" *)
output wire [3 : 0] if_ps_mmi_pcie_axi_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWPROT" *)
output wire [2 : 0] if_ps_mmi_pcie_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWQOS" *)
output wire [3 : 0] if_ps_mmi_pcie_axi_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWUSER" *)
output wire [31 : 0] if_ps_mmi_pcie_axi_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WVALID" *)
output wire if_ps_mmi_pcie_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WLAST" *)
output wire if_ps_mmi_pcie_axi_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WDATA" *)
output wire [255 : 0] if_ps_mmi_pcie_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WSTRB" *)
output wire [31 : 0] if_ps_mmi_pcie_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WUSER" *)
output wire [33 : 0] if_ps_mmi_pcie_axi_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RREADY" *)
output wire if_ps_mmi_pcie_axi_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND BREADY" *)
output wire if_ps_mmi_pcie_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARREADY" *)
input wire if_ps_mmi_pcie_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWREADY" *)
input wire if_ps_mmi_pcie_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WREADY" *)
input wire if_ps_mmi_pcie_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RVALID" *)
input wire if_ps_mmi_pcie_axi_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RLAST" *)
input wire if_ps_mmi_pcie_axi_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RID" *)
input wire [11 : 0] if_ps_mmi_pcie_axi_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RRESP" *)
input wire [1 : 0] if_ps_mmi_pcie_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RDATA" *)
input wire [255 : 0] if_ps_mmi_pcie_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RUSER" *)
input wire [33 : 0] if_ps_mmi_pcie_axi_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND BVALID" *)
input wire if_ps_mmi_pcie_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND BID" *)
input wire [11 : 0] if_ps_mmi_pcie_axi_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND BRESP" *)
input wire [1 : 0] if_ps_mmi_pcie_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND BUSER" *)
input wire if_ps_mmi_pcie_axi_buser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARREADY" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME PCIE_INBOUND, DATA_WIDTH 256, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 12, ADDR_WIDTH 52, AWUSER_WIDTH 57, ARUSER_WIDTH 57, WUSER_WIDTH 4, RUSER_WIDTH 4, BUSER_WIDTH 1, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0\
, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
output wire if_mmi_ps_pcie_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWREADY" *)
output wire if_mmi_ps_pcie_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WREADY" *)
output wire if_mmi_ps_pcie_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RVALID" *)
output wire if_mmi_ps_pcie_axi_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RLAST" *)
output wire if_mmi_ps_pcie_axi_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RID" *)
output wire [11 : 0] if_mmi_ps_pcie_axi_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RRESP" *)
output wire [1 : 0] if_mmi_ps_pcie_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RDATA" *)
output wire [255 : 0] if_mmi_ps_pcie_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RUSER" *)
output wire [3 : 0] if_mmi_ps_pcie_axi_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND BVALID" *)
output wire if_mmi_ps_pcie_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND BID" *)
output wire [11 : 0] if_mmi_ps_pcie_axi_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND BRESP" *)
output wire [1 : 0] if_mmi_ps_pcie_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND BUSER" *)
output wire if_mmi_ps_pcie_axi_buser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARVALID" *)
input wire if_mmi_ps_pcie_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARID" *)
input wire [11 : 0] if_mmi_ps_pcie_axi_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARADDR" *)
input wire [51 : 0] if_mmi_ps_pcie_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARLEN" *)
input wire [7 : 0] if_mmi_ps_pcie_axi_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARSIZE" *)
input wire [2 : 0] if_mmi_ps_pcie_axi_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARBURST" *)
input wire [1 : 0] if_mmi_ps_pcie_axi_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARLOCK" *)
input wire if_mmi_ps_pcie_axi_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARCACHE" *)
input wire [3 : 0] if_mmi_ps_pcie_axi_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARPROT" *)
input wire [2 : 0] if_mmi_ps_pcie_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARQOS" *)
input wire [3 : 0] if_mmi_ps_pcie_axi_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARUSER" *)
input wire [56 : 0] if_mmi_ps_pcie_axi_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWVALID" *)
input wire if_mmi_ps_pcie_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWID" *)
input wire [11 : 0] if_mmi_ps_pcie_axi_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWADDR" *)
input wire [51 : 0] if_mmi_ps_pcie_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWLEN" *)
input wire [7 : 0] if_mmi_ps_pcie_axi_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWSIZE" *)
input wire [2 : 0] if_mmi_ps_pcie_axi_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWBURST" *)
input wire [1 : 0] if_mmi_ps_pcie_axi_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWLOCK" *)
input wire if_mmi_ps_pcie_axi_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWCACHE" *)
input wire [3 : 0] if_mmi_ps_pcie_axi_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWPROT" *)
input wire [2 : 0] if_mmi_ps_pcie_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWQOS" *)
input wire [3 : 0] if_mmi_ps_pcie_axi_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWUSER" *)
input wire [56 : 0] if_mmi_ps_pcie_axi_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WVALID" *)
input wire if_mmi_ps_pcie_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WLAST" *)
input wire if_mmi_ps_pcie_axi_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WDATA" *)
input wire [255 : 0] if_mmi_ps_pcie_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WSTRB" *)
input wire [31 : 0] if_mmi_ps_pcie_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WUSER" *)
input wire [3 : 0] if_mmi_ps_pcie_axi_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RREADY" *)
input wire if_mmi_ps_pcie_axi_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND BREADY" *)
input wire if_mmi_ps_pcie_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARREADY" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME USB_GEM_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 12, ADDR_WIDTH 52, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 18, RUSER_WIDTH 18, BUSER_WIDTH 1, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE \
0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
output wire if_mmi_ps_merged_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWREADY" *)
output wire if_mmi_ps_merged_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WREADY" *)
output wire if_mmi_ps_merged_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RVALID" *)
output wire if_mmi_ps_merged_axi_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RLAST" *)
output wire if_mmi_ps_merged_axi_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RID" *)
output wire [11 : 0] if_mmi_ps_merged_axi_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RRESP" *)
output wire [1 : 0] if_mmi_ps_merged_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RDATA" *)
output wire [127 : 0] if_mmi_ps_merged_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RUSER" *)
output wire [17 : 0] if_mmi_ps_merged_axi_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI BVALID" *)
output wire if_mmi_ps_merged_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI BID" *)
output wire [11 : 0] if_mmi_ps_merged_axi_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI BRESP" *)
output wire [1 : 0] if_mmi_ps_merged_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI BUSER" *)
output wire if_mmi_ps_merged_axi_buser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARVALID" *)
input wire if_mmi_ps_merged_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARID" *)
input wire [11 : 0] if_mmi_ps_merged_axi_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARADDR" *)
input wire [51 : 0] if_mmi_ps_merged_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARLEN" *)
input wire [7 : 0] if_mmi_ps_merged_axi_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARSIZE" *)
input wire [2 : 0] if_mmi_ps_merged_axi_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARBURST" *)
input wire [1 : 0] if_mmi_ps_merged_axi_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARLOCK" *)
input wire if_mmi_ps_merged_axi_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARCACHE" *)
input wire [3 : 0] if_mmi_ps_merged_axi_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARPROT" *)
input wire [2 : 0] if_mmi_ps_merged_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARQOS" *)
input wire [3 : 0] if_mmi_ps_merged_axi_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARUSER" *)
input wire [15 : 0] if_mmi_ps_merged_axi_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWVALID" *)
input wire if_mmi_ps_merged_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWID" *)
input wire [11 : 0] if_mmi_ps_merged_axi_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWADDR" *)
input wire [51 : 0] if_mmi_ps_merged_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWLEN" *)
input wire [7 : 0] if_mmi_ps_merged_axi_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWSIZE" *)
input wire [2 : 0] if_mmi_ps_merged_axi_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWBURST" *)
input wire [1 : 0] if_mmi_ps_merged_axi_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWLOCK" *)
input wire if_mmi_ps_merged_axi_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWCACHE" *)
input wire [3 : 0] if_mmi_ps_merged_axi_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWPROT" *)
input wire [2 : 0] if_mmi_ps_merged_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWQOS" *)
input wire [3 : 0] if_mmi_ps_merged_axi_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWUSER" *)
input wire [15 : 0] if_mmi_ps_merged_axi_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WVALID" *)
input wire if_mmi_ps_merged_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WLAST" *)
input wire if_mmi_ps_merged_axi_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WDATA" *)
input wire [127 : 0] if_mmi_ps_merged_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WSTRB" *)
input wire [15 : 0] if_mmi_ps_merged_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WUSER" *)
input wire [17 : 0] if_mmi_ps_merged_axi_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RREADY" *)
input wire if_mmi_ps_merged_axi_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI BREADY" *)
input wire if_mmi_ps_merged_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARREADY" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DC_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 12, ADDR_WIDTH 52, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 2, RUSER_WIDTH 2, BUSER_WIDTH 1, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSE\
R_BITS_PER_BYTE 0, INSERT_VIP 0" *)
output wire if_mmi_ps_dc_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWREADY" *)
output wire if_mmi_ps_dc_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WREADY" *)
output wire if_mmi_ps_dc_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RVALID" *)
output wire if_mmi_ps_dc_axi_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RLAST" *)
output wire if_mmi_ps_dc_axi_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RID" *)
output wire [11 : 0] if_mmi_ps_dc_axi_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RRESP" *)
output wire [1 : 0] if_mmi_ps_dc_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RDATA" *)
output wire [127 : 0] if_mmi_ps_dc_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RUSER" *)
output wire [1 : 0] if_mmi_ps_dc_axi_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI BVALID" *)
output wire if_mmi_ps_dc_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI BID" *)
output wire [11 : 0] if_mmi_ps_dc_axi_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI BRESP" *)
output wire [1 : 0] if_mmi_ps_dc_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI BUSER" *)
output wire if_mmi_ps_dc_axi_buser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARVALID" *)
input wire if_mmi_ps_dc_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARID" *)
input wire [11 : 0] if_mmi_ps_dc_axi_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARADDR" *)
input wire [51 : 0] if_mmi_ps_dc_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARLEN" *)
input wire [7 : 0] if_mmi_ps_dc_axi_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARSIZE" *)
input wire [2 : 0] if_mmi_ps_dc_axi_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARBURST" *)
input wire [1 : 0] if_mmi_ps_dc_axi_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARLOCK" *)
input wire if_mmi_ps_dc_axi_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARCACHE" *)
input wire [3 : 0] if_mmi_ps_dc_axi_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARPROT" *)
input wire [2 : 0] if_mmi_ps_dc_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARQOS" *)
input wire [3 : 0] if_mmi_ps_dc_axi_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARUSER" *)
input wire [15 : 0] if_mmi_ps_dc_axi_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWVALID" *)
input wire if_mmi_ps_dc_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWID" *)
input wire [11 : 0] if_mmi_ps_dc_axi_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWADDR" *)
input wire [51 : 0] if_mmi_ps_dc_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWLEN" *)
input wire [7 : 0] if_mmi_ps_dc_axi_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWSIZE" *)
input wire [2 : 0] if_mmi_ps_dc_axi_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWBURST" *)
input wire [1 : 0] if_mmi_ps_dc_axi_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWLOCK" *)
input wire if_mmi_ps_dc_axi_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWCACHE" *)
input wire [3 : 0] if_mmi_ps_dc_axi_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWPROT" *)
input wire [2 : 0] if_mmi_ps_dc_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWQOS" *)
input wire [3 : 0] if_mmi_ps_dc_axi_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWUSER" *)
input wire [15 : 0] if_mmi_ps_dc_axi_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WVALID" *)
input wire if_mmi_ps_dc_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WLAST" *)
input wire if_mmi_ps_dc_axi_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WDATA" *)
input wire [127 : 0] if_mmi_ps_dc_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WSTRB" *)
input wire [15 : 0] if_mmi_ps_dc_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WUSER" *)
input wire [1 : 0] if_mmi_ps_dc_axi_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RREADY" *)
input wire if_mmi_ps_dc_axi_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI BREADY" *)
input wire if_mmi_ps_dc_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWREADY" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME GPU_ACELITE, DATA_WIDTH 32, PROTOCOL ACE4, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 40, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 256, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUS\
ER_BITS_PER_BYTE 0" *)
output wire if_mmi_ps_gpu_acelite_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE WREADY" *)
output wire if_mmi_ps_gpu_acelite_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE BID" *)
output wire [5 : 0] if_mmi_ps_gpu_acelite_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE BRESP" *)
output wire [1 : 0] if_mmi_ps_gpu_acelite_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE BVALID" *)
output wire if_mmi_ps_gpu_acelite_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARREADY" *)
output wire if_mmi_ps_gpu_acelite_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RID" *)
output wire [6 : 0] if_mmi_ps_gpu_acelite_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RDATA" *)
output wire [255 : 0] if_mmi_ps_gpu_acelite_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RVALID" *)
output wire if_mmi_ps_gpu_acelite_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RLAST" *)
output wire if_mmi_ps_gpu_acelite_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RRESP" *)
output wire [1 : 0] if_mmi_ps_gpu_acelite_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWSNOOP" *)
input wire [3 : 0] if_mmi_ps_gpu_acelite_awsnoop;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWDOMAIN" *)
input wire [1 : 0] if_mmi_ps_gpu_acelite_awdomain;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWUSER" *)
input wire [31 : 0] if_mmi_ps_gpu_acelite_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWID" *)
input wire [5 : 0] if_mmi_ps_gpu_acelite_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWADDR" *)
input wire [39 : 0] if_mmi_ps_gpu_acelite_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWLEN" *)
input wire [7 : 0] if_mmi_ps_gpu_acelite_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWSIZE" *)
input wire [2 : 0] if_mmi_ps_gpu_acelite_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWBURST" *)
input wire [1 : 0] if_mmi_ps_gpu_acelite_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWLOCK" *)
input wire if_mmi_ps_gpu_acelite_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWCACHE" *)
input wire [3 : 0] if_mmi_ps_gpu_acelite_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWPROT" *)
input wire [2 : 0] if_mmi_ps_gpu_acelite_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWVALID" *)
input wire if_mmi_ps_gpu_acelite_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWQOS" *)
input wire [3 : 0] if_mmi_ps_gpu_acelite_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE WSTRB" *)
input wire [31 : 0] if_mmi_ps_gpu_acelite_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE WLAST" *)
input wire if_mmi_ps_gpu_acelite_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE WDATA" *)
input wire [255 : 0] if_mmi_ps_gpu_acelite_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE WVALID" *)
input wire if_mmi_ps_gpu_acelite_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE BREADY" *)
input wire if_mmi_ps_gpu_acelite_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARUSER" *)
input wire [31 : 0] if_mmi_ps_gpu_acelite_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARID" *)
input wire [6 : 0] if_mmi_ps_gpu_acelite_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARADDR" *)
input wire [39 : 0] if_mmi_ps_gpu_acelite_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARLEN" *)
input wire [7 : 0] if_mmi_ps_gpu_acelite_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARSIZE" *)
input wire [2 : 0] if_mmi_ps_gpu_acelite_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARBURST" *)
input wire [1 : 0] if_mmi_ps_gpu_acelite_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARLOCK" *)
input wire if_mmi_ps_gpu_acelite_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARCACHE" *)
input wire [3 : 0] if_mmi_ps_gpu_acelite_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARPROT" *)
input wire [2 : 0] if_mmi_ps_gpu_acelite_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARVALID" *)
input wire if_mmi_ps_gpu_acelite_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARSNOOP" *)
input wire [3 : 0] if_mmi_ps_gpu_acelite_arsnoop;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARDOMAIN" *)
input wire [1 : 0] if_mmi_ps_gpu_acelite_ardomain;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARQOS" *)
input wire [3 : 0] if_mmi_ps_gpu_acelite_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RREADY" *)
input wire if_mmi_ps_gpu_acelite_rready;
(* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 pl_ps_mmi_irq0 INTERRUPT" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pl_ps_mmi_irq0, SENSITIVITY LEVEL_HIGH, PortWidth 1" *)
output wire pl_ps_mmi_irq0;
(* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 pl_ps_mmi_irq1 INTERRUPT" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pl_ps_mmi_irq1, SENSITIVITY LEVEL_HIGH, PortWidth 1" *)
output wire pl_ps_mmi_irq1;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ps_axi_cfg_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ps_axi_cfg_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_ps_axi_cfg_clk, ASSOCIATED_BUSIF CFG_AXI, INSERT_VIP 0" *)
output wire ps_axi_cfg_clk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARVALID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CFG_AXI, DATA_WIDTH 32, PROTOCOL AXI3, FREQ_HZ 100000000, ID_WIDTH 4, ADDR_WIDTH 24, AWUSER_WIDTH 10, ARUSER_WIDTH 10, WUSER_WIDTH 4, RUSER_WIDTH 4, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 16, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_\
BITS_PER_BYTE 0, INSERT_VIP 0" *)
output wire if_ps_mmi_cfg_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARID" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARADDR" *)
output wire [23 : 0] if_ps_mmi_cfg_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARLEN" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARSIZE" *)
output wire [2 : 0] if_ps_mmi_cfg_axi_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARBURST" *)
output wire [1 : 0] if_ps_mmi_cfg_axi_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARCACHE" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARPROT" *)
output wire [2 : 0] if_ps_mmi_cfg_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARUSER" *)
output wire [9 : 0] if_ps_mmi_cfg_axi_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWVALID" *)
output wire if_ps_mmi_cfg_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWID" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWADDR" *)
output wire [23 : 0] if_ps_mmi_cfg_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWLEN" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWSIZE" *)
output wire [2 : 0] if_ps_mmi_cfg_axi_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWBURST" *)
output wire [1 : 0] if_ps_mmi_cfg_axi_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWCACHE" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWPROT" *)
output wire [2 : 0] if_ps_mmi_cfg_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWUSER" *)
output wire [9 : 0] if_ps_mmi_cfg_axi_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WVALID" *)
output wire if_ps_mmi_cfg_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WLAST" *)
output wire if_ps_mmi_cfg_axi_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WDATA" *)
output wire [31 : 0] if_ps_mmi_cfg_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WSTRB" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WUSER" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RREADY" *)
output wire if_ps_mmi_cfg_axi_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI BREADY" *)
output wire if_ps_mmi_cfg_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARREADY" *)
input wire if_ps_mmi_cfg_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWREADY" *)
input wire if_ps_mmi_cfg_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WREADY" *)
input wire if_ps_mmi_cfg_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RVALID" *)
input wire if_ps_mmi_cfg_axi_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RLAST" *)
input wire if_ps_mmi_cfg_axi_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RID" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RRESP" *)
input wire [1 : 0] if_ps_mmi_cfg_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RDATA" *)
input wire [31 : 0] if_ps_mmi_cfg_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RUSER" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI BVALID" *)
input wire if_ps_mmi_cfg_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI BID" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI BRESP" *)
input wire [1 : 0] if_ps_mmi_cfg_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI pcie0_perst_n" *)
(* X_INTERFACE_MODE = "master" *)
output wire pcie0_perst_n;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI pcie1_perst_n" *)
output wire pcie1_perst_n;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_initstate" *)
output wire if_ps_mmi_pcsr_pcr_initstate;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_holdstate" *)
output wire if_ps_mmi_pcsr_pcr_holdstate;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_fabricen" *)
output wire if_ps_mmi_pcsr_pcr_fabricen;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_other_scanclr" *)
output wire if_ps_mmi_pcsr_pcr_mmi_other_scanclr;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr" *)
output wire [5 : 0] if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awreadychk" *)
output wire if_mmi_ps_gpu_acelite_awreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_wreadychk" *)
output wire if_mmi_ps_gpu_acelite_wreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_bvalidchk" *)
output wire if_mmi_ps_gpu_acelite_bvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_bidchk" *)
output wire if_mmi_ps_gpu_acelite_bidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_brespchk" *)
output wire if_mmi_ps_gpu_acelite_brespchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arreadychk" *)
output wire if_mmi_ps_gpu_acelite_arreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_rvalidchk" *)
output wire if_mmi_ps_gpu_acelite_rvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_rdatachk" *)
output wire [31 : 0] if_mmi_ps_gpu_acelite_rdatachk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_rrespchk" *)
output wire if_mmi_ps_gpu_acelite_rrespchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_rlastchk" *)
output wire if_mmi_ps_gpu_acelite_rlastchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_ridchk" *)
output wire if_mmi_ps_gpu_acelite_ridchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_arreadychk" *)
output wire if_mmi_ps_dc_axi_arreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awreadychk" *)
output wire if_mmi_ps_dc_axi_awreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wreadychk" *)
output wire if_mmi_ps_dc_axi_wreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_rvalidchk" *)
output wire if_mmi_ps_dc_axi_rvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_rdatachk" *)
output wire [15 : 0] if_mmi_ps_dc_axi_rdatachk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_rrespchk" *)
output wire if_mmi_ps_dc_axi_rrespchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_rlastchk" *)
output wire if_mmi_ps_dc_axi_rlastchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_ruserchk" *)
output wire if_mmi_ps_dc_axi_ruserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_ridchk" *)
output wire [1 : 0] if_mmi_ps_dc_axi_ridchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_bvalidchk" *)
output wire if_mmi_ps_dc_axi_bvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_bidchk" *)
output wire [1 : 0] if_mmi_ps_dc_axi_bidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_brespchk" *)
output wire if_mmi_ps_dc_axi_brespchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_buserchk" *)
output wire if_mmi_ps_dc_axi_buserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI hsdp_perst_n" *)
output wire hsdp_perst_n;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_gt_hsdp_pipeclk" *)
output wire ps_gt_hsdp_pipeclk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_gt_hsdp_rxusrclk" *)
output wire ps_gt_hsdp_rxusrclk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_dc_t10mode_clk" *)
output wire ps_mmi_dc_t10mode_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_dc_t10mode_i2s_clk" *)
output wire ps_mmi_dc_t10mode_i2s_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txdata" *)
output wire [31 : 0] if_ps_gtyp_hsdp_txdata;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_powerdown" *)
output wire [1 : 0] if_ps_gtyp_hsdp_powerdown;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxpolarity" *)
output wire if_ps_gtyp_hsdp_rxpolarity;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txdeemph" *)
output wire if_ps_gtyp_hsdp_txdeemph;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txmargin" *)
output wire [2 : 0] if_ps_gtyp_hsdp_txmargin;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txswing" *)
output wire if_ps_gtyp_hsdp_txswing;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txprecursor" *)
output wire [4 : 0] if_ps_gtyp_hsdp_txprecursor;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txpostcursor" *)
output wire [4 : 0] if_ps_gtyp_hsdp_txpostcursor;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txmaincursor" *)
output wire [6 : 0] if_ps_gtyp_hsdp_txmaincursor;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxtermination" *)
output wire if_ps_gtyp_hsdp_rxtermination;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txheader" *)
output wire [1 : 0] if_ps_gtyp_hsdp_txheader;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txsequence" *)
output wire [6 : 0] if_ps_gtyp_hsdp_txsequence;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxgearboxslip" *)
output wire if_ps_gtyp_hsdp_rxgearboxslip;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxpcsreset" *)
output wire if_ps_gtyp_hsdp_rxpcsreset;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_pl_gtyp_fti64_dmonfiforeset" *)
output wire if_pl_gtyp_fti64_dmonfiforeset;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone" *)
input wire if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass" *)
input wire if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone" *)
input wire [5 : 0] if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass" *)
input wire [5 : 0] if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_corr_event" *)
input wire if_mmi_ps_isr_corr_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_uncorr_event" *)
input wire if_mmi_ps_isr_uncorr_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_misc_event" *)
input wire if_mmi_ps_isr_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_pcie0_misc_event" *)
input wire if_mmi_ps_isr_pcie0_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_pcie1_misc_event" *)
input wire if_mmi_ps_isr_pcie1_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_gem_misc_event" *)
input wire if_mmi_ps_isr_gem_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_hdcp_misc_event" *)
input wire if_mmi_ps_isr_hdcp_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_dp_misc_event" *)
input wire if_mmi_ps_isr_dp_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_dc_misc_event" *)
input wire if_mmi_ps_isr_dc_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_usbdrd_misc_event" *)
input wire if_mmi_ps_isr_usbdrd_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_usbphy_misc_event" *)
input wire if_mmi_ps_isr_usbphy_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_pcie0_cor_event" *)
input wire if_mmi_ps_isr_pcie0_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_pcie1_cor_event" *)
input wire if_mmi_ps_isr_pcie1_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_gem_cor_event" *)
input wire if_mmi_ps_isr_gem_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_dc_cor_event" *)
input wire if_mmi_ps_isr_dc_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_udh_cor_event" *)
input wire if_mmi_ps_isr_udh_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_udh_misc_event" *)
input wire if_mmi_ps_isr_udh_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_gpu_cor_event" *)
input wire if_mmi_ps_isr_gpu_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_gpu_misc_event" *)
input wire [9 : 0] if_mmi_ps_isr_gpu_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awakeup" *)
input wire if_mmi_ps_gpu_acelite_awakeup;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awvalidchk" *)
input wire if_mmi_ps_gpu_acelite_awvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awidchk" *)
input wire if_mmi_ps_gpu_acelite_awidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awaddrchk" *)
input wire [4 : 0] if_mmi_ps_gpu_acelite_awaddrchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awlenchk" *)
input wire if_mmi_ps_gpu_acelite_awlenchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awctlchk0" *)
input wire if_mmi_ps_gpu_acelite_awctlchk0;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awctlchk1" *)
input wire if_mmi_ps_gpu_acelite_awctlchk1;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awctlchk2" *)
input wire if_mmi_ps_gpu_acelite_awctlchk2;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awuserchk" *)
input wire [3 : 0] if_mmi_ps_gpu_acelite_awuserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_wvalidchk" *)
input wire if_mmi_ps_gpu_acelite_wvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_wdatachk" *)
input wire [31 : 0] if_mmi_ps_gpu_acelite_wdatachk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_wlastchk" *)
input wire if_mmi_ps_gpu_acelite_wlastchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_wstrbchk" *)
input wire [3 : 0] if_mmi_ps_gpu_acelite_wstrbchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_breadychk" *)
input wire if_mmi_ps_gpu_acelite_breadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arvalidchk" *)
input wire if_mmi_ps_gpu_acelite_arvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_aridchk" *)
input wire if_mmi_ps_gpu_acelite_aridchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_araddrchk" *)
input wire [4 : 0] if_mmi_ps_gpu_acelite_araddrchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arlenchk" *)
input wire if_mmi_ps_gpu_acelite_arlenchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arctlchk0" *)
input wire if_mmi_ps_gpu_acelite_arctlchk0;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arctlchk1" *)
input wire if_mmi_ps_gpu_acelite_arctlchk1;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arctlchk2" *)
input wire if_mmi_ps_gpu_acelite_arctlchk2;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_aruserchk" *)
input wire [3 : 0] if_mmi_ps_gpu_acelite_aruserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_rreadychk" *)
input wire if_mmi_ps_gpu_acelite_rreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awakeupchk" *)
input wire if_mmi_ps_gpu_acelite_awakeupchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_arvalidchk" *)
input wire if_mmi_ps_dc_axi_arvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_aridchk" *)
input wire [1 : 0] if_mmi_ps_dc_axi_aridchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_araddrchk" *)
input wire [6 : 0] if_mmi_ps_dc_axi_araddrchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_arlenchk" *)
input wire if_mmi_ps_dc_axi_arlenchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_arctlchk0" *)
input wire if_mmi_ps_dc_axi_arctlchk0;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_arctlchk1" *)
input wire if_mmi_ps_dc_axi_arctlchk1;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_aruserchk" *)
input wire [1 : 0] if_mmi_ps_dc_axi_aruserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awvalidchk" *)
input wire if_mmi_ps_dc_axi_awvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awidchk" *)
input wire [1 : 0] if_mmi_ps_dc_axi_awidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awaddrchk" *)
input wire [6 : 0] if_mmi_ps_dc_axi_awaddrchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awlenchk" *)
input wire if_mmi_ps_dc_axi_awlenchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awctlchk0" *)
input wire if_mmi_ps_dc_axi_awctlchk0;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awctlchk1" *)
input wire if_mmi_ps_dc_axi_awctlchk1;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awuserchk" *)
input wire [1 : 0] if_mmi_ps_dc_axi_awuserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wvalidchk" *)
input wire if_mmi_ps_dc_axi_wvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wdatachk" *)
input wire [15 : 0] if_mmi_ps_dc_axi_wdatachk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wstrbchk" *)
input wire [1 : 0] if_mmi_ps_dc_axi_wstrbchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wlastchk" *)
input wire if_mmi_ps_dc_axi_wlastchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wuserchk" *)
input wire if_mmi_ps_dc_axi_wuserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_rreadychk" *)
input wire if_mmi_ps_dc_axi_rreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_breadychk" *)
input wire if_mmi_ps_dc_axi_breadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI gt_ps_hsdp_txoutclk" *)
input wire gt_ps_hsdp_txoutclk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI gt_ps_hsdp_rxoutclk" *)
input wire gt_ps_hsdp_rxoutclk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI mmi_rclk_0" *)
input wire [11 : 0] mmi_rclk_0;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxdata" *)
input wire [31 : 0] if_ps_gtyp_hsdp_rxdata;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxdatavalid" *)
input wire if_ps_gtyp_hsdp_rxdatavalid;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxheader" *)
input wire [1 : 0] if_ps_gtyp_hsdp_rxheader;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxheadervalid" *)
input wire if_ps_gtyp_hsdp_rxheadervalid;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txresetdone" *)
input wire if_ps_gtyp_hsdp_txresetdone;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxresetdone" *)
input wire if_ps_gtyp_hsdp_rxresetdone;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_phyready" *)
input wire if_ps_gtyp_hsdp_phyready;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_pl_gtyp_fti64_dmonitorout" *)
input wire [63 : 0] if_pl_gtyp_fti64_dmonitorout;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ps_mmi_ref_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ps_mmi_ref_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_ps_mmi_ref_clk, INSERT_VIP 0" *)
output wire ps_mmi_ref_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_dbg_raw_rst_n" *)
output wire ps_mmi_dbg_raw_rst_n;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI fpd_mmi_por_n" *)
output wire fpd_mmi_por_n;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 fpx_mmi_topsw_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME fpx_mmi_topsw_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_fpx_mmi_topsw_clk, ASSOCIATED_BUSIF GPU_ACELITE:DC_AXI:PCIE_OUTBOUND:PCIE_INBOUND:USB_GEM_AXI, INSERT_VIP 0" *)
output wire fpx_mmi_topsw_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ps_mmi_stc_100mhz_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ps_mmi_stc_100mhz_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_ps_mmi_stc_100mhz_clk, INSERT_VIP 0" *)
output wire ps_mmi_stc_100mhz_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_stc_cnt_load" *)
output wire ps_mmi_stc_cnt_load;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pspl_mmi_aux_ref_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pspl_mmi_aux_ref_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pspl_mmi_aux_ref_clk, INSERT_VIP 0" *)
output wire pspl_mmi_aux_ref_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI fpd_init_vccaux_lvlsh_b" *)
output wire fpd_init_vccaux_lvlsh_b;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ps_tsu_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ps_tsu_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_ps_tsu_clk, INSERT_VIP 0" *)
output wire ps_tsu_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_gem_tsu_rstn" *)
output wire ps_gem_tsu_rstn;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_ext_tsu_timer" *)
output wire [93 : 0] ps_mmi_ext_tsu_timer;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI pspl_mmi_gem_tsu_inc_ctrl" *)
output wire [1 : 0] pspl_mmi_gem_tsu_inc_ctrl;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_mdio_in" *)
output wire ps_mmi_mdio_in;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI lpd_mmi_switch_timeout_cnt" *)
output wire lpd_mmi_switch_timeout_cnt;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI mmi_ps_mdc" *)
input wire mmi_ps_mdc;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI mmi_ps_mdio_en" *)
input wire mmi_ps_mdio_en;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI mmi_ps_mdio_out" *)
input wire mmi_ps_mdio_out;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_mio_dp_sink_hpd_i" *)
output wire ps_mmi_mio_dp_sink_hpd_i;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ps_mmi_sysmon_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ps_mmi_sysmon_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_ps_mmi_sysmon_clk, INSERT_VIP 0" *)
output wire ps_mmi_sysmon_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 pspl_mmi_gt_fti_dmonitor_clk CLK" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pspl_mmi_gt_fti_dmonitor_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pspl_mmi_gt_fti_dmonitor_clk, INSERT_VIP 0" *)
output wire pspl_mmi_gt_fti_dmonitor_clk;

  ps11_v1_0_5_ps11 #(
    .C_FPD_AXI_PL_DATA_WIDTH(32),
    .C_LPD_AXI_PL_DATA_WIDTH(32),
    .C_DIFF_RW_CLK_PL_AXI_FPD(0),
    .C_DIFF_RW_CLK_PL_AXI_LPD(0),
    .C_PL_AXI_FPD0_DATA_WIDTH(32),
    .C_PL_AXI_FPD1_DATA_WIDTH(32),
    .C_PL_AXI_FPD2_DATA_WIDTH(32),
    .C_PL_AXI_FPD3_DATA_WIDTH(32),
    .C_PL_AXI_LPD_DATA_WIDTH(32),
    .C_PL_ACP_APU_DATA_WIDTH(128),
    .C_PS_NOC_CCI_DATA_WIDTH(128),
    .C_PS_NOC_NCI_DATA_WIDTH(128),
    .C_NOC_PS_CCI_DATA_WIDTH(128),
    .C_PS_NOC_PMC_DATA_WIDTH(128),
    .C_NOC_PS_PMC_DATA_WIDTH(128),
    .C_PS_NOC_RPU_DATA_WIDTH(128),
    .C_LPD_EMIO_GPIO0_WIDTH(32),
    .C_LPD_GPIO0_EMIO_ENABLE(0),
    .C_LPD_EMIO_GPIO1_WIDTH(32),
    .C_LPD_GPIO1_EMIO_ENABLE(0),
    .C_PS_DTI0_ENABLE(0),
    .C_PS_DTI1_ENABLE(0),
    .C_PMC_GPO_ENABLE(0),
    .C_PMC_PL_GPO_ENABLE(0),
    .C_PS_LPX_AFIFM_COH_DISABLE(0),
    .C_PMC_GPO_WIDTH(32),
    .C_PMC_GPI_WIDTH(32),
    .C_PMC_NOC_ADDR_WIDTH(64),
    .C_PMC_NOC_DATA_WIDTH(128),
    .C_NOC_PMC_ADDR_WIDTH(64),
    .C_NOC_PMC_DATA_WIDTH(128),
    .C_XDEVICE("xc2ve3858"),
    .C_SIM_DEVICE("VERSAL_AI_EDGE_2"),
    .C_NUM_F2P0_INTR_INPUTS("1"),
    .C_NUM_F2P1_INTR_INPUTS("1"),
    .C_PMCPL_CLK0_BUF(1),
    .C_PMCPL_CLK1_BUF(0),
    .C_PMCPL_CLK2_BUF(0),
    .C_PMCPL_CLK3_BUF(0),
    .C_PMC_REF_CLK_BUF(0),
    .C_PMCPL_IRO_CLK_BUF(0),
    .C_PS_GEM_TSU_CLK_PORT_PAIR_BUF(0),
    .C_ACE_LITE0(0),
    .C_ACE_LITE1(0),
    .C_ACE_LITE2(0),
    .C_ACE_LITE3(0),
    .C_PS_USE_PL_AXI_FPD0(0),
    .C_PS_USE_PL_AXI_FPD1(0),
    .C_PS_USE_PL_AXI_FPD2(0),
    .C_PS_USE_PL_AXI_FPD3(0),
    .C_AXI4_EXT_USER_BITS(0),
    .C_SUBCORE_NAME("design_2_versal_cips_0_0_gt_quad_base"),
    .C_VIP_SUBCORE_NAME("ps11_vip"),
    .C_CORE_NAME("design_2_versal_cips_0_0"),
    .C_SDIO_DATA_WIDTH(4),
    .C_EMMC_DATA_WIDTH(4),
    .C_PS_TRACE_WIDTH(32),
    .C_PS_TRACE_PERIPHERAL(0),
    .C_PS_USE_STARTUP(0),
    .C_PS_USE_CAPTURE(0),
    .C_PS_USE_RPU_INTERRUPT(0),
    .C_PS_PCIE_EP_RESET1_IO("PS_MIO_3"),
    .C_PS_PCIE_EP_RESET2_IO("PS_MIO_8"),
    .C_PS_PCIE_EP_RESET3_IO("PS_MIO_20"),
    .C_PS_PCIE_EP_RESET4_IO("PS_MIO_21"),
    .C_PS_I2C0_PERIPHERAL_ENABLE(0),
    .C_PS_I2C1_PERIPHERAL_ENABLE(0),
    .C_PS_I3C0_PERIPHERAL_ENABLE(0),
    .C_PS_I3C1_PERIPHERAL_ENABLE(0),
    .C_PS_I2C2_PERIPHERAL_ENABLE(0),
    .C_PS_I2C3_PERIPHERAL_ENABLE(0),
    .C_PS_I3C2_PERIPHERAL_ENABLE(0),
    .C_PS_I3C3_PERIPHERAL_ENABLE(0),
    .C_PS_I2C4_PERIPHERAL_ENABLE(0),
    .C_PS_I2C5_PERIPHERAL_ENABLE(0),
    .C_PS_I3C4_PERIPHERAL_ENABLE(0),
    .C_PS_I3C5_PERIPHERAL_ENABLE(0),
    .C_PS_I2C6_PERIPHERAL_ENABLE(0),
    .C_PS_I2C7_PERIPHERAL_ENABLE(0),
    .C_PS_I3C6_PERIPHERAL_ENABLE(0),
    .C_PS_I3C7_PERIPHERAL_ENABLE(0),
    .C_GEM0_TSU_INC_CTRL(3),
    .C_GEM1_TSU_INC_CTRL(3),
    .C_GEM_TSU_ENABLE(1),
    .C_PS_TIE_MJTAG_TCK_TO_GND(1),
    .C_PMC_GPIO_EMIO_ENABLE(0),
    .C_PMC_EMIO_GPIO_WIDTH(32)
  ) inst (
    .pl0_ref_clk(pl0_ref_clk),
    .pl0_resetn(pl0_resetn),
    .fpd_axi_noc0_clk(fpd_axi_noc0_clk),
    .fpd_axi_noc0_awid(fpd_axi_noc0_awid),
    .fpd_axi_noc0_awaddr(fpd_axi_noc0_awaddr),
    .fpd_axi_noc0_awlen(fpd_axi_noc0_awlen),
    .fpd_axi_noc0_awsize(fpd_axi_noc0_awsize),
    .fpd_axi_noc0_awburst(fpd_axi_noc0_awburst),
    .fpd_axi_noc0_awlock(fpd_axi_noc0_awlock),
    .fpd_axi_noc0_awcache(fpd_axi_noc0_awcache),
    .fpd_axi_noc0_awprot(fpd_axi_noc0_awprot),
    .fpd_axi_noc0_awvalid(fpd_axi_noc0_awvalid),
    .fpd_axi_noc0_awuser(fpd_axi_noc0_awuser),
    .fpd_axi_noc0_awready(fpd_axi_noc0_awready),
    .fpd_axi_noc0_wdata(fpd_axi_noc0_wdata),
    .fpd_axi_noc0_wstrb(fpd_axi_noc0_wstrb),
    .fpd_axi_noc0_wuser(fpd_axi_noc0_wuser),
    .fpd_axi_noc0_wlast(fpd_axi_noc0_wlast),
    .fpd_axi_noc0_wvalid(fpd_axi_noc0_wvalid),
    .fpd_axi_noc0_wready(fpd_axi_noc0_wready),
    .fpd_axi_noc0_bid(fpd_axi_noc0_bid),
    .fpd_axi_noc0_bresp(fpd_axi_noc0_bresp),
    .fpd_axi_noc0_bvalid(fpd_axi_noc0_bvalid),
    .fpd_axi_noc0_bready(fpd_axi_noc0_bready),
    .fpd_axi_noc0_arid(fpd_axi_noc0_arid),
    .fpd_axi_noc0_araddr(fpd_axi_noc0_araddr),
    .fpd_axi_noc0_arlen(fpd_axi_noc0_arlen),
    .fpd_axi_noc0_arsize(fpd_axi_noc0_arsize),
    .fpd_axi_noc0_arburst(fpd_axi_noc0_arburst),
    .fpd_axi_noc0_arlock(fpd_axi_noc0_arlock),
    .fpd_axi_noc0_arcache(fpd_axi_noc0_arcache),
    .fpd_axi_noc0_arprot(fpd_axi_noc0_arprot),
    .fpd_axi_noc0_arvalid(fpd_axi_noc0_arvalid),
    .fpd_axi_noc0_aruser(fpd_axi_noc0_aruser),
    .fpd_axi_noc0_arready(fpd_axi_noc0_arready),
    .fpd_axi_noc0_rid(fpd_axi_noc0_rid),
    .fpd_axi_noc0_rdata(fpd_axi_noc0_rdata),
    .fpd_axi_noc0_rresp(fpd_axi_noc0_rresp),
    .fpd_axi_noc0_rlast(fpd_axi_noc0_rlast),
    .fpd_axi_noc0_rvalid(fpd_axi_noc0_rvalid),
    .fpd_axi_noc0_rready(fpd_axi_noc0_rready),
    .fpd_axi_noc0_awqos(fpd_axi_noc0_awqos),
    .fpd_axi_noc0_arqos(fpd_axi_noc0_arqos),
    .fpd_axi_noc1_clk(fpd_axi_noc1_clk),
    .fpd_axi_noc1_awid(fpd_axi_noc1_awid),
    .fpd_axi_noc1_awaddr(fpd_axi_noc1_awaddr),
    .fpd_axi_noc1_awlen(fpd_axi_noc1_awlen),
    .fpd_axi_noc1_awsize(fpd_axi_noc1_awsize),
    .fpd_axi_noc1_awburst(fpd_axi_noc1_awburst),
    .fpd_axi_noc1_awlock(fpd_axi_noc1_awlock),
    .fpd_axi_noc1_awcache(fpd_axi_noc1_awcache),
    .fpd_axi_noc1_awprot(fpd_axi_noc1_awprot),
    .fpd_axi_noc1_awvalid(fpd_axi_noc1_awvalid),
    .fpd_axi_noc1_awuser(fpd_axi_noc1_awuser),
    .fpd_axi_noc1_awready(fpd_axi_noc1_awready),
    .fpd_axi_noc1_wdata(fpd_axi_noc1_wdata),
    .fpd_axi_noc1_wstrb(fpd_axi_noc1_wstrb),
    .fpd_axi_noc1_wuser(fpd_axi_noc1_wuser),
    .fpd_axi_noc1_wlast(fpd_axi_noc1_wlast),
    .fpd_axi_noc1_wvalid(fpd_axi_noc1_wvalid),
    .fpd_axi_noc1_wready(fpd_axi_noc1_wready),
    .fpd_axi_noc1_bid(fpd_axi_noc1_bid),
    .fpd_axi_noc1_bresp(fpd_axi_noc1_bresp),
    .fpd_axi_noc1_bvalid(fpd_axi_noc1_bvalid),
    .fpd_axi_noc1_bready(fpd_axi_noc1_bready),
    .fpd_axi_noc1_arid(fpd_axi_noc1_arid),
    .fpd_axi_noc1_araddr(fpd_axi_noc1_araddr),
    .fpd_axi_noc1_arlen(fpd_axi_noc1_arlen),
    .fpd_axi_noc1_arsize(fpd_axi_noc1_arsize),
    .fpd_axi_noc1_arburst(fpd_axi_noc1_arburst),
    .fpd_axi_noc1_arlock(fpd_axi_noc1_arlock),
    .fpd_axi_noc1_arcache(fpd_axi_noc1_arcache),
    .fpd_axi_noc1_arprot(fpd_axi_noc1_arprot),
    .fpd_axi_noc1_arvalid(fpd_axi_noc1_arvalid),
    .fpd_axi_noc1_aruser(fpd_axi_noc1_aruser),
    .fpd_axi_noc1_arready(fpd_axi_noc1_arready),
    .fpd_axi_noc1_rid(fpd_axi_noc1_rid),
    .fpd_axi_noc1_rdata(fpd_axi_noc1_rdata),
    .fpd_axi_noc1_rresp(fpd_axi_noc1_rresp),
    .fpd_axi_noc1_rlast(fpd_axi_noc1_rlast),
    .fpd_axi_noc1_rvalid(fpd_axi_noc1_rvalid),
    .fpd_axi_noc1_rready(fpd_axi_noc1_rready),
    .fpd_axi_noc1_awqos(fpd_axi_noc1_awqos),
    .fpd_axi_noc1_arqos(fpd_axi_noc1_arqos),
    .fpd_axi_noc2_clk(fpd_axi_noc2_clk),
    .fpd_axi_noc2_awid(fpd_axi_noc2_awid),
    .fpd_axi_noc2_awaddr(fpd_axi_noc2_awaddr),
    .fpd_axi_noc2_awlen(fpd_axi_noc2_awlen),
    .fpd_axi_noc2_awsize(fpd_axi_noc2_awsize),
    .fpd_axi_noc2_awburst(fpd_axi_noc2_awburst),
    .fpd_axi_noc2_awlock(fpd_axi_noc2_awlock),
    .fpd_axi_noc2_awcache(fpd_axi_noc2_awcache),
    .fpd_axi_noc2_awprot(fpd_axi_noc2_awprot),
    .fpd_axi_noc2_awvalid(fpd_axi_noc2_awvalid),
    .fpd_axi_noc2_awuser(fpd_axi_noc2_awuser),
    .fpd_axi_noc2_awready(fpd_axi_noc2_awready),
    .fpd_axi_noc2_wdata(fpd_axi_noc2_wdata),
    .fpd_axi_noc2_wstrb(fpd_axi_noc2_wstrb),
    .fpd_axi_noc2_wuser(fpd_axi_noc2_wuser),
    .fpd_axi_noc2_wlast(fpd_axi_noc2_wlast),
    .fpd_axi_noc2_wvalid(fpd_axi_noc2_wvalid),
    .fpd_axi_noc2_wready(fpd_axi_noc2_wready),
    .fpd_axi_noc2_bid(fpd_axi_noc2_bid),
    .fpd_axi_noc2_bresp(fpd_axi_noc2_bresp),
    .fpd_axi_noc2_bvalid(fpd_axi_noc2_bvalid),
    .fpd_axi_noc2_bready(fpd_axi_noc2_bready),
    .fpd_axi_noc2_arid(fpd_axi_noc2_arid),
    .fpd_axi_noc2_araddr(fpd_axi_noc2_araddr),
    .fpd_axi_noc2_arlen(fpd_axi_noc2_arlen),
    .fpd_axi_noc2_arsize(fpd_axi_noc2_arsize),
    .fpd_axi_noc2_arburst(fpd_axi_noc2_arburst),
    .fpd_axi_noc2_arlock(fpd_axi_noc2_arlock),
    .fpd_axi_noc2_arcache(fpd_axi_noc2_arcache),
    .fpd_axi_noc2_arprot(fpd_axi_noc2_arprot),
    .fpd_axi_noc2_arvalid(fpd_axi_noc2_arvalid),
    .fpd_axi_noc2_aruser(fpd_axi_noc2_aruser),
    .fpd_axi_noc2_arready(fpd_axi_noc2_arready),
    .fpd_axi_noc2_rid(fpd_axi_noc2_rid),
    .fpd_axi_noc2_rdata(fpd_axi_noc2_rdata),
    .fpd_axi_noc2_rresp(fpd_axi_noc2_rresp),
    .fpd_axi_noc2_rlast(fpd_axi_noc2_rlast),
    .fpd_axi_noc2_rvalid(fpd_axi_noc2_rvalid),
    .fpd_axi_noc2_rready(fpd_axi_noc2_rready),
    .fpd_axi_noc2_awqos(fpd_axi_noc2_awqos),
    .fpd_axi_noc2_arqos(fpd_axi_noc2_arqos),
    .fpd_axi_noc3_clk(fpd_axi_noc3_clk),
    .fpd_axi_noc3_awid(fpd_axi_noc3_awid),
    .fpd_axi_noc3_awaddr(fpd_axi_noc3_awaddr),
    .fpd_axi_noc3_awlen(fpd_axi_noc3_awlen),
    .fpd_axi_noc3_awsize(fpd_axi_noc3_awsize),
    .fpd_axi_noc3_awburst(fpd_axi_noc3_awburst),
    .fpd_axi_noc3_awlock(fpd_axi_noc3_awlock),
    .fpd_axi_noc3_awcache(fpd_axi_noc3_awcache),
    .fpd_axi_noc3_awprot(fpd_axi_noc3_awprot),
    .fpd_axi_noc3_awvalid(fpd_axi_noc3_awvalid),
    .fpd_axi_noc3_awuser(fpd_axi_noc3_awuser),
    .fpd_axi_noc3_awready(fpd_axi_noc3_awready),
    .fpd_axi_noc3_wdata(fpd_axi_noc3_wdata),
    .fpd_axi_noc3_wstrb(fpd_axi_noc3_wstrb),
    .fpd_axi_noc3_wuser(fpd_axi_noc3_wuser),
    .fpd_axi_noc3_wlast(fpd_axi_noc3_wlast),
    .fpd_axi_noc3_wvalid(fpd_axi_noc3_wvalid),
    .fpd_axi_noc3_wready(fpd_axi_noc3_wready),
    .fpd_axi_noc3_bid(fpd_axi_noc3_bid),
    .fpd_axi_noc3_bresp(fpd_axi_noc3_bresp),
    .fpd_axi_noc3_bvalid(fpd_axi_noc3_bvalid),
    .fpd_axi_noc3_bready(fpd_axi_noc3_bready),
    .fpd_axi_noc3_arid(fpd_axi_noc3_arid),
    .fpd_axi_noc3_araddr(fpd_axi_noc3_araddr),
    .fpd_axi_noc3_arlen(fpd_axi_noc3_arlen),
    .fpd_axi_noc3_arsize(fpd_axi_noc3_arsize),
    .fpd_axi_noc3_arburst(fpd_axi_noc3_arburst),
    .fpd_axi_noc3_arlock(fpd_axi_noc3_arlock),
    .fpd_axi_noc3_arcache(fpd_axi_noc3_arcache),
    .fpd_axi_noc3_arprot(fpd_axi_noc3_arprot),
    .fpd_axi_noc3_arvalid(fpd_axi_noc3_arvalid),
    .fpd_axi_noc3_aruser(fpd_axi_noc3_aruser),
    .fpd_axi_noc3_arready(fpd_axi_noc3_arready),
    .fpd_axi_noc3_rid(fpd_axi_noc3_rid),
    .fpd_axi_noc3_rdata(fpd_axi_noc3_rdata),
    .fpd_axi_noc3_rresp(fpd_axi_noc3_rresp),
    .fpd_axi_noc3_rlast(fpd_axi_noc3_rlast),
    .fpd_axi_noc3_rvalid(fpd_axi_noc3_rvalid),
    .fpd_axi_noc3_rready(fpd_axi_noc3_rready),
    .fpd_axi_noc3_awqos(fpd_axi_noc3_awqos),
    .fpd_axi_noc3_arqos(fpd_axi_noc3_arqos),
    .fpd_axi_noc4_clk(fpd_axi_noc4_clk),
    .fpd_axi_noc4_awid(fpd_axi_noc4_awid),
    .fpd_axi_noc4_awaddr(fpd_axi_noc4_awaddr),
    .fpd_axi_noc4_awlen(fpd_axi_noc4_awlen),
    .fpd_axi_noc4_awsize(fpd_axi_noc4_awsize),
    .fpd_axi_noc4_awburst(fpd_axi_noc4_awburst),
    .fpd_axi_noc4_awlock(fpd_axi_noc4_awlock),
    .fpd_axi_noc4_awcache(fpd_axi_noc4_awcache),
    .fpd_axi_noc4_awprot(fpd_axi_noc4_awprot),
    .fpd_axi_noc4_awvalid(fpd_axi_noc4_awvalid),
    .fpd_axi_noc4_awuser(fpd_axi_noc4_awuser),
    .fpd_axi_noc4_awready(fpd_axi_noc4_awready),
    .fpd_axi_noc4_wdata(fpd_axi_noc4_wdata),
    .fpd_axi_noc4_wstrb(fpd_axi_noc4_wstrb),
    .fpd_axi_noc4_wuser(fpd_axi_noc4_wuser),
    .fpd_axi_noc4_wlast(fpd_axi_noc4_wlast),
    .fpd_axi_noc4_wvalid(fpd_axi_noc4_wvalid),
    .fpd_axi_noc4_wready(fpd_axi_noc4_wready),
    .fpd_axi_noc4_bid(fpd_axi_noc4_bid),
    .fpd_axi_noc4_bresp(fpd_axi_noc4_bresp),
    .fpd_axi_noc4_bvalid(fpd_axi_noc4_bvalid),
    .fpd_axi_noc4_bready(fpd_axi_noc4_bready),
    .fpd_axi_noc4_arid(fpd_axi_noc4_arid),
    .fpd_axi_noc4_araddr(fpd_axi_noc4_araddr),
    .fpd_axi_noc4_arlen(fpd_axi_noc4_arlen),
    .fpd_axi_noc4_arsize(fpd_axi_noc4_arsize),
    .fpd_axi_noc4_arburst(fpd_axi_noc4_arburst),
    .fpd_axi_noc4_arlock(fpd_axi_noc4_arlock),
    .fpd_axi_noc4_arcache(fpd_axi_noc4_arcache),
    .fpd_axi_noc4_arprot(fpd_axi_noc4_arprot),
    .fpd_axi_noc4_arvalid(fpd_axi_noc4_arvalid),
    .fpd_axi_noc4_aruser(fpd_axi_noc4_aruser),
    .fpd_axi_noc4_arready(fpd_axi_noc4_arready),
    .fpd_axi_noc4_rid(fpd_axi_noc4_rid),
    .fpd_axi_noc4_rdata(fpd_axi_noc4_rdata),
    .fpd_axi_noc4_rresp(fpd_axi_noc4_rresp),
    .fpd_axi_noc4_rlast(fpd_axi_noc4_rlast),
    .fpd_axi_noc4_rvalid(fpd_axi_noc4_rvalid),
    .fpd_axi_noc4_rready(fpd_axi_noc4_rready),
    .fpd_axi_noc4_awqos(fpd_axi_noc4_awqos),
    .fpd_axi_noc4_arqos(fpd_axi_noc4_arqos),
    .fpd_axi_noc5_clk(fpd_axi_noc5_clk),
    .fpd_axi_noc5_awid(fpd_axi_noc5_awid),
    .fpd_axi_noc5_awaddr(fpd_axi_noc5_awaddr),
    .fpd_axi_noc5_awlen(fpd_axi_noc5_awlen),
    .fpd_axi_noc5_awsize(fpd_axi_noc5_awsize),
    .fpd_axi_noc5_awburst(fpd_axi_noc5_awburst),
    .fpd_axi_noc5_awlock(fpd_axi_noc5_awlock),
    .fpd_axi_noc5_awcache(fpd_axi_noc5_awcache),
    .fpd_axi_noc5_awprot(fpd_axi_noc5_awprot),
    .fpd_axi_noc5_awvalid(fpd_axi_noc5_awvalid),
    .fpd_axi_noc5_awuser(fpd_axi_noc5_awuser),
    .fpd_axi_noc5_awready(fpd_axi_noc5_awready),
    .fpd_axi_noc5_wdata(fpd_axi_noc5_wdata),
    .fpd_axi_noc5_wstrb(fpd_axi_noc5_wstrb),
    .fpd_axi_noc5_wuser(fpd_axi_noc5_wuser),
    .fpd_axi_noc5_wlast(fpd_axi_noc5_wlast),
    .fpd_axi_noc5_wvalid(fpd_axi_noc5_wvalid),
    .fpd_axi_noc5_wready(fpd_axi_noc5_wready),
    .fpd_axi_noc5_bid(fpd_axi_noc5_bid),
    .fpd_axi_noc5_bresp(fpd_axi_noc5_bresp),
    .fpd_axi_noc5_bvalid(fpd_axi_noc5_bvalid),
    .fpd_axi_noc5_bready(fpd_axi_noc5_bready),
    .fpd_axi_noc5_arid(fpd_axi_noc5_arid),
    .fpd_axi_noc5_araddr(fpd_axi_noc5_araddr),
    .fpd_axi_noc5_arlen(fpd_axi_noc5_arlen),
    .fpd_axi_noc5_arsize(fpd_axi_noc5_arsize),
    .fpd_axi_noc5_arburst(fpd_axi_noc5_arburst),
    .fpd_axi_noc5_arlock(fpd_axi_noc5_arlock),
    .fpd_axi_noc5_arcache(fpd_axi_noc5_arcache),
    .fpd_axi_noc5_arprot(fpd_axi_noc5_arprot),
    .fpd_axi_noc5_arvalid(fpd_axi_noc5_arvalid),
    .fpd_axi_noc5_aruser(fpd_axi_noc5_aruser),
    .fpd_axi_noc5_arready(fpd_axi_noc5_arready),
    .fpd_axi_noc5_rid(fpd_axi_noc5_rid),
    .fpd_axi_noc5_rdata(fpd_axi_noc5_rdata),
    .fpd_axi_noc5_rresp(fpd_axi_noc5_rresp),
    .fpd_axi_noc5_rlast(fpd_axi_noc5_rlast),
    .fpd_axi_noc5_rvalid(fpd_axi_noc5_rvalid),
    .fpd_axi_noc5_rready(fpd_axi_noc5_rready),
    .fpd_axi_noc5_awqos(fpd_axi_noc5_awqos),
    .fpd_axi_noc5_arqos(fpd_axi_noc5_arqos),
    .fpd_axi_noc6_clk(fpd_axi_noc6_clk),
    .fpd_axi_noc6_awid(fpd_axi_noc6_awid),
    .fpd_axi_noc6_awaddr(fpd_axi_noc6_awaddr),
    .fpd_axi_noc6_awlen(fpd_axi_noc6_awlen),
    .fpd_axi_noc6_awsize(fpd_axi_noc6_awsize),
    .fpd_axi_noc6_awburst(fpd_axi_noc6_awburst),
    .fpd_axi_noc6_awlock(fpd_axi_noc6_awlock),
    .fpd_axi_noc6_awcache(fpd_axi_noc6_awcache),
    .fpd_axi_noc6_awprot(fpd_axi_noc6_awprot),
    .fpd_axi_noc6_awvalid(fpd_axi_noc6_awvalid),
    .fpd_axi_noc6_awuser(fpd_axi_noc6_awuser),
    .fpd_axi_noc6_awready(fpd_axi_noc6_awready),
    .fpd_axi_noc6_wdata(fpd_axi_noc6_wdata),
    .fpd_axi_noc6_wstrb(fpd_axi_noc6_wstrb),
    .fpd_axi_noc6_wuser(fpd_axi_noc6_wuser),
    .fpd_axi_noc6_wlast(fpd_axi_noc6_wlast),
    .fpd_axi_noc6_wvalid(fpd_axi_noc6_wvalid),
    .fpd_axi_noc6_wready(fpd_axi_noc6_wready),
    .fpd_axi_noc6_bid(fpd_axi_noc6_bid),
    .fpd_axi_noc6_bresp(fpd_axi_noc6_bresp),
    .fpd_axi_noc6_bvalid(fpd_axi_noc6_bvalid),
    .fpd_axi_noc6_bready(fpd_axi_noc6_bready),
    .fpd_axi_noc6_arid(fpd_axi_noc6_arid),
    .fpd_axi_noc6_araddr(fpd_axi_noc6_araddr),
    .fpd_axi_noc6_arlen(fpd_axi_noc6_arlen),
    .fpd_axi_noc6_arsize(fpd_axi_noc6_arsize),
    .fpd_axi_noc6_arburst(fpd_axi_noc6_arburst),
    .fpd_axi_noc6_arlock(fpd_axi_noc6_arlock),
    .fpd_axi_noc6_arcache(fpd_axi_noc6_arcache),
    .fpd_axi_noc6_arprot(fpd_axi_noc6_arprot),
    .fpd_axi_noc6_arvalid(fpd_axi_noc6_arvalid),
    .fpd_axi_noc6_aruser(fpd_axi_noc6_aruser),
    .fpd_axi_noc6_arready(fpd_axi_noc6_arready),
    .fpd_axi_noc6_rid(fpd_axi_noc6_rid),
    .fpd_axi_noc6_rdata(fpd_axi_noc6_rdata),
    .fpd_axi_noc6_rresp(fpd_axi_noc6_rresp),
    .fpd_axi_noc6_rlast(fpd_axi_noc6_rlast),
    .fpd_axi_noc6_rvalid(fpd_axi_noc6_rvalid),
    .fpd_axi_noc6_rready(fpd_axi_noc6_rready),
    .fpd_axi_noc6_awqos(fpd_axi_noc6_awqos),
    .fpd_axi_noc6_arqos(fpd_axi_noc6_arqos),
    .fpd_axi_noc7_clk(fpd_axi_noc7_clk),
    .fpd_axi_noc7_awid(fpd_axi_noc7_awid),
    .fpd_axi_noc7_awaddr(fpd_axi_noc7_awaddr),
    .fpd_axi_noc7_awlen(fpd_axi_noc7_awlen),
    .fpd_axi_noc7_awsize(fpd_axi_noc7_awsize),
    .fpd_axi_noc7_awburst(fpd_axi_noc7_awburst),
    .fpd_axi_noc7_awlock(fpd_axi_noc7_awlock),
    .fpd_axi_noc7_awcache(fpd_axi_noc7_awcache),
    .fpd_axi_noc7_awprot(fpd_axi_noc7_awprot),
    .fpd_axi_noc7_awvalid(fpd_axi_noc7_awvalid),
    .fpd_axi_noc7_awuser(fpd_axi_noc7_awuser),
    .fpd_axi_noc7_awready(fpd_axi_noc7_awready),
    .fpd_axi_noc7_wdata(fpd_axi_noc7_wdata),
    .fpd_axi_noc7_wstrb(fpd_axi_noc7_wstrb),
    .fpd_axi_noc7_wuser(fpd_axi_noc7_wuser),
    .fpd_axi_noc7_wlast(fpd_axi_noc7_wlast),
    .fpd_axi_noc7_wvalid(fpd_axi_noc7_wvalid),
    .fpd_axi_noc7_wready(fpd_axi_noc7_wready),
    .fpd_axi_noc7_bid(fpd_axi_noc7_bid),
    .fpd_axi_noc7_bresp(fpd_axi_noc7_bresp),
    .fpd_axi_noc7_bvalid(fpd_axi_noc7_bvalid),
    .fpd_axi_noc7_bready(fpd_axi_noc7_bready),
    .fpd_axi_noc7_arid(fpd_axi_noc7_arid),
    .fpd_axi_noc7_araddr(fpd_axi_noc7_araddr),
    .fpd_axi_noc7_arlen(fpd_axi_noc7_arlen),
    .fpd_axi_noc7_arsize(fpd_axi_noc7_arsize),
    .fpd_axi_noc7_arburst(fpd_axi_noc7_arburst),
    .fpd_axi_noc7_arlock(fpd_axi_noc7_arlock),
    .fpd_axi_noc7_arcache(fpd_axi_noc7_arcache),
    .fpd_axi_noc7_arprot(fpd_axi_noc7_arprot),
    .fpd_axi_noc7_arvalid(fpd_axi_noc7_arvalid),
    .fpd_axi_noc7_aruser(fpd_axi_noc7_aruser),
    .fpd_axi_noc7_arready(fpd_axi_noc7_arready),
    .fpd_axi_noc7_rid(fpd_axi_noc7_rid),
    .fpd_axi_noc7_rdata(fpd_axi_noc7_rdata),
    .fpd_axi_noc7_rresp(fpd_axi_noc7_rresp),
    .fpd_axi_noc7_rlast(fpd_axi_noc7_rlast),
    .fpd_axi_noc7_rvalid(fpd_axi_noc7_rvalid),
    .fpd_axi_noc7_rready(fpd_axi_noc7_rready),
    .fpd_axi_noc7_awqos(fpd_axi_noc7_awqos),
    .fpd_axi_noc7_arqos(fpd_axi_noc7_arqos),
    .lpd_axi_noc0_clk(lpd_axi_noc0_clk),
    .lpd_axi_noc0_awid(lpd_axi_noc0_awid),
    .lpd_axi_noc0_awaddr(lpd_axi_noc0_awaddr),
    .lpd_axi_noc0_awlen(lpd_axi_noc0_awlen),
    .lpd_axi_noc0_awsize(lpd_axi_noc0_awsize),
    .lpd_axi_noc0_awburst(lpd_axi_noc0_awburst),
    .lpd_axi_noc0_awlock(lpd_axi_noc0_awlock),
    .lpd_axi_noc0_awcache(lpd_axi_noc0_awcache),
    .lpd_axi_noc0_awprot(lpd_axi_noc0_awprot),
    .lpd_axi_noc0_awvalid(lpd_axi_noc0_awvalid),
    .lpd_axi_noc0_awuser(lpd_axi_noc0_awuser),
    .lpd_axi_noc0_awready(lpd_axi_noc0_awready),
    .lpd_axi_noc0_wdata(lpd_axi_noc0_wdata),
    .lpd_axi_noc0_wstrb(lpd_axi_noc0_wstrb),
    .lpd_axi_noc0_wlast(lpd_axi_noc0_wlast),
    .lpd_axi_noc0_wvalid(lpd_axi_noc0_wvalid),
    .lpd_axi_noc0_wready(lpd_axi_noc0_wready),
    .lpd_axi_noc0_bid(lpd_axi_noc0_bid),
    .lpd_axi_noc0_bresp(lpd_axi_noc0_bresp),
    .lpd_axi_noc0_bvalid(lpd_axi_noc0_bvalid),
    .lpd_axi_noc0_bready(lpd_axi_noc0_bready),
    .lpd_axi_noc0_arid(lpd_axi_noc0_arid),
    .lpd_axi_noc0_araddr(lpd_axi_noc0_araddr),
    .lpd_axi_noc0_arlen(lpd_axi_noc0_arlen),
    .lpd_axi_noc0_arsize(lpd_axi_noc0_arsize),
    .lpd_axi_noc0_arburst(lpd_axi_noc0_arburst),
    .lpd_axi_noc0_arlock(lpd_axi_noc0_arlock),
    .lpd_axi_noc0_arcache(lpd_axi_noc0_arcache),
    .lpd_axi_noc0_arprot(lpd_axi_noc0_arprot),
    .lpd_axi_noc0_arvalid(lpd_axi_noc0_arvalid),
    .lpd_axi_noc0_aruser(lpd_axi_noc0_aruser),
    .lpd_axi_noc0_arready(lpd_axi_noc0_arready),
    .lpd_axi_noc0_rid(lpd_axi_noc0_rid),
    .lpd_axi_noc0_rdata(lpd_axi_noc0_rdata),
    .lpd_axi_noc0_rresp(lpd_axi_noc0_rresp),
    .lpd_axi_noc0_rlast(lpd_axi_noc0_rlast),
    .lpd_axi_noc0_rvalid(lpd_axi_noc0_rvalid),
    .lpd_axi_noc0_rready(lpd_axi_noc0_rready),
    .lpd_axi_noc0_awqos(lpd_axi_noc0_awqos),
    .lpd_axi_noc0_arqos(lpd_axi_noc0_arqos),
    .pmc_axi_noc0_clk(pmc_axi_noc0_clk),
    .pmc_axi_noc0_araddr(pmc_axi_noc0_araddr),
    .pmc_axi_noc0_arburst(pmc_axi_noc0_arburst),
    .pmc_axi_noc0_arcache(pmc_axi_noc0_arcache),
    .pmc_axi_noc0_arid(pmc_axi_noc0_arid),
    .pmc_axi_noc0_arlen(pmc_axi_noc0_arlen),
    .pmc_axi_noc0_arlock(pmc_axi_noc0_arlock),
    .pmc_axi_noc0_arprot(pmc_axi_noc0_arprot),
    .pmc_axi_noc0_arqos(pmc_axi_noc0_arqos),
    .pmc_axi_noc0_arregion(pmc_axi_noc0_arregion),
    .pmc_axi_noc0_arsize(pmc_axi_noc0_arsize),
    .pmc_axi_noc0_aruser(pmc_axi_noc0_aruser),
    .pmc_axi_noc0_arvalid(pmc_axi_noc0_arvalid),
    .pmc_axi_noc0_awaddr(pmc_axi_noc0_awaddr),
    .pmc_axi_noc0_awburst(pmc_axi_noc0_awburst),
    .pmc_axi_noc0_awcache(pmc_axi_noc0_awcache),
    .pmc_axi_noc0_awid(pmc_axi_noc0_awid),
    .pmc_axi_noc0_awlen(pmc_axi_noc0_awlen),
    .pmc_axi_noc0_awlock(pmc_axi_noc0_awlock),
    .pmc_axi_noc0_awprot(pmc_axi_noc0_awprot),
    .pmc_axi_noc0_awqos(pmc_axi_noc0_awqos),
    .pmc_axi_noc0_awregion(pmc_axi_noc0_awregion),
    .pmc_axi_noc0_awsize(pmc_axi_noc0_awsize),
    .pmc_axi_noc0_awuser(pmc_axi_noc0_awuser),
    .pmc_axi_noc0_awvalid(pmc_axi_noc0_awvalid),
    .pmc_axi_noc0_bready(pmc_axi_noc0_bready),
    .pmc_axi_noc0_rready(pmc_axi_noc0_rready),
    .pmc_axi_noc0_wdata(pmc_axi_noc0_wdata),
    .pmc_axi_noc0_wid(pmc_axi_noc0_wid),
    .pmc_axi_noc0_wlast(pmc_axi_noc0_wlast),
    .pmc_axi_noc0_wstrb(pmc_axi_noc0_wstrb),
    .pmc_axi_noc0_wuser(pmc_axi_noc0_wuser),
    .pmc_axi_noc0_wvalid(pmc_axi_noc0_wvalid),
    .pmc_axi_noc0_arready(pmc_axi_noc0_arready),
    .pmc_axi_noc0_awready(pmc_axi_noc0_awready),
    .pmc_axi_noc0_bid(pmc_axi_noc0_bid),
    .pmc_axi_noc0_bresp(pmc_axi_noc0_bresp),
    .pmc_axi_noc0_buser(pmc_axi_noc0_buser),
    .pmc_axi_noc0_bvalid(pmc_axi_noc0_bvalid),
    .pmc_axi_noc0_rdata(pmc_axi_noc0_rdata),
    .pmc_axi_noc0_rid(pmc_axi_noc0_rid),
    .pmc_axi_noc0_rlast(pmc_axi_noc0_rlast),
    .pmc_axi_noc0_rresp(pmc_axi_noc0_rresp),
    .pmc_axi_noc0_ruser(pmc_axi_noc0_ruser),
    .pmc_axi_noc0_rvalid(pmc_axi_noc0_rvalid),
    .pmc_axi_noc0_wready(pmc_axi_noc0_wready),
    .if_ps_mmi_pcie_axi_arvalid(if_ps_mmi_pcie_axi_arvalid),
    .if_ps_mmi_pcie_axi_arid(if_ps_mmi_pcie_axi_arid),
    .if_ps_mmi_pcie_axi_araddr(if_ps_mmi_pcie_axi_araddr),
    .if_ps_mmi_pcie_axi_arlen(if_ps_mmi_pcie_axi_arlen),
    .if_ps_mmi_pcie_axi_arsize(if_ps_mmi_pcie_axi_arsize),
    .if_ps_mmi_pcie_axi_arburst(if_ps_mmi_pcie_axi_arburst),
    .if_ps_mmi_pcie_axi_arlock(if_ps_mmi_pcie_axi_arlock),
    .if_ps_mmi_pcie_axi_arcache(if_ps_mmi_pcie_axi_arcache),
    .if_ps_mmi_pcie_axi_arprot(if_ps_mmi_pcie_axi_arprot),
    .if_ps_mmi_pcie_axi_arqos(if_ps_mmi_pcie_axi_arqos),
    .if_ps_mmi_pcie_axi_aruser(if_ps_mmi_pcie_axi_aruser),
    .if_ps_mmi_pcie_axi_awvalid(if_ps_mmi_pcie_axi_awvalid),
    .if_ps_mmi_pcie_axi_awid(if_ps_mmi_pcie_axi_awid),
    .if_ps_mmi_pcie_axi_awaddr(if_ps_mmi_pcie_axi_awaddr),
    .if_ps_mmi_pcie_axi_awlen(if_ps_mmi_pcie_axi_awlen),
    .if_ps_mmi_pcie_axi_awsize(if_ps_mmi_pcie_axi_awsize),
    .if_ps_mmi_pcie_axi_awburst(if_ps_mmi_pcie_axi_awburst),
    .if_ps_mmi_pcie_axi_awlock(if_ps_mmi_pcie_axi_awlock),
    .if_ps_mmi_pcie_axi_awcache(if_ps_mmi_pcie_axi_awcache),
    .if_ps_mmi_pcie_axi_awprot(if_ps_mmi_pcie_axi_awprot),
    .if_ps_mmi_pcie_axi_awqos(if_ps_mmi_pcie_axi_awqos),
    .if_ps_mmi_pcie_axi_awuser(if_ps_mmi_pcie_axi_awuser),
    .if_ps_mmi_pcie_axi_wvalid(if_ps_mmi_pcie_axi_wvalid),
    .if_ps_mmi_pcie_axi_wlast(if_ps_mmi_pcie_axi_wlast),
    .if_ps_mmi_pcie_axi_wdata(if_ps_mmi_pcie_axi_wdata),
    .if_ps_mmi_pcie_axi_wstrb(if_ps_mmi_pcie_axi_wstrb),
    .if_ps_mmi_pcie_axi_wuser(if_ps_mmi_pcie_axi_wuser),
    .if_ps_mmi_pcie_axi_rready(if_ps_mmi_pcie_axi_rready),
    .if_ps_mmi_pcie_axi_bready(if_ps_mmi_pcie_axi_bready),
    .if_ps_mmi_pcie_axi_arready(if_ps_mmi_pcie_axi_arready),
    .if_ps_mmi_pcie_axi_awready(if_ps_mmi_pcie_axi_awready),
    .if_ps_mmi_pcie_axi_wready(if_ps_mmi_pcie_axi_wready),
    .if_ps_mmi_pcie_axi_rvalid(if_ps_mmi_pcie_axi_rvalid),
    .if_ps_mmi_pcie_axi_rlast(if_ps_mmi_pcie_axi_rlast),
    .if_ps_mmi_pcie_axi_rid(if_ps_mmi_pcie_axi_rid),
    .if_ps_mmi_pcie_axi_rresp(if_ps_mmi_pcie_axi_rresp),
    .if_ps_mmi_pcie_axi_rdata(if_ps_mmi_pcie_axi_rdata),
    .if_ps_mmi_pcie_axi_ruser(if_ps_mmi_pcie_axi_ruser),
    .if_ps_mmi_pcie_axi_bvalid(if_ps_mmi_pcie_axi_bvalid),
    .if_ps_mmi_pcie_axi_bid(if_ps_mmi_pcie_axi_bid),
    .if_ps_mmi_pcie_axi_bresp(if_ps_mmi_pcie_axi_bresp),
    .if_ps_mmi_pcie_axi_buser(if_ps_mmi_pcie_axi_buser),
    .if_mmi_ps_pcie_axi_arready(if_mmi_ps_pcie_axi_arready),
    .if_mmi_ps_pcie_axi_awready(if_mmi_ps_pcie_axi_awready),
    .if_mmi_ps_pcie_axi_wready(if_mmi_ps_pcie_axi_wready),
    .if_mmi_ps_pcie_axi_rvalid(if_mmi_ps_pcie_axi_rvalid),
    .if_mmi_ps_pcie_axi_rlast(if_mmi_ps_pcie_axi_rlast),
    .if_mmi_ps_pcie_axi_rid(if_mmi_ps_pcie_axi_rid),
    .if_mmi_ps_pcie_axi_rresp(if_mmi_ps_pcie_axi_rresp),
    .if_mmi_ps_pcie_axi_rdata(if_mmi_ps_pcie_axi_rdata),
    .if_mmi_ps_pcie_axi_ruser(if_mmi_ps_pcie_axi_ruser),
    .if_mmi_ps_pcie_axi_bvalid(if_mmi_ps_pcie_axi_bvalid),
    .if_mmi_ps_pcie_axi_bid(if_mmi_ps_pcie_axi_bid),
    .if_mmi_ps_pcie_axi_bresp(if_mmi_ps_pcie_axi_bresp),
    .if_mmi_ps_pcie_axi_buser(if_mmi_ps_pcie_axi_buser),
    .if_mmi_ps_pcie_axi_arvalid(if_mmi_ps_pcie_axi_arvalid),
    .if_mmi_ps_pcie_axi_arid(if_mmi_ps_pcie_axi_arid),
    .if_mmi_ps_pcie_axi_araddr(if_mmi_ps_pcie_axi_araddr),
    .if_mmi_ps_pcie_axi_arlen(if_mmi_ps_pcie_axi_arlen),
    .if_mmi_ps_pcie_axi_arsize(if_mmi_ps_pcie_axi_arsize),
    .if_mmi_ps_pcie_axi_arburst(if_mmi_ps_pcie_axi_arburst),
    .if_mmi_ps_pcie_axi_arlock(if_mmi_ps_pcie_axi_arlock),
    .if_mmi_ps_pcie_axi_arcache(if_mmi_ps_pcie_axi_arcache),
    .if_mmi_ps_pcie_axi_arprot(if_mmi_ps_pcie_axi_arprot),
    .if_mmi_ps_pcie_axi_arqos(if_mmi_ps_pcie_axi_arqos),
    .if_mmi_ps_pcie_axi_aruser(if_mmi_ps_pcie_axi_aruser),
    .if_mmi_ps_pcie_axi_awvalid(if_mmi_ps_pcie_axi_awvalid),
    .if_mmi_ps_pcie_axi_awid(if_mmi_ps_pcie_axi_awid),
    .if_mmi_ps_pcie_axi_awaddr(if_mmi_ps_pcie_axi_awaddr),
    .if_mmi_ps_pcie_axi_awlen(if_mmi_ps_pcie_axi_awlen),
    .if_mmi_ps_pcie_axi_awsize(if_mmi_ps_pcie_axi_awsize),
    .if_mmi_ps_pcie_axi_awburst(if_mmi_ps_pcie_axi_awburst),
    .if_mmi_ps_pcie_axi_awlock(if_mmi_ps_pcie_axi_awlock),
    .if_mmi_ps_pcie_axi_awcache(if_mmi_ps_pcie_axi_awcache),
    .if_mmi_ps_pcie_axi_awprot(if_mmi_ps_pcie_axi_awprot),
    .if_mmi_ps_pcie_axi_awqos(if_mmi_ps_pcie_axi_awqos),
    .if_mmi_ps_pcie_axi_awuser(if_mmi_ps_pcie_axi_awuser),
    .if_mmi_ps_pcie_axi_wvalid(if_mmi_ps_pcie_axi_wvalid),
    .if_mmi_ps_pcie_axi_wlast(if_mmi_ps_pcie_axi_wlast),
    .if_mmi_ps_pcie_axi_wdata(if_mmi_ps_pcie_axi_wdata),
    .if_mmi_ps_pcie_axi_wstrb(if_mmi_ps_pcie_axi_wstrb),
    .if_mmi_ps_pcie_axi_wuser(if_mmi_ps_pcie_axi_wuser),
    .if_mmi_ps_pcie_axi_rready(if_mmi_ps_pcie_axi_rready),
    .if_mmi_ps_pcie_axi_bready(if_mmi_ps_pcie_axi_bready),
    .if_mmi_ps_merged_axi_arready(if_mmi_ps_merged_axi_arready),
    .if_mmi_ps_merged_axi_awready(if_mmi_ps_merged_axi_awready),
    .if_mmi_ps_merged_axi_wready(if_mmi_ps_merged_axi_wready),
    .if_mmi_ps_merged_axi_rvalid(if_mmi_ps_merged_axi_rvalid),
    .if_mmi_ps_merged_axi_rlast(if_mmi_ps_merged_axi_rlast),
    .if_mmi_ps_merged_axi_rid(if_mmi_ps_merged_axi_rid),
    .if_mmi_ps_merged_axi_rresp(if_mmi_ps_merged_axi_rresp),
    .if_mmi_ps_merged_axi_rdata(if_mmi_ps_merged_axi_rdata),
    .if_mmi_ps_merged_axi_ruser(if_mmi_ps_merged_axi_ruser),
    .if_mmi_ps_merged_axi_bvalid(if_mmi_ps_merged_axi_bvalid),
    .if_mmi_ps_merged_axi_bid(if_mmi_ps_merged_axi_bid),
    .if_mmi_ps_merged_axi_bresp(if_mmi_ps_merged_axi_bresp),
    .if_mmi_ps_merged_axi_buser(if_mmi_ps_merged_axi_buser),
    .if_mmi_ps_merged_axi_arvalid(if_mmi_ps_merged_axi_arvalid),
    .if_mmi_ps_merged_axi_arid(if_mmi_ps_merged_axi_arid),
    .if_mmi_ps_merged_axi_araddr(if_mmi_ps_merged_axi_araddr),
    .if_mmi_ps_merged_axi_arlen(if_mmi_ps_merged_axi_arlen),
    .if_mmi_ps_merged_axi_arsize(if_mmi_ps_merged_axi_arsize),
    .if_mmi_ps_merged_axi_arburst(if_mmi_ps_merged_axi_arburst),
    .if_mmi_ps_merged_axi_arlock(if_mmi_ps_merged_axi_arlock),
    .if_mmi_ps_merged_axi_arcache(if_mmi_ps_merged_axi_arcache),
    .if_mmi_ps_merged_axi_arprot(if_mmi_ps_merged_axi_arprot),
    .if_mmi_ps_merged_axi_arqos(if_mmi_ps_merged_axi_arqos),
    .if_mmi_ps_merged_axi_aruser(if_mmi_ps_merged_axi_aruser),
    .if_mmi_ps_merged_axi_awvalid(if_mmi_ps_merged_axi_awvalid),
    .if_mmi_ps_merged_axi_awid(if_mmi_ps_merged_axi_awid),
    .if_mmi_ps_merged_axi_awaddr(if_mmi_ps_merged_axi_awaddr),
    .if_mmi_ps_merged_axi_awlen(if_mmi_ps_merged_axi_awlen),
    .if_mmi_ps_merged_axi_awsize(if_mmi_ps_merged_axi_awsize),
    .if_mmi_ps_merged_axi_awburst(if_mmi_ps_merged_axi_awburst),
    .if_mmi_ps_merged_axi_awlock(if_mmi_ps_merged_axi_awlock),
    .if_mmi_ps_merged_axi_awcache(if_mmi_ps_merged_axi_awcache),
    .if_mmi_ps_merged_axi_awprot(if_mmi_ps_merged_axi_awprot),
    .if_mmi_ps_merged_axi_awqos(if_mmi_ps_merged_axi_awqos),
    .if_mmi_ps_merged_axi_awuser(if_mmi_ps_merged_axi_awuser),
    .if_mmi_ps_merged_axi_wvalid(if_mmi_ps_merged_axi_wvalid),
    .if_mmi_ps_merged_axi_wlast(if_mmi_ps_merged_axi_wlast),
    .if_mmi_ps_merged_axi_wdata(if_mmi_ps_merged_axi_wdata),
    .if_mmi_ps_merged_axi_wstrb(if_mmi_ps_merged_axi_wstrb),
    .if_mmi_ps_merged_axi_wuser(if_mmi_ps_merged_axi_wuser),
    .if_mmi_ps_merged_axi_rready(if_mmi_ps_merged_axi_rready),
    .if_mmi_ps_merged_axi_bready(if_mmi_ps_merged_axi_bready),
    .if_mmi_ps_dc_axi_arready(if_mmi_ps_dc_axi_arready),
    .if_mmi_ps_dc_axi_awready(if_mmi_ps_dc_axi_awready),
    .if_mmi_ps_dc_axi_wready(if_mmi_ps_dc_axi_wready),
    .if_mmi_ps_dc_axi_rvalid(if_mmi_ps_dc_axi_rvalid),
    .if_mmi_ps_dc_axi_rlast(if_mmi_ps_dc_axi_rlast),
    .if_mmi_ps_dc_axi_rid(if_mmi_ps_dc_axi_rid),
    .if_mmi_ps_dc_axi_rresp(if_mmi_ps_dc_axi_rresp),
    .if_mmi_ps_dc_axi_rdata(if_mmi_ps_dc_axi_rdata),
    .if_mmi_ps_dc_axi_ruser(if_mmi_ps_dc_axi_ruser),
    .if_mmi_ps_dc_axi_bvalid(if_mmi_ps_dc_axi_bvalid),
    .if_mmi_ps_dc_axi_bid(if_mmi_ps_dc_axi_bid),
    .if_mmi_ps_dc_axi_bresp(if_mmi_ps_dc_axi_bresp),
    .if_mmi_ps_dc_axi_buser(if_mmi_ps_dc_axi_buser),
    .if_mmi_ps_dc_axi_arvalid(if_mmi_ps_dc_axi_arvalid),
    .if_mmi_ps_dc_axi_arid(if_mmi_ps_dc_axi_arid),
    .if_mmi_ps_dc_axi_araddr(if_mmi_ps_dc_axi_araddr),
    .if_mmi_ps_dc_axi_arlen(if_mmi_ps_dc_axi_arlen),
    .if_mmi_ps_dc_axi_arsize(if_mmi_ps_dc_axi_arsize),
    .if_mmi_ps_dc_axi_arburst(if_mmi_ps_dc_axi_arburst),
    .if_mmi_ps_dc_axi_arlock(if_mmi_ps_dc_axi_arlock),
    .if_mmi_ps_dc_axi_arcache(if_mmi_ps_dc_axi_arcache),
    .if_mmi_ps_dc_axi_arprot(if_mmi_ps_dc_axi_arprot),
    .if_mmi_ps_dc_axi_arqos(if_mmi_ps_dc_axi_arqos),
    .if_mmi_ps_dc_axi_aruser(if_mmi_ps_dc_axi_aruser),
    .if_mmi_ps_dc_axi_awvalid(if_mmi_ps_dc_axi_awvalid),
    .if_mmi_ps_dc_axi_awid(if_mmi_ps_dc_axi_awid),
    .if_mmi_ps_dc_axi_awaddr(if_mmi_ps_dc_axi_awaddr),
    .if_mmi_ps_dc_axi_awlen(if_mmi_ps_dc_axi_awlen),
    .if_mmi_ps_dc_axi_awsize(if_mmi_ps_dc_axi_awsize),
    .if_mmi_ps_dc_axi_awburst(if_mmi_ps_dc_axi_awburst),
    .if_mmi_ps_dc_axi_awlock(if_mmi_ps_dc_axi_awlock),
    .if_mmi_ps_dc_axi_awcache(if_mmi_ps_dc_axi_awcache),
    .if_mmi_ps_dc_axi_awprot(if_mmi_ps_dc_axi_awprot),
    .if_mmi_ps_dc_axi_awqos(if_mmi_ps_dc_axi_awqos),
    .if_mmi_ps_dc_axi_awuser(if_mmi_ps_dc_axi_awuser),
    .if_mmi_ps_dc_axi_wvalid(if_mmi_ps_dc_axi_wvalid),
    .if_mmi_ps_dc_axi_wlast(if_mmi_ps_dc_axi_wlast),
    .if_mmi_ps_dc_axi_wdata(if_mmi_ps_dc_axi_wdata),
    .if_mmi_ps_dc_axi_wstrb(if_mmi_ps_dc_axi_wstrb),
    .if_mmi_ps_dc_axi_wuser(if_mmi_ps_dc_axi_wuser),
    .if_mmi_ps_dc_axi_rready(if_mmi_ps_dc_axi_rready),
    .if_mmi_ps_dc_axi_bready(if_mmi_ps_dc_axi_bready),
    .if_mmi_ps_gpu_acelite_awready(if_mmi_ps_gpu_acelite_awready),
    .if_mmi_ps_gpu_acelite_wready(if_mmi_ps_gpu_acelite_wready),
    .if_mmi_ps_gpu_acelite_bid(if_mmi_ps_gpu_acelite_bid),
    .if_mmi_ps_gpu_acelite_bresp(if_mmi_ps_gpu_acelite_bresp),
    .if_mmi_ps_gpu_acelite_bvalid(if_mmi_ps_gpu_acelite_bvalid),
    .if_mmi_ps_gpu_acelite_arready(if_mmi_ps_gpu_acelite_arready),
    .if_mmi_ps_gpu_acelite_rid(if_mmi_ps_gpu_acelite_rid),
    .if_mmi_ps_gpu_acelite_rdata(if_mmi_ps_gpu_acelite_rdata),
    .if_mmi_ps_gpu_acelite_rvalid(if_mmi_ps_gpu_acelite_rvalid),
    .if_mmi_ps_gpu_acelite_rlast(if_mmi_ps_gpu_acelite_rlast),
    .if_mmi_ps_gpu_acelite_rresp(if_mmi_ps_gpu_acelite_rresp),
    .if_mmi_ps_gpu_acelite_awsnoop(if_mmi_ps_gpu_acelite_awsnoop),
    .if_mmi_ps_gpu_acelite_awdomain(if_mmi_ps_gpu_acelite_awdomain),
    .if_mmi_ps_gpu_acelite_awuser(if_mmi_ps_gpu_acelite_awuser),
    .if_mmi_ps_gpu_acelite_awid(if_mmi_ps_gpu_acelite_awid),
    .if_mmi_ps_gpu_acelite_awaddr(if_mmi_ps_gpu_acelite_awaddr),
    .if_mmi_ps_gpu_acelite_awlen(if_mmi_ps_gpu_acelite_awlen),
    .if_mmi_ps_gpu_acelite_awsize(if_mmi_ps_gpu_acelite_awsize),
    .if_mmi_ps_gpu_acelite_awburst(if_mmi_ps_gpu_acelite_awburst),
    .if_mmi_ps_gpu_acelite_awlock(if_mmi_ps_gpu_acelite_awlock),
    .if_mmi_ps_gpu_acelite_awcache(if_mmi_ps_gpu_acelite_awcache),
    .if_mmi_ps_gpu_acelite_awprot(if_mmi_ps_gpu_acelite_awprot),
    .if_mmi_ps_gpu_acelite_awvalid(if_mmi_ps_gpu_acelite_awvalid),
    .if_mmi_ps_gpu_acelite_awqos(if_mmi_ps_gpu_acelite_awqos),
    .if_mmi_ps_gpu_acelite_wstrb(if_mmi_ps_gpu_acelite_wstrb),
    .if_mmi_ps_gpu_acelite_wlast(if_mmi_ps_gpu_acelite_wlast),
    .if_mmi_ps_gpu_acelite_wdata(if_mmi_ps_gpu_acelite_wdata),
    .if_mmi_ps_gpu_acelite_wvalid(if_mmi_ps_gpu_acelite_wvalid),
    .if_mmi_ps_gpu_acelite_bready(if_mmi_ps_gpu_acelite_bready),
    .if_mmi_ps_gpu_acelite_aruser(if_mmi_ps_gpu_acelite_aruser),
    .if_mmi_ps_gpu_acelite_arid(if_mmi_ps_gpu_acelite_arid),
    .if_mmi_ps_gpu_acelite_araddr(if_mmi_ps_gpu_acelite_araddr),
    .if_mmi_ps_gpu_acelite_arlen(if_mmi_ps_gpu_acelite_arlen),
    .if_mmi_ps_gpu_acelite_arsize(if_mmi_ps_gpu_acelite_arsize),
    .if_mmi_ps_gpu_acelite_arburst(if_mmi_ps_gpu_acelite_arburst),
    .if_mmi_ps_gpu_acelite_arlock(if_mmi_ps_gpu_acelite_arlock),
    .if_mmi_ps_gpu_acelite_arcache(if_mmi_ps_gpu_acelite_arcache),
    .if_mmi_ps_gpu_acelite_arprot(if_mmi_ps_gpu_acelite_arprot),
    .if_mmi_ps_gpu_acelite_arvalid(if_mmi_ps_gpu_acelite_arvalid),
    .if_mmi_ps_gpu_acelite_arsnoop(if_mmi_ps_gpu_acelite_arsnoop),
    .if_mmi_ps_gpu_acelite_ardomain(if_mmi_ps_gpu_acelite_ardomain),
    .if_mmi_ps_gpu_acelite_arqos(if_mmi_ps_gpu_acelite_arqos),
    .if_mmi_ps_gpu_acelite_rready(if_mmi_ps_gpu_acelite_rready),
    .pl_ps_mmi_irq0(pl_ps_mmi_irq0),
    .pl_ps_mmi_irq1(pl_ps_mmi_irq1),
    .ps_axi_cfg_clk(ps_axi_cfg_clk),
    .if_ps_mmi_cfg_axi_arvalid(if_ps_mmi_cfg_axi_arvalid),
    .if_ps_mmi_cfg_axi_arid(if_ps_mmi_cfg_axi_arid),
    .if_ps_mmi_cfg_axi_araddr(if_ps_mmi_cfg_axi_araddr),
    .if_ps_mmi_cfg_axi_arlen(if_ps_mmi_cfg_axi_arlen),
    .if_ps_mmi_cfg_axi_arsize(if_ps_mmi_cfg_axi_arsize),
    .if_ps_mmi_cfg_axi_arburst(if_ps_mmi_cfg_axi_arburst),
    .if_ps_mmi_cfg_axi_arcache(if_ps_mmi_cfg_axi_arcache),
    .if_ps_mmi_cfg_axi_arprot(if_ps_mmi_cfg_axi_arprot),
    .if_ps_mmi_cfg_axi_aruser(if_ps_mmi_cfg_axi_aruser),
    .if_ps_mmi_cfg_axi_awvalid(if_ps_mmi_cfg_axi_awvalid),
    .if_ps_mmi_cfg_axi_awid(if_ps_mmi_cfg_axi_awid),
    .if_ps_mmi_cfg_axi_awaddr(if_ps_mmi_cfg_axi_awaddr),
    .if_ps_mmi_cfg_axi_awlen(if_ps_mmi_cfg_axi_awlen),
    .if_ps_mmi_cfg_axi_awsize(if_ps_mmi_cfg_axi_awsize),
    .if_ps_mmi_cfg_axi_awburst(if_ps_mmi_cfg_axi_awburst),
    .if_ps_mmi_cfg_axi_awcache(if_ps_mmi_cfg_axi_awcache),
    .if_ps_mmi_cfg_axi_awprot(if_ps_mmi_cfg_axi_awprot),
    .if_ps_mmi_cfg_axi_awuser(if_ps_mmi_cfg_axi_awuser),
    .if_ps_mmi_cfg_axi_wvalid(if_ps_mmi_cfg_axi_wvalid),
    .if_ps_mmi_cfg_axi_wlast(if_ps_mmi_cfg_axi_wlast),
    .if_ps_mmi_cfg_axi_wdata(if_ps_mmi_cfg_axi_wdata),
    .if_ps_mmi_cfg_axi_wstrb(if_ps_mmi_cfg_axi_wstrb),
    .if_ps_mmi_cfg_axi_wuser(if_ps_mmi_cfg_axi_wuser),
    .if_ps_mmi_cfg_axi_rready(if_ps_mmi_cfg_axi_rready),
    .if_ps_mmi_cfg_axi_bready(if_ps_mmi_cfg_axi_bready),
    .if_ps_mmi_cfg_axi_arready(if_ps_mmi_cfg_axi_arready),
    .if_ps_mmi_cfg_axi_awready(if_ps_mmi_cfg_axi_awready),
    .if_ps_mmi_cfg_axi_wready(if_ps_mmi_cfg_axi_wready),
    .if_ps_mmi_cfg_axi_rvalid(if_ps_mmi_cfg_axi_rvalid),
    .if_ps_mmi_cfg_axi_rlast(if_ps_mmi_cfg_axi_rlast),
    .if_ps_mmi_cfg_axi_rid(if_ps_mmi_cfg_axi_rid),
    .if_ps_mmi_cfg_axi_rresp(if_ps_mmi_cfg_axi_rresp),
    .if_ps_mmi_cfg_axi_rdata(if_ps_mmi_cfg_axi_rdata),
    .if_ps_mmi_cfg_axi_ruser(if_ps_mmi_cfg_axi_ruser),
    .if_ps_mmi_cfg_axi_bvalid(if_ps_mmi_cfg_axi_bvalid),
    .if_ps_mmi_cfg_axi_bid(if_ps_mmi_cfg_axi_bid),
    .if_ps_mmi_cfg_axi_bresp(if_ps_mmi_cfg_axi_bresp),
    .pcie0_perst_n(pcie0_perst_n),
    .pcie1_perst_n(pcie1_perst_n),
    .if_ps_mmi_pcsr_pcr_initstate(if_ps_mmi_pcsr_pcr_initstate),
    .if_ps_mmi_pcsr_pcr_holdstate(if_ps_mmi_pcsr_pcr_holdstate),
    .if_ps_mmi_pcsr_pcr_fabricen(if_ps_mmi_pcsr_pcr_fabricen),
    .if_ps_mmi_pcsr_pcr_mmi_other_scanclr(if_ps_mmi_pcsr_pcr_mmi_other_scanclr),
    .if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr(if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr),
    .if_mmi_ps_gpu_acelite_awreadychk(if_mmi_ps_gpu_acelite_awreadychk),
    .if_mmi_ps_gpu_acelite_wreadychk(if_mmi_ps_gpu_acelite_wreadychk),
    .if_mmi_ps_gpu_acelite_bvalidchk(if_mmi_ps_gpu_acelite_bvalidchk),
    .if_mmi_ps_gpu_acelite_bidchk(if_mmi_ps_gpu_acelite_bidchk),
    .if_mmi_ps_gpu_acelite_brespchk(if_mmi_ps_gpu_acelite_brespchk),
    .if_mmi_ps_gpu_acelite_arreadychk(if_mmi_ps_gpu_acelite_arreadychk),
    .if_mmi_ps_gpu_acelite_rvalidchk(if_mmi_ps_gpu_acelite_rvalidchk),
    .if_mmi_ps_gpu_acelite_rdatachk(if_mmi_ps_gpu_acelite_rdatachk),
    .if_mmi_ps_gpu_acelite_rrespchk(if_mmi_ps_gpu_acelite_rrespchk),
    .if_mmi_ps_gpu_acelite_rlastchk(if_mmi_ps_gpu_acelite_rlastchk),
    .if_mmi_ps_gpu_acelite_ridchk(if_mmi_ps_gpu_acelite_ridchk),
    .if_mmi_ps_dc_axi_arreadychk(if_mmi_ps_dc_axi_arreadychk),
    .if_mmi_ps_dc_axi_awreadychk(if_mmi_ps_dc_axi_awreadychk),
    .if_mmi_ps_dc_axi_wreadychk(if_mmi_ps_dc_axi_wreadychk),
    .if_mmi_ps_dc_axi_rvalidchk(if_mmi_ps_dc_axi_rvalidchk),
    .if_mmi_ps_dc_axi_rdatachk(if_mmi_ps_dc_axi_rdatachk),
    .if_mmi_ps_dc_axi_rrespchk(if_mmi_ps_dc_axi_rrespchk),
    .if_mmi_ps_dc_axi_rlastchk(if_mmi_ps_dc_axi_rlastchk),
    .if_mmi_ps_dc_axi_ruserchk(if_mmi_ps_dc_axi_ruserchk),
    .if_mmi_ps_dc_axi_ridchk(if_mmi_ps_dc_axi_ridchk),
    .if_mmi_ps_dc_axi_bvalidchk(if_mmi_ps_dc_axi_bvalidchk),
    .if_mmi_ps_dc_axi_bidchk(if_mmi_ps_dc_axi_bidchk),
    .if_mmi_ps_dc_axi_brespchk(if_mmi_ps_dc_axi_brespchk),
    .if_mmi_ps_dc_axi_buserchk(if_mmi_ps_dc_axi_buserchk),
    .hsdp_perst_n(hsdp_perst_n),
    .ps_gt_hsdp_pipeclk(ps_gt_hsdp_pipeclk),
    .ps_gt_hsdp_rxusrclk(ps_gt_hsdp_rxusrclk),
    .ps_mmi_dc_t10mode_clk(ps_mmi_dc_t10mode_clk),
    .ps_mmi_dc_t10mode_i2s_clk(ps_mmi_dc_t10mode_i2s_clk),
    .if_ps_gtyp_hsdp_txdata(if_ps_gtyp_hsdp_txdata),
    .if_ps_gtyp_hsdp_powerdown(if_ps_gtyp_hsdp_powerdown),
    .if_ps_gtyp_hsdp_rxpolarity(if_ps_gtyp_hsdp_rxpolarity),
    .if_ps_gtyp_hsdp_txdeemph(if_ps_gtyp_hsdp_txdeemph),
    .if_ps_gtyp_hsdp_txmargin(if_ps_gtyp_hsdp_txmargin),
    .if_ps_gtyp_hsdp_txswing(if_ps_gtyp_hsdp_txswing),
    .if_ps_gtyp_hsdp_txprecursor(if_ps_gtyp_hsdp_txprecursor),
    .if_ps_gtyp_hsdp_txpostcursor(if_ps_gtyp_hsdp_txpostcursor),
    .if_ps_gtyp_hsdp_txmaincursor(if_ps_gtyp_hsdp_txmaincursor),
    .if_ps_gtyp_hsdp_rxtermination(if_ps_gtyp_hsdp_rxtermination),
    .if_ps_gtyp_hsdp_txheader(if_ps_gtyp_hsdp_txheader),
    .if_ps_gtyp_hsdp_txsequence(if_ps_gtyp_hsdp_txsequence),
    .if_ps_gtyp_hsdp_rxgearboxslip(if_ps_gtyp_hsdp_rxgearboxslip),
    .if_ps_gtyp_hsdp_rxpcsreset(if_ps_gtyp_hsdp_rxpcsreset),
    .if_pl_gtyp_fti64_dmonfiforeset(if_pl_gtyp_fti64_dmonfiforeset),
    .if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone(if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone),
    .if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass(if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass),
    .if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone(if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone),
    .if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass(if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass),
    .if_mmi_ps_isr_corr_event(if_mmi_ps_isr_corr_event),
    .if_mmi_ps_isr_uncorr_event(if_mmi_ps_isr_uncorr_event),
    .if_mmi_ps_isr_misc_event(if_mmi_ps_isr_misc_event),
    .if_mmi_ps_isr_pcie0_misc_event(if_mmi_ps_isr_pcie0_misc_event),
    .if_mmi_ps_isr_pcie1_misc_event(if_mmi_ps_isr_pcie1_misc_event),
    .if_mmi_ps_isr_gem_misc_event(if_mmi_ps_isr_gem_misc_event),
    .if_mmi_ps_isr_hdcp_misc_event(if_mmi_ps_isr_hdcp_misc_event),
    .if_mmi_ps_isr_dp_misc_event(if_mmi_ps_isr_dp_misc_event),
    .if_mmi_ps_isr_dc_misc_event(if_mmi_ps_isr_dc_misc_event),
    .if_mmi_ps_isr_usbdrd_misc_event(if_mmi_ps_isr_usbdrd_misc_event),
    .if_mmi_ps_isr_usbphy_misc_event(if_mmi_ps_isr_usbphy_misc_event),
    .if_mmi_ps_isr_pcie0_cor_event(if_mmi_ps_isr_pcie0_cor_event),
    .if_mmi_ps_isr_pcie1_cor_event(if_mmi_ps_isr_pcie1_cor_event),
    .if_mmi_ps_isr_gem_cor_event(if_mmi_ps_isr_gem_cor_event),
    .if_mmi_ps_isr_dc_cor_event(if_mmi_ps_isr_dc_cor_event),
    .if_mmi_ps_isr_udh_cor_event(if_mmi_ps_isr_udh_cor_event),
    .if_mmi_ps_isr_udh_misc_event(if_mmi_ps_isr_udh_misc_event),
    .if_mmi_ps_isr_gpu_cor_event(if_mmi_ps_isr_gpu_cor_event),
    .if_mmi_ps_isr_gpu_misc_event(if_mmi_ps_isr_gpu_misc_event),
    .if_mmi_ps_gpu_acelite_awakeup(if_mmi_ps_gpu_acelite_awakeup),
    .if_mmi_ps_gpu_acelite_awvalidchk(if_mmi_ps_gpu_acelite_awvalidchk),
    .if_mmi_ps_gpu_acelite_awidchk(if_mmi_ps_gpu_acelite_awidchk),
    .if_mmi_ps_gpu_acelite_awaddrchk(if_mmi_ps_gpu_acelite_awaddrchk),
    .if_mmi_ps_gpu_acelite_awlenchk(if_mmi_ps_gpu_acelite_awlenchk),
    .if_mmi_ps_gpu_acelite_awctlchk0(if_mmi_ps_gpu_acelite_awctlchk0),
    .if_mmi_ps_gpu_acelite_awctlchk1(if_mmi_ps_gpu_acelite_awctlchk1),
    .if_mmi_ps_gpu_acelite_awctlchk2(if_mmi_ps_gpu_acelite_awctlchk2),
    .if_mmi_ps_gpu_acelite_awuserchk(if_mmi_ps_gpu_acelite_awuserchk),
    .if_mmi_ps_gpu_acelite_wvalidchk(if_mmi_ps_gpu_acelite_wvalidchk),
    .if_mmi_ps_gpu_acelite_wdatachk(if_mmi_ps_gpu_acelite_wdatachk),
    .if_mmi_ps_gpu_acelite_wlastchk(if_mmi_ps_gpu_acelite_wlastchk),
    .if_mmi_ps_gpu_acelite_wstrbchk(if_mmi_ps_gpu_acelite_wstrbchk),
    .if_mmi_ps_gpu_acelite_breadychk(if_mmi_ps_gpu_acelite_breadychk),
    .if_mmi_ps_gpu_acelite_arvalidchk(if_mmi_ps_gpu_acelite_arvalidchk),
    .if_mmi_ps_gpu_acelite_aridchk(if_mmi_ps_gpu_acelite_aridchk),
    .if_mmi_ps_gpu_acelite_araddrchk(if_mmi_ps_gpu_acelite_araddrchk),
    .if_mmi_ps_gpu_acelite_arlenchk(if_mmi_ps_gpu_acelite_arlenchk),
    .if_mmi_ps_gpu_acelite_arctlchk0(if_mmi_ps_gpu_acelite_arctlchk0),
    .if_mmi_ps_gpu_acelite_arctlchk1(if_mmi_ps_gpu_acelite_arctlchk1),
    .if_mmi_ps_gpu_acelite_arctlchk2(if_mmi_ps_gpu_acelite_arctlchk2),
    .if_mmi_ps_gpu_acelite_aruserchk(if_mmi_ps_gpu_acelite_aruserchk),
    .if_mmi_ps_gpu_acelite_rreadychk(if_mmi_ps_gpu_acelite_rreadychk),
    .if_mmi_ps_gpu_acelite_awakeupchk(if_mmi_ps_gpu_acelite_awakeupchk),
    .if_mmi_ps_dc_axi_arvalidchk(if_mmi_ps_dc_axi_arvalidchk),
    .if_mmi_ps_dc_axi_aridchk(if_mmi_ps_dc_axi_aridchk),
    .if_mmi_ps_dc_axi_araddrchk(if_mmi_ps_dc_axi_araddrchk),
    .if_mmi_ps_dc_axi_arlenchk(if_mmi_ps_dc_axi_arlenchk),
    .if_mmi_ps_dc_axi_arctlchk0(if_mmi_ps_dc_axi_arctlchk0),
    .if_mmi_ps_dc_axi_arctlchk1(if_mmi_ps_dc_axi_arctlchk1),
    .if_mmi_ps_dc_axi_aruserchk(if_mmi_ps_dc_axi_aruserchk),
    .if_mmi_ps_dc_axi_awvalidchk(if_mmi_ps_dc_axi_awvalidchk),
    .if_mmi_ps_dc_axi_awidchk(if_mmi_ps_dc_axi_awidchk),
    .if_mmi_ps_dc_axi_awaddrchk(if_mmi_ps_dc_axi_awaddrchk),
    .if_mmi_ps_dc_axi_awlenchk(if_mmi_ps_dc_axi_awlenchk),
    .if_mmi_ps_dc_axi_awctlchk0(if_mmi_ps_dc_axi_awctlchk0),
    .if_mmi_ps_dc_axi_awctlchk1(if_mmi_ps_dc_axi_awctlchk1),
    .if_mmi_ps_dc_axi_awuserchk(if_mmi_ps_dc_axi_awuserchk),
    .if_mmi_ps_dc_axi_wvalidchk(if_mmi_ps_dc_axi_wvalidchk),
    .if_mmi_ps_dc_axi_wdatachk(if_mmi_ps_dc_axi_wdatachk),
    .if_mmi_ps_dc_axi_wstrbchk(if_mmi_ps_dc_axi_wstrbchk),
    .if_mmi_ps_dc_axi_wlastchk(if_mmi_ps_dc_axi_wlastchk),
    .if_mmi_ps_dc_axi_wuserchk(if_mmi_ps_dc_axi_wuserchk),
    .if_mmi_ps_dc_axi_rreadychk(if_mmi_ps_dc_axi_rreadychk),
    .if_mmi_ps_dc_axi_breadychk(if_mmi_ps_dc_axi_breadychk),
    .gt_ps_hsdp_txoutclk(gt_ps_hsdp_txoutclk),
    .gt_ps_hsdp_rxoutclk(gt_ps_hsdp_rxoutclk),
    .mmi_rclk_0(mmi_rclk_0),
    .if_ps_gtyp_hsdp_rxdata(if_ps_gtyp_hsdp_rxdata),
    .if_ps_gtyp_hsdp_rxdatavalid(if_ps_gtyp_hsdp_rxdatavalid),
    .if_ps_gtyp_hsdp_rxheader(if_ps_gtyp_hsdp_rxheader),
    .if_ps_gtyp_hsdp_rxheadervalid(if_ps_gtyp_hsdp_rxheadervalid),
    .if_ps_gtyp_hsdp_txresetdone(if_ps_gtyp_hsdp_txresetdone),
    .if_ps_gtyp_hsdp_rxresetdone(if_ps_gtyp_hsdp_rxresetdone),
    .if_ps_gtyp_hsdp_phyready(if_ps_gtyp_hsdp_phyready),
    .if_pl_gtyp_fti64_dmonitorout(if_pl_gtyp_fti64_dmonitorout),
    .ps_mmi_ref_clk(ps_mmi_ref_clk),
    .ps_mmi_dbg_raw_rst_n(ps_mmi_dbg_raw_rst_n),
    .fpd_mmi_por_n(fpd_mmi_por_n),
    .fpx_mmi_topsw_clk(fpx_mmi_topsw_clk),
    .ps_mmi_stc_100mhz_clk(ps_mmi_stc_100mhz_clk),
    .ps_mmi_stc_cnt_load(ps_mmi_stc_cnt_load),
    .pspl_mmi_aux_ref_clk(pspl_mmi_aux_ref_clk),
    .fpd_init_vccaux_lvlsh_b(fpd_init_vccaux_lvlsh_b),
    .ps_tsu_clk(ps_tsu_clk),
    .ps_gem_tsu_rstn(ps_gem_tsu_rstn),
    .ps_mmi_ext_tsu_timer(ps_mmi_ext_tsu_timer),
    .pspl_mmi_gem_tsu_inc_ctrl(pspl_mmi_gem_tsu_inc_ctrl),
    .ps_mmi_mdio_in(ps_mmi_mdio_in),
    .lpd_mmi_switch_timeout_cnt(lpd_mmi_switch_timeout_cnt),
    .mmi_ps_mdc(mmi_ps_mdc),
    .mmi_ps_mdio_en(mmi_ps_mdio_en),
    .mmi_ps_mdio_out(mmi_ps_mdio_out),
    .ps_mmi_mio_dp_sink_hpd_i(ps_mmi_mio_dp_sink_hpd_i),
    .ps_mmi_sysmon_clk(ps_mmi_sysmon_clk),
    .pspl_mmi_gt_fti_dmonitor_clk(pspl_mmi_gt_fti_dmonitor_clk)
  );
endmodule
