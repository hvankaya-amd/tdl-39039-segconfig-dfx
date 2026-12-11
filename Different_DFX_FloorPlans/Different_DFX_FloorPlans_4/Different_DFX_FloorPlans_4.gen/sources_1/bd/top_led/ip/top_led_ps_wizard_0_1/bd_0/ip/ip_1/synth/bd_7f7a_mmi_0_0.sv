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


// IP VLNV: xilinx.com:ip:mmi:1.0
// IP Revision: 6

(* X_CORE_INFO = "bd_7f7a_mmi_0_0_core_top,Vivado 2026.1" *)
(* CHECK_LICENSE_TYPE = "bd_7f7a_mmi_0_0,bd_7f7a_mmi_0_0_core_top,{}" *)
(* CORE_GENERATION_INFO = "bd_7f7a_mmi_0_0,bd_7f7a_mmi_0_0_core_top,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=mmi,x_ipVersion=1.0,x_ipCoreRevision=6,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,C_DISPLAY_CONTROLLER_MODE=FUNCTIONAL,C_DISPLAY_PORT_LANES=2,C_DISPLAY_PORT_ENABLE=OFF,C_STREAM0_PIXEL=4,C_STREAM0_PIXEL_ST=143,C_STREAM1_PIXEL=2,C_STREAM1_PIXEL_ST=71,C_LIVE_VIDEO0_ALPHA_EN=0,C_LIVE_VIDEO1_ALPHA_EN=0,C_LIVE_VIDEO0_EN=1,C_LIVE_VIDEO1_EN=1,C_GPU_FREQUENCY=900,C_GPU_CORE0_ACTIVITY_FACTOR=1\
,C_GPU_CORE0_CLOCK_ENABLE=ON,C_GPU_CORE0_POWER_ENABLE=ON,C_GPU_CORE1_ACTIVITY_FACTOR=1,C_GPU_CORE1_CLOCK_ENABLE=ON,C_GPU_CORE1_POWER_ENABLE=ON,C_GPU_CORE2_ACTIVITY_FACTOR=1,C_GPU_CORE2_CLOCK_ENABLE=ON,C_GPU_CORE2_POWER_ENABLE=ON,C_GPU_CORE3_ACTIVITY_FACTOR=1,C_GPU_CORE3_CLOCK_ENABLE=ON,C_GPU_CORE3_POWER_ENABLE=ON,C_SLICE0_ACTIVITY_FACTOR=1,C_SLICE0_CLOCK_ENABLE=ON,C_SLICE0_POWER_ENABLE=ON,C_SLICE1_ACTIVITY_FACTOR=1,C_SLICE1_CLOCK_ENABLE=ON,C_SLICE1_POWER_ENABLE=ON,C_PCIE0_LINK_SPEED=GEN4,C_PCIE1\
_LINK_SPEED=GEN4,C_PCIE0_LINK_WIDTH=NONE,C_PCIE1_LINK_WIDTH=NONE,C_USB2_ENABLE=OFF,C_USB3_ENABLE=OFF,C_ETHERNET_ENABLE=OFF,C_LIVE_AUDIO_EN=0,C_LIVE00_SDP_EN=0,C_LIVE01_SDP_EN=0,C_DP_EXT_INTERRUPTS_EN=0,C_DPDC_OPERATING_MODE=DC_Functional,C_DPDC_PRESENTATION_MODE=Live,C_STREAM0_PIXEL_MODE=None,C_STREAM1_PIXEL_MODE=None,C_STREAM2_PIXEL_MODE=None,C_STREAM3_PIXEL_MODE=None,C_DC_FEEDBACK=0,C_STREAM0_EN=0,C_STREAM1_EN=0,C_STREAM2_EN=0,C_STREAM3_EN=0}" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module bd_7f7a_mmi_0_0 (
  if_ps_mmi_cfg_axi_arvalid,
  if_ps_mmi_cfg_axi_arready,
  if_ps_mmi_cfg_axi_arid,
  if_ps_mmi_cfg_axi_araddr,
  if_ps_mmi_cfg_axi_arlen,
  if_ps_mmi_cfg_axi_arsize,
  if_ps_mmi_cfg_axi_arburst,
  if_ps_mmi_cfg_axi_arcache,
  if_ps_mmi_cfg_axi_arprot,
  if_ps_mmi_cfg_axi_aruser,
  if_ps_mmi_cfg_axi_awvalid,
  if_ps_mmi_cfg_axi_awready,
  if_ps_mmi_cfg_axi_awid,
  if_ps_mmi_cfg_axi_awaddr,
  if_ps_mmi_cfg_axi_awlen,
  if_ps_mmi_cfg_axi_awsize,
  if_ps_mmi_cfg_axi_awburst,
  if_ps_mmi_cfg_axi_awcache,
  if_ps_mmi_cfg_axi_awprot,
  if_ps_mmi_cfg_axi_awuser,
  if_ps_mmi_cfg_axi_wvalid,
  if_ps_mmi_cfg_axi_wready,
  if_ps_mmi_cfg_axi_wlast,
  if_ps_mmi_cfg_axi_wdata,
  if_ps_mmi_cfg_axi_wstrb,
  if_ps_mmi_cfg_axi_wuser,
  if_ps_mmi_cfg_axi_rvalid,
  if_ps_mmi_cfg_axi_rready,
  if_ps_mmi_cfg_axi_rlast,
  if_ps_mmi_cfg_axi_rid,
  if_ps_mmi_cfg_axi_rresp,
  if_ps_mmi_cfg_axi_rdata,
  if_ps_mmi_cfg_axi_ruser,
  if_ps_mmi_cfg_axi_bvalid,
  if_ps_mmi_cfg_axi_bready,
  if_ps_mmi_cfg_axi_bid,
  if_ps_mmi_cfg_axi_bresp,
  if_ps_mmi_pcsr_pcr_initstate,
  if_ps_mmi_pcsr_pcr_holdstate,
  if_ps_mmi_pcsr_pcr_fabricen,
  if_ps_mmi_pcsr_pcr_mmi_other_scanclr,
  if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr,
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
  if_mmi_ps_gpu_acelite_awready,
  if_mmi_ps_gpu_acelite_awqos,
  if_mmi_ps_gpu_acelite_awakeup,
  if_mmi_ps_gpu_acelite_wstrb,
  if_mmi_ps_gpu_acelite_wlast,
  if_mmi_ps_gpu_acelite_wdata,
  if_mmi_ps_gpu_acelite_wvalid,
  if_mmi_ps_gpu_acelite_wready,
  if_mmi_ps_gpu_acelite_bid,
  if_mmi_ps_gpu_acelite_bresp,
  if_mmi_ps_gpu_acelite_bvalid,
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
  if_mmi_ps_gpu_acelite_arready,
  if_mmi_ps_gpu_acelite_arsnoop,
  if_mmi_ps_gpu_acelite_ardomain,
  if_mmi_ps_gpu_acelite_arqos,
  if_mmi_ps_gpu_acelite_rid,
  if_mmi_ps_gpu_acelite_rdata,
  if_mmi_ps_gpu_acelite_rvalid,
  if_mmi_ps_gpu_acelite_rready,
  if_mmi_ps_gpu_acelite_rlast,
  if_mmi_ps_gpu_acelite_rresp,
  if_mmi_ps_gpu_acelite_awvalidchk,
  if_mmi_ps_gpu_acelite_awreadychk,
  if_mmi_ps_gpu_acelite_awidchk,
  if_mmi_ps_gpu_acelite_awaddrchk,
  if_mmi_ps_gpu_acelite_awlenchk,
  if_mmi_ps_gpu_acelite_awctlchk0,
  if_mmi_ps_gpu_acelite_awctlchk1,
  if_mmi_ps_gpu_acelite_awctlchk2,
  if_mmi_ps_gpu_acelite_awuserchk,
  if_mmi_ps_gpu_acelite_wvalidchk,
  if_mmi_ps_gpu_acelite_wreadychk,
  if_mmi_ps_gpu_acelite_wdatachk,
  if_mmi_ps_gpu_acelite_wlastchk,
  if_mmi_ps_gpu_acelite_wstrbchk,
  if_mmi_ps_gpu_acelite_bvalidchk,
  if_mmi_ps_gpu_acelite_breadychk,
  if_mmi_ps_gpu_acelite_bidchk,
  if_mmi_ps_gpu_acelite_brespchk,
  if_mmi_ps_gpu_acelite_arvalidchk,
  if_mmi_ps_gpu_acelite_arreadychk,
  if_mmi_ps_gpu_acelite_aridchk,
  if_mmi_ps_gpu_acelite_araddrchk,
  if_mmi_ps_gpu_acelite_arlenchk,
  if_mmi_ps_gpu_acelite_arctlchk0,
  if_mmi_ps_gpu_acelite_arctlchk1,
  if_mmi_ps_gpu_acelite_arctlchk2,
  if_mmi_ps_gpu_acelite_aruserchk,
  if_mmi_ps_gpu_acelite_rvalidchk,
  if_mmi_ps_gpu_acelite_rreadychk,
  if_mmi_ps_gpu_acelite_rdatachk,
  if_mmi_ps_gpu_acelite_rrespchk,
  if_mmi_ps_gpu_acelite_rlastchk,
  if_mmi_ps_gpu_acelite_ridchk,
  if_mmi_ps_gpu_acelite_awakeupchk,
  if_ps_mmi_pcie_axi_arvalid,
  if_ps_mmi_pcie_axi_arready,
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
  if_ps_mmi_pcie_axi_awready,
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
  if_ps_mmi_pcie_axi_wready,
  if_ps_mmi_pcie_axi_wlast,
  if_ps_mmi_pcie_axi_wdata,
  if_ps_mmi_pcie_axi_wstrb,
  if_ps_mmi_pcie_axi_wuser,
  if_ps_mmi_pcie_axi_rvalid,
  if_ps_mmi_pcie_axi_rready,
  if_ps_mmi_pcie_axi_rlast,
  if_ps_mmi_pcie_axi_rid,
  if_ps_mmi_pcie_axi_rresp,
  if_ps_mmi_pcie_axi_rdata,
  if_ps_mmi_pcie_axi_ruser,
  if_ps_mmi_pcie_axi_bvalid,
  if_ps_mmi_pcie_axi_bready,
  if_ps_mmi_pcie_axi_bid,
  if_ps_mmi_pcie_axi_bresp,
  if_ps_mmi_pcie_axi_buser,
  if_mmi_ps_pcie_axi_arvalid,
  if_mmi_ps_pcie_axi_arready,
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
  if_mmi_ps_pcie_axi_awready,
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
  if_mmi_ps_pcie_axi_wready,
  if_mmi_ps_pcie_axi_wlast,
  if_mmi_ps_pcie_axi_wdata,
  if_mmi_ps_pcie_axi_wstrb,
  if_mmi_ps_pcie_axi_wuser,
  if_mmi_ps_pcie_axi_rvalid,
  if_mmi_ps_pcie_axi_rready,
  if_mmi_ps_pcie_axi_rlast,
  if_mmi_ps_pcie_axi_rid,
  if_mmi_ps_pcie_axi_rresp,
  if_mmi_ps_pcie_axi_rdata,
  if_mmi_ps_pcie_axi_ruser,
  if_mmi_ps_pcie_axi_bvalid,
  if_mmi_ps_pcie_axi_bready,
  if_mmi_ps_pcie_axi_bid,
  if_mmi_ps_pcie_axi_bresp,
  if_mmi_ps_pcie_axi_buser,
  if_mmi_ps_dc_axi_arvalid,
  if_mmi_ps_dc_axi_arready,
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
  if_mmi_ps_dc_axi_awready,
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
  if_mmi_ps_dc_axi_wready,
  if_mmi_ps_dc_axi_wlast,
  if_mmi_ps_dc_axi_wdata,
  if_mmi_ps_dc_axi_wstrb,
  if_mmi_ps_dc_axi_wuser,
  if_mmi_ps_dc_axi_rvalid,
  if_mmi_ps_dc_axi_rready,
  if_mmi_ps_dc_axi_rlast,
  if_mmi_ps_dc_axi_rid,
  if_mmi_ps_dc_axi_rresp,
  if_mmi_ps_dc_axi_rdata,
  if_mmi_ps_dc_axi_ruser,
  if_mmi_ps_dc_axi_bvalid,
  if_mmi_ps_dc_axi_bready,
  if_mmi_ps_dc_axi_bid,
  if_mmi_ps_dc_axi_bresp,
  if_mmi_ps_dc_axi_buser,
  if_mmi_ps_dc_axi_arvalidchk,
  if_mmi_ps_dc_axi_arreadychk,
  if_mmi_ps_dc_axi_aridchk,
  if_mmi_ps_dc_axi_araddrchk,
  if_mmi_ps_dc_axi_arlenchk,
  if_mmi_ps_dc_axi_arctlchk0,
  if_mmi_ps_dc_axi_arctlchk1,
  if_mmi_ps_dc_axi_aruserchk,
  if_mmi_ps_dc_axi_awvalidchk,
  if_mmi_ps_dc_axi_awreadychk,
  if_mmi_ps_dc_axi_awidchk,
  if_mmi_ps_dc_axi_awaddrchk,
  if_mmi_ps_dc_axi_awlenchk,
  if_mmi_ps_dc_axi_awctlchk0,
  if_mmi_ps_dc_axi_awctlchk1,
  if_mmi_ps_dc_axi_awuserchk,
  if_mmi_ps_dc_axi_wvalidchk,
  if_mmi_ps_dc_axi_wreadychk,
  if_mmi_ps_dc_axi_wdatachk,
  if_mmi_ps_dc_axi_wstrbchk,
  if_mmi_ps_dc_axi_wlastchk,
  if_mmi_ps_dc_axi_wuserchk,
  if_mmi_ps_dc_axi_rvalidchk,
  if_mmi_ps_dc_axi_rreadychk,
  if_mmi_ps_dc_axi_rdatachk,
  if_mmi_ps_dc_axi_rrespchk,
  if_mmi_ps_dc_axi_rlastchk,
  if_mmi_ps_dc_axi_ruserchk,
  if_mmi_ps_dc_axi_ridchk,
  if_mmi_ps_dc_axi_bvalidchk,
  if_mmi_ps_dc_axi_breadychk,
  if_mmi_ps_dc_axi_bidchk,
  if_mmi_ps_dc_axi_brespchk,
  if_mmi_ps_dc_axi_buserchk,
  if_mmi_ps_merged_axi_arvalid,
  if_mmi_ps_merged_axi_arready,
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
  if_mmi_ps_merged_axi_awready,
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
  if_mmi_ps_merged_axi_wready,
  if_mmi_ps_merged_axi_wlast,
  if_mmi_ps_merged_axi_wdata,
  if_mmi_ps_merged_axi_wstrb,
  if_mmi_ps_merged_axi_wuser,
  if_mmi_ps_merged_axi_rvalid,
  if_mmi_ps_merged_axi_rready,
  if_mmi_ps_merged_axi_rlast,
  if_mmi_ps_merged_axi_rid,
  if_mmi_ps_merged_axi_rresp,
  if_mmi_ps_merged_axi_rdata,
  if_mmi_ps_merged_axi_ruser,
  if_mmi_ps_merged_axi_bvalid,
  if_mmi_ps_merged_axi_bready,
  if_mmi_ps_merged_axi_bid,
  if_mmi_ps_merged_axi_bresp,
  if_mmi_ps_merged_axi_buser,
  ps_mmi_stc_100mhz_clk,
  ps_mmi_stc_cnt_load,
  pcie0_perst_n,
  pcie1_perst_n,
  hsdp_perst_n,
  fpx_mmi_topsw_clk,
  ps_axi_cfg_clk,
  ps_mmi_ref_clk,
  ps_gt_hsdp_pipeclk,
  ps_gt_hsdp_rxusrclk,
  gt_ps_hsdp_txoutclk,
  gt_ps_hsdp_rxoutclk,
  mmi_rclk_0,
  ps_mmi_sysmon_clk,
  pspl_mmi_gt_fti_dmonitor_clk,
  fpd_mmi_por_n,
  ps_mmi_dbg_raw_rst_n,
  fpd_init_vccaux_lvlsh_b,
  lpd_mmi_switch_timeout_cnt,
  ps_tsu_clk,
  ps_gem_tsu_rstn,
  mmi_ps_mdc,
  mmi_ps_mdio_en,
  ps_mmi_mdio_in,
  mmi_ps_mdio_out,
  ps_mmi_ext_tsu_timer,
  pspl_mmi_gem_tsu_inc_ctrl,
  ps_mmi_mio_dp_sink_hpd_i,
  pspl_mmi_aux_ref_clk,
  ps_mmi_dc_t10mode_clk,
  ps_mmi_dc_t10mode_i2s_clk,
  if_ps_gtyp_hsdp_txdata,
  if_ps_gtyp_hsdp_rxdata,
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
  if_ps_gtyp_hsdp_rxdatavalid,
  if_ps_gtyp_hsdp_rxheader,
  if_ps_gtyp_hsdp_rxheadervalid,
  if_ps_gtyp_hsdp_rxgearboxslip,
  if_ps_gtyp_hsdp_rxpcsreset,
  if_ps_gtyp_hsdp_txresetdone,
  if_ps_gtyp_hsdp_rxresetdone,
  if_ps_gtyp_hsdp_phyready,
  if_pl_gtyp_fti64_dmonfiforeset,
  if_pl_gtyp_fti64_dmonitorout,
  pl_ps_mmi_irq0,
  pl_ps_mmi_irq1
);

(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARVALID" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CFG_AXI, DATA_WIDTH 32, PROTOCOL AXI3, FREQ_HZ 100000000, ID_WIDTH 4, ADDR_WIDTH 24, AWUSER_WIDTH 10, ARUSER_WIDTH 10, WUSER_WIDTH 4, RUSER_WIDTH 4, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 16, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_ps_axi_cfg_clk, NUM_READ_THREADS 1, NUM_WR\
ITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
input wire if_ps_mmi_cfg_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARREADY" *)
output wire if_ps_mmi_cfg_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARID" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARADDR" *)
input wire [23 : 0] if_ps_mmi_cfg_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARLEN" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARSIZE" *)
input wire [2 : 0] if_ps_mmi_cfg_axi_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARBURST" *)
input wire [1 : 0] if_ps_mmi_cfg_axi_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARCACHE" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARPROT" *)
input wire [2 : 0] if_ps_mmi_cfg_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI ARUSER" *)
input wire [9 : 0] if_ps_mmi_cfg_axi_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWVALID" *)
input wire if_ps_mmi_cfg_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWREADY" *)
output wire if_ps_mmi_cfg_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWID" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWADDR" *)
input wire [23 : 0] if_ps_mmi_cfg_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWLEN" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWSIZE" *)
input wire [2 : 0] if_ps_mmi_cfg_axi_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWBURST" *)
input wire [1 : 0] if_ps_mmi_cfg_axi_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWCACHE" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWPROT" *)
input wire [2 : 0] if_ps_mmi_cfg_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI AWUSER" *)
input wire [9 : 0] if_ps_mmi_cfg_axi_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WVALID" *)
input wire if_ps_mmi_cfg_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WREADY" *)
output wire if_ps_mmi_cfg_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WLAST" *)
input wire if_ps_mmi_cfg_axi_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WDATA" *)
input wire [31 : 0] if_ps_mmi_cfg_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WSTRB" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI WUSER" *)
input wire [3 : 0] if_ps_mmi_cfg_axi_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RVALID" *)
output wire if_ps_mmi_cfg_axi_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RREADY" *)
input wire if_ps_mmi_cfg_axi_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RLAST" *)
output wire if_ps_mmi_cfg_axi_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RID" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RRESP" *)
output wire [1 : 0] if_ps_mmi_cfg_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RDATA" *)
output wire [31 : 0] if_ps_mmi_cfg_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI RUSER" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI BVALID" *)
output wire if_ps_mmi_cfg_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI BREADY" *)
input wire if_ps_mmi_cfg_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI BID" *)
output wire [3 : 0] if_ps_mmi_cfg_axi_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 CFG_AXI BRESP" *)
output wire [1 : 0] if_ps_mmi_cfg_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_initstate" *)
(* X_INTERFACE_MODE = "slave" *)
input wire if_ps_mmi_pcsr_pcr_initstate;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_holdstate" *)
input wire if_ps_mmi_pcsr_pcr_holdstate;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_fabricen" *)
input wire if_ps_mmi_pcsr_pcr_fabricen;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_other_scanclr" *)
input wire if_ps_mmi_pcsr_pcr_mmi_other_scanclr;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr" *)
input wire [5 : 0] if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone" *)
output wire if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass" *)
output wire if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone" *)
output wire [5 : 0] if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass" *)
output wire [5 : 0] if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_corr_event" *)
output wire if_mmi_ps_isr_corr_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_uncorr_event" *)
output wire if_mmi_ps_isr_uncorr_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_misc_event" *)
output wire if_mmi_ps_isr_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_pcie0_misc_event" *)
output wire if_mmi_ps_isr_pcie0_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_pcie1_misc_event" *)
output wire if_mmi_ps_isr_pcie1_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_gem_misc_event" *)
output wire if_mmi_ps_isr_gem_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_hdcp_misc_event" *)
output wire if_mmi_ps_isr_hdcp_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_dp_misc_event" *)
output wire if_mmi_ps_isr_dp_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_dc_misc_event" *)
output wire if_mmi_ps_isr_dc_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_usbdrd_misc_event" *)
output wire if_mmi_ps_isr_usbdrd_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_usbphy_misc_event" *)
output wire if_mmi_ps_isr_usbphy_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_pcie0_cor_event" *)
output wire if_mmi_ps_isr_pcie0_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_pcie1_cor_event" *)
output wire if_mmi_ps_isr_pcie1_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_gem_cor_event" *)
output wire if_mmi_ps_isr_gem_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_dc_cor_event" *)
output wire if_mmi_ps_isr_dc_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_udh_cor_event" *)
output wire if_mmi_ps_isr_udh_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_udh_misc_event" *)
output wire if_mmi_ps_isr_udh_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_gpu_cor_event" *)
output wire if_mmi_ps_isr_gpu_cor_event;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_isr_gpu_misc_event" *)
output wire [9 : 0] if_mmi_ps_isr_gpu_misc_event;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWSNOOP" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME GPU_ACELITE, ADDR_WIDTH 40, DATA_WIDTH 32, PROTOCOL ACE4, FREQ_HZ 100000000, ID_WIDTH 0, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpx_mmi_topsw_clk, NUM_READ_THREADS 1, \
NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0" *)
output wire [3 : 0] if_mmi_ps_gpu_acelite_awsnoop;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWDOMAIN" *)
output wire [1 : 0] if_mmi_ps_gpu_acelite_awdomain;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWUSER" *)
output wire [31 : 0] if_mmi_ps_gpu_acelite_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWID" *)
output wire [5 : 0] if_mmi_ps_gpu_acelite_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWADDR" *)
output wire [39 : 0] if_mmi_ps_gpu_acelite_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWLEN" *)
output wire [7 : 0] if_mmi_ps_gpu_acelite_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWSIZE" *)
output wire [2 : 0] if_mmi_ps_gpu_acelite_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWBURST" *)
output wire [1 : 0] if_mmi_ps_gpu_acelite_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWLOCK" *)
output wire if_mmi_ps_gpu_acelite_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWCACHE" *)
output wire [3 : 0] if_mmi_ps_gpu_acelite_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWPROT" *)
output wire [2 : 0] if_mmi_ps_gpu_acelite_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWVALID" *)
output wire if_mmi_ps_gpu_acelite_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWREADY" *)
input wire if_mmi_ps_gpu_acelite_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE AWQOS" *)
output wire [3 : 0] if_mmi_ps_gpu_acelite_awqos;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awakeup" *)
output wire if_mmi_ps_gpu_acelite_awakeup;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE WSTRB" *)
output wire [31 : 0] if_mmi_ps_gpu_acelite_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE WLAST" *)
output wire if_mmi_ps_gpu_acelite_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE WDATA" *)
output wire [255 : 0] if_mmi_ps_gpu_acelite_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE WVALID" *)
output wire if_mmi_ps_gpu_acelite_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE WREADY" *)
input wire if_mmi_ps_gpu_acelite_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE BID" *)
input wire [5 : 0] if_mmi_ps_gpu_acelite_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE BRESP" *)
input wire [1 : 0] if_mmi_ps_gpu_acelite_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE BVALID" *)
input wire if_mmi_ps_gpu_acelite_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE BREADY" *)
output wire if_mmi_ps_gpu_acelite_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARUSER" *)
output wire [31 : 0] if_mmi_ps_gpu_acelite_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARID" *)
output wire [6 : 0] if_mmi_ps_gpu_acelite_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARADDR" *)
output wire [39 : 0] if_mmi_ps_gpu_acelite_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARLEN" *)
output wire [7 : 0] if_mmi_ps_gpu_acelite_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARSIZE" *)
output wire [2 : 0] if_mmi_ps_gpu_acelite_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARBURST" *)
output wire [1 : 0] if_mmi_ps_gpu_acelite_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARLOCK" *)
output wire if_mmi_ps_gpu_acelite_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARCACHE" *)
output wire [3 : 0] if_mmi_ps_gpu_acelite_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARPROT" *)
output wire [2 : 0] if_mmi_ps_gpu_acelite_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARVALID" *)
output wire if_mmi_ps_gpu_acelite_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARREADY" *)
input wire if_mmi_ps_gpu_acelite_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARSNOOP" *)
output wire [3 : 0] if_mmi_ps_gpu_acelite_arsnoop;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARDOMAIN" *)
output wire [1 : 0] if_mmi_ps_gpu_acelite_ardomain;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE ARQOS" *)
output wire [3 : 0] if_mmi_ps_gpu_acelite_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RID" *)
input wire [6 : 0] if_mmi_ps_gpu_acelite_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RDATA" *)
input wire [255 : 0] if_mmi_ps_gpu_acelite_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RVALID" *)
input wire if_mmi_ps_gpu_acelite_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RREADY" *)
output wire if_mmi_ps_gpu_acelite_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RLAST" *)
input wire if_mmi_ps_gpu_acelite_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:acemm:1.0 GPU_ACELITE RRESP" *)
input wire [1 : 0] if_mmi_ps_gpu_acelite_rresp;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awvalidchk" *)
output wire if_mmi_ps_gpu_acelite_awvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awreadychk" *)
input wire if_mmi_ps_gpu_acelite_awreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awidchk" *)
output wire if_mmi_ps_gpu_acelite_awidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awaddrchk" *)
output wire [4 : 0] if_mmi_ps_gpu_acelite_awaddrchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awlenchk" *)
output wire if_mmi_ps_gpu_acelite_awlenchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awctlchk0" *)
output wire if_mmi_ps_gpu_acelite_awctlchk0;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awctlchk1" *)
output wire if_mmi_ps_gpu_acelite_awctlchk1;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awctlchk2" *)
output wire if_mmi_ps_gpu_acelite_awctlchk2;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awuserchk" *)
output wire [3 : 0] if_mmi_ps_gpu_acelite_awuserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_wvalidchk" *)
output wire if_mmi_ps_gpu_acelite_wvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_wreadychk" *)
input wire if_mmi_ps_gpu_acelite_wreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_wdatachk" *)
output wire [31 : 0] if_mmi_ps_gpu_acelite_wdatachk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_wlastchk" *)
output wire if_mmi_ps_gpu_acelite_wlastchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_wstrbchk" *)
output wire [3 : 0] if_mmi_ps_gpu_acelite_wstrbchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_bvalidchk" *)
input wire if_mmi_ps_gpu_acelite_bvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_breadychk" *)
output wire if_mmi_ps_gpu_acelite_breadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_bidchk" *)
input wire if_mmi_ps_gpu_acelite_bidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_brespchk" *)
input wire if_mmi_ps_gpu_acelite_brespchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arvalidchk" *)
output wire if_mmi_ps_gpu_acelite_arvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arreadychk" *)
input wire if_mmi_ps_gpu_acelite_arreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_aridchk" *)
output wire if_mmi_ps_gpu_acelite_aridchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_araddrchk" *)
output wire [4 : 0] if_mmi_ps_gpu_acelite_araddrchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arlenchk" *)
output wire if_mmi_ps_gpu_acelite_arlenchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arctlchk0" *)
output wire if_mmi_ps_gpu_acelite_arctlchk0;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arctlchk1" *)
output wire if_mmi_ps_gpu_acelite_arctlchk1;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_arctlchk2" *)
output wire if_mmi_ps_gpu_acelite_arctlchk2;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_aruserchk" *)
output wire [3 : 0] if_mmi_ps_gpu_acelite_aruserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_rvalidchk" *)
input wire if_mmi_ps_gpu_acelite_rvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_rreadychk" *)
output wire if_mmi_ps_gpu_acelite_rreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_rdatachk" *)
input wire [31 : 0] if_mmi_ps_gpu_acelite_rdatachk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_rrespchk" *)
input wire if_mmi_ps_gpu_acelite_rrespchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_rlastchk" *)
input wire if_mmi_ps_gpu_acelite_rlastchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_ridchk" *)
input wire if_mmi_ps_gpu_acelite_ridchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_gpu_acelite_awakeupchk" *)
output wire if_mmi_ps_gpu_acelite_awakeupchk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARVALID" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME PCIE_OUTBOUND, DATA_WIDTH 256, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 12, ADDR_WIDTH 52, AWUSER_WIDTH 32, ARUSER_WIDTH 32, WUSER_WIDTH 34, RUSER_WIDTH 34, BUSER_WIDTH 1, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpx_mmi_topsw_clk, NUM_READ_THR\
EADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
input wire if_ps_mmi_pcie_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARREADY" *)
output wire if_ps_mmi_pcie_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARID" *)
input wire [11 : 0] if_ps_mmi_pcie_axi_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARADDR" *)
input wire [51 : 0] if_ps_mmi_pcie_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARLEN" *)
input wire [7 : 0] if_ps_mmi_pcie_axi_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARSIZE" *)
input wire [2 : 0] if_ps_mmi_pcie_axi_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARBURST" *)
input wire [1 : 0] if_ps_mmi_pcie_axi_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARLOCK" *)
input wire if_ps_mmi_pcie_axi_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARCACHE" *)
input wire [3 : 0] if_ps_mmi_pcie_axi_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARPROT" *)
input wire [2 : 0] if_ps_mmi_pcie_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARQOS" *)
input wire [3 : 0] if_ps_mmi_pcie_axi_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND ARUSER" *)
input wire [31 : 0] if_ps_mmi_pcie_axi_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWVALID" *)
input wire if_ps_mmi_pcie_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWREADY" *)
output wire if_ps_mmi_pcie_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWID" *)
input wire [11 : 0] if_ps_mmi_pcie_axi_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWADDR" *)
input wire [51 : 0] if_ps_mmi_pcie_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWLEN" *)
input wire [7 : 0] if_ps_mmi_pcie_axi_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWSIZE" *)
input wire [2 : 0] if_ps_mmi_pcie_axi_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWBURST" *)
input wire [1 : 0] if_ps_mmi_pcie_axi_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWLOCK" *)
input wire if_ps_mmi_pcie_axi_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWCACHE" *)
input wire [3 : 0] if_ps_mmi_pcie_axi_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWPROT" *)
input wire [2 : 0] if_ps_mmi_pcie_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWQOS" *)
input wire [3 : 0] if_ps_mmi_pcie_axi_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND AWUSER" *)
input wire [31 : 0] if_ps_mmi_pcie_axi_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WVALID" *)
input wire if_ps_mmi_pcie_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WREADY" *)
output wire if_ps_mmi_pcie_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WLAST" *)
input wire if_ps_mmi_pcie_axi_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WDATA" *)
input wire [255 : 0] if_ps_mmi_pcie_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WSTRB" *)
input wire [31 : 0] if_ps_mmi_pcie_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND WUSER" *)
input wire [33 : 0] if_ps_mmi_pcie_axi_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RVALID" *)
output wire if_ps_mmi_pcie_axi_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RREADY" *)
input wire if_ps_mmi_pcie_axi_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RLAST" *)
output wire if_ps_mmi_pcie_axi_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RID" *)
output wire [11 : 0] if_ps_mmi_pcie_axi_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RRESP" *)
output wire [1 : 0] if_ps_mmi_pcie_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RDATA" *)
output wire [255 : 0] if_ps_mmi_pcie_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND RUSER" *)
output wire [33 : 0] if_ps_mmi_pcie_axi_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND BVALID" *)
output wire if_ps_mmi_pcie_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND BREADY" *)
input wire if_ps_mmi_pcie_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND BID" *)
output wire [11 : 0] if_ps_mmi_pcie_axi_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND BRESP" *)
output wire [1 : 0] if_ps_mmi_pcie_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_OUTBOUND BUSER" *)
output wire if_ps_mmi_pcie_axi_buser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARVALID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME PCIE_INBOUND, DATA_WIDTH 256, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 12, ADDR_WIDTH 52, AWUSER_WIDTH 57, ARUSER_WIDTH 57, WUSER_WIDTH 4, RUSER_WIDTH 4, BUSER_WIDTH 1, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpx_mmi_topsw_clk, NUM_READ_THREAD\
S 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
output wire if_mmi_ps_pcie_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARREADY" *)
input wire if_mmi_ps_pcie_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARID" *)
output wire [11 : 0] if_mmi_ps_pcie_axi_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARADDR" *)
output wire [51 : 0] if_mmi_ps_pcie_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARLEN" *)
output wire [7 : 0] if_mmi_ps_pcie_axi_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARSIZE" *)
output wire [2 : 0] if_mmi_ps_pcie_axi_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARBURST" *)
output wire [1 : 0] if_mmi_ps_pcie_axi_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARLOCK" *)
output wire if_mmi_ps_pcie_axi_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARCACHE" *)
output wire [3 : 0] if_mmi_ps_pcie_axi_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARPROT" *)
output wire [2 : 0] if_mmi_ps_pcie_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARQOS" *)
output wire [3 : 0] if_mmi_ps_pcie_axi_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND ARUSER" *)
output wire [56 : 0] if_mmi_ps_pcie_axi_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWVALID" *)
output wire if_mmi_ps_pcie_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWREADY" *)
input wire if_mmi_ps_pcie_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWID" *)
output wire [11 : 0] if_mmi_ps_pcie_axi_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWADDR" *)
output wire [51 : 0] if_mmi_ps_pcie_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWLEN" *)
output wire [7 : 0] if_mmi_ps_pcie_axi_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWSIZE" *)
output wire [2 : 0] if_mmi_ps_pcie_axi_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWBURST" *)
output wire [1 : 0] if_mmi_ps_pcie_axi_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWLOCK" *)
output wire if_mmi_ps_pcie_axi_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWCACHE" *)
output wire [3 : 0] if_mmi_ps_pcie_axi_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWPROT" *)
output wire [2 : 0] if_mmi_ps_pcie_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWQOS" *)
output wire [3 : 0] if_mmi_ps_pcie_axi_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND AWUSER" *)
output wire [56 : 0] if_mmi_ps_pcie_axi_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WVALID" *)
output wire if_mmi_ps_pcie_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WREADY" *)
input wire if_mmi_ps_pcie_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WLAST" *)
output wire if_mmi_ps_pcie_axi_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WDATA" *)
output wire [255 : 0] if_mmi_ps_pcie_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WSTRB" *)
output wire [31 : 0] if_mmi_ps_pcie_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND WUSER" *)
output wire [3 : 0] if_mmi_ps_pcie_axi_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RVALID" *)
input wire if_mmi_ps_pcie_axi_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RREADY" *)
output wire if_mmi_ps_pcie_axi_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RLAST" *)
input wire if_mmi_ps_pcie_axi_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RID" *)
input wire [11 : 0] if_mmi_ps_pcie_axi_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RRESP" *)
input wire [1 : 0] if_mmi_ps_pcie_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RDATA" *)
input wire [255 : 0] if_mmi_ps_pcie_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND RUSER" *)
input wire [3 : 0] if_mmi_ps_pcie_axi_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND BVALID" *)
input wire if_mmi_ps_pcie_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND BREADY" *)
output wire if_mmi_ps_pcie_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND BID" *)
input wire [11 : 0] if_mmi_ps_pcie_axi_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND BRESP" *)
input wire [1 : 0] if_mmi_ps_pcie_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PCIE_INBOUND BUSER" *)
input wire if_mmi_ps_pcie_axi_buser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARVALID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DC_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 12, ADDR_WIDTH 52, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 2, RUSER_WIDTH 2, BUSER_WIDTH 1, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpx_mmi_topsw_clk, NUM_READ_THREADS 1, N\
UM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
output wire if_mmi_ps_dc_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARREADY" *)
input wire if_mmi_ps_dc_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARID" *)
output wire [11 : 0] if_mmi_ps_dc_axi_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARADDR" *)
output wire [51 : 0] if_mmi_ps_dc_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARLEN" *)
output wire [7 : 0] if_mmi_ps_dc_axi_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARSIZE" *)
output wire [2 : 0] if_mmi_ps_dc_axi_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARBURST" *)
output wire [1 : 0] if_mmi_ps_dc_axi_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARLOCK" *)
output wire if_mmi_ps_dc_axi_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARCACHE" *)
output wire [3 : 0] if_mmi_ps_dc_axi_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARPROT" *)
output wire [2 : 0] if_mmi_ps_dc_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARQOS" *)
output wire [3 : 0] if_mmi_ps_dc_axi_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI ARUSER" *)
output wire [15 : 0] if_mmi_ps_dc_axi_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWVALID" *)
output wire if_mmi_ps_dc_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWREADY" *)
input wire if_mmi_ps_dc_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWID" *)
output wire [11 : 0] if_mmi_ps_dc_axi_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWADDR" *)
output wire [51 : 0] if_mmi_ps_dc_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWLEN" *)
output wire [7 : 0] if_mmi_ps_dc_axi_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWSIZE" *)
output wire [2 : 0] if_mmi_ps_dc_axi_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWBURST" *)
output wire [1 : 0] if_mmi_ps_dc_axi_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWLOCK" *)
output wire if_mmi_ps_dc_axi_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWCACHE" *)
output wire [3 : 0] if_mmi_ps_dc_axi_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWPROT" *)
output wire [2 : 0] if_mmi_ps_dc_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWQOS" *)
output wire [3 : 0] if_mmi_ps_dc_axi_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI AWUSER" *)
output wire [15 : 0] if_mmi_ps_dc_axi_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WVALID" *)
output wire if_mmi_ps_dc_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WREADY" *)
input wire if_mmi_ps_dc_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WLAST" *)
output wire if_mmi_ps_dc_axi_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WDATA" *)
output wire [127 : 0] if_mmi_ps_dc_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WSTRB" *)
output wire [15 : 0] if_mmi_ps_dc_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI WUSER" *)
output wire [1 : 0] if_mmi_ps_dc_axi_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RVALID" *)
input wire if_mmi_ps_dc_axi_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RREADY" *)
output wire if_mmi_ps_dc_axi_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RLAST" *)
input wire if_mmi_ps_dc_axi_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RID" *)
input wire [11 : 0] if_mmi_ps_dc_axi_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RRESP" *)
input wire [1 : 0] if_mmi_ps_dc_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RDATA" *)
input wire [127 : 0] if_mmi_ps_dc_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI RUSER" *)
input wire [1 : 0] if_mmi_ps_dc_axi_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI BVALID" *)
input wire if_mmi_ps_dc_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI BREADY" *)
output wire if_mmi_ps_dc_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI BID" *)
input wire [11 : 0] if_mmi_ps_dc_axi_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI BRESP" *)
input wire [1 : 0] if_mmi_ps_dc_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 DC_AXI BUSER" *)
input wire if_mmi_ps_dc_axi_buser;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_arvalidchk" *)
output wire if_mmi_ps_dc_axi_arvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_arreadychk" *)
input wire if_mmi_ps_dc_axi_arreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_aridchk" *)
output wire [1 : 0] if_mmi_ps_dc_axi_aridchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_araddrchk" *)
output wire [6 : 0] if_mmi_ps_dc_axi_araddrchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_arlenchk" *)
output wire if_mmi_ps_dc_axi_arlenchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_arctlchk0" *)
output wire if_mmi_ps_dc_axi_arctlchk0;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_arctlchk1" *)
output wire if_mmi_ps_dc_axi_arctlchk1;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_aruserchk" *)
output wire [1 : 0] if_mmi_ps_dc_axi_aruserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awvalidchk" *)
output wire if_mmi_ps_dc_axi_awvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awreadychk" *)
input wire if_mmi_ps_dc_axi_awreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awidchk" *)
output wire [1 : 0] if_mmi_ps_dc_axi_awidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awaddrchk" *)
output wire [6 : 0] if_mmi_ps_dc_axi_awaddrchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awlenchk" *)
output wire if_mmi_ps_dc_axi_awlenchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awctlchk0" *)
output wire if_mmi_ps_dc_axi_awctlchk0;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awctlchk1" *)
output wire if_mmi_ps_dc_axi_awctlchk1;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_awuserchk" *)
output wire [1 : 0] if_mmi_ps_dc_axi_awuserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wvalidchk" *)
output wire if_mmi_ps_dc_axi_wvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wreadychk" *)
input wire if_mmi_ps_dc_axi_wreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wdatachk" *)
output wire [15 : 0] if_mmi_ps_dc_axi_wdatachk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wstrbchk" *)
output wire [1 : 0] if_mmi_ps_dc_axi_wstrbchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wlastchk" *)
output wire if_mmi_ps_dc_axi_wlastchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_wuserchk" *)
output wire if_mmi_ps_dc_axi_wuserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_rvalidchk" *)
input wire if_mmi_ps_dc_axi_rvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_rreadychk" *)
output wire if_mmi_ps_dc_axi_rreadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_rdatachk" *)
input wire [15 : 0] if_mmi_ps_dc_axi_rdatachk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_rrespchk" *)
input wire if_mmi_ps_dc_axi_rrespchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_rlastchk" *)
input wire if_mmi_ps_dc_axi_rlastchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_ruserchk" *)
input wire if_mmi_ps_dc_axi_ruserchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_ridchk" *)
input wire [1 : 0] if_mmi_ps_dc_axi_ridchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_bvalidchk" *)
input wire if_mmi_ps_dc_axi_bvalidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_breadychk" *)
output wire if_mmi_ps_dc_axi_breadychk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_bidchk" *)
input wire [1 : 0] if_mmi_ps_dc_axi_bidchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_brespchk" *)
input wire if_mmi_ps_dc_axi_brespchk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_mmi_ps_dc_axi_buserchk" *)
input wire if_mmi_ps_dc_axi_buserchk;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARVALID" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME USB_GEM_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 12, ADDR_WIDTH 52, AWUSER_WIDTH 16, ARUSER_WIDTH 16, WUSER_WIDTH 18, RUSER_WIDTH 18, BUSER_WIDTH 1, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpx_mmi_topsw_clk, NUM_READ_THREA\
DS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
output wire if_mmi_ps_merged_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARREADY" *)
input wire if_mmi_ps_merged_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARID" *)
output wire [11 : 0] if_mmi_ps_merged_axi_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARADDR" *)
output wire [51 : 0] if_mmi_ps_merged_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARLEN" *)
output wire [7 : 0] if_mmi_ps_merged_axi_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARSIZE" *)
output wire [2 : 0] if_mmi_ps_merged_axi_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARBURST" *)
output wire [1 : 0] if_mmi_ps_merged_axi_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARLOCK" *)
output wire if_mmi_ps_merged_axi_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARCACHE" *)
output wire [3 : 0] if_mmi_ps_merged_axi_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARPROT" *)
output wire [2 : 0] if_mmi_ps_merged_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARQOS" *)
output wire [3 : 0] if_mmi_ps_merged_axi_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI ARUSER" *)
output wire [15 : 0] if_mmi_ps_merged_axi_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWVALID" *)
output wire if_mmi_ps_merged_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWREADY" *)
input wire if_mmi_ps_merged_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWID" *)
output wire [11 : 0] if_mmi_ps_merged_axi_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWADDR" *)
output wire [51 : 0] if_mmi_ps_merged_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWLEN" *)
output wire [7 : 0] if_mmi_ps_merged_axi_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWSIZE" *)
output wire [2 : 0] if_mmi_ps_merged_axi_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWBURST" *)
output wire [1 : 0] if_mmi_ps_merged_axi_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWLOCK" *)
output wire if_mmi_ps_merged_axi_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWCACHE" *)
output wire [3 : 0] if_mmi_ps_merged_axi_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWPROT" *)
output wire [2 : 0] if_mmi_ps_merged_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWQOS" *)
output wire [3 : 0] if_mmi_ps_merged_axi_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI AWUSER" *)
output wire [15 : 0] if_mmi_ps_merged_axi_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WVALID" *)
output wire if_mmi_ps_merged_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WREADY" *)
input wire if_mmi_ps_merged_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WLAST" *)
output wire if_mmi_ps_merged_axi_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WDATA" *)
output wire [127 : 0] if_mmi_ps_merged_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WSTRB" *)
output wire [15 : 0] if_mmi_ps_merged_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI WUSER" *)
output wire [17 : 0] if_mmi_ps_merged_axi_wuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RVALID" *)
input wire if_mmi_ps_merged_axi_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RREADY" *)
output wire if_mmi_ps_merged_axi_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RLAST" *)
input wire if_mmi_ps_merged_axi_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RID" *)
input wire [11 : 0] if_mmi_ps_merged_axi_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RRESP" *)
input wire [1 : 0] if_mmi_ps_merged_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RDATA" *)
input wire [127 : 0] if_mmi_ps_merged_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI RUSER" *)
input wire [17 : 0] if_mmi_ps_merged_axi_ruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI BVALID" *)
input wire if_mmi_ps_merged_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI BREADY" *)
output wire if_mmi_ps_merged_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI BID" *)
input wire [11 : 0] if_mmi_ps_merged_axi_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI BRESP" *)
input wire [1 : 0] if_mmi_ps_merged_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 USB_GEM_AXI BUSER" *)
input wire if_mmi_ps_merged_axi_buser;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ps_mmi_stc_100mhz_clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ps_mmi_stc_100mhz_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_ps_mmi_stc_100mhz_clk, INSERT_VIP 0" *)
input wire ps_mmi_stc_100mhz_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_stc_cnt_load" *)
input wire ps_mmi_stc_cnt_load;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI pcie0_perst_n" *)
input wire pcie0_perst_n;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI pcie1_perst_n" *)
input wire pcie1_perst_n;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI hsdp_perst_n" *)
input wire hsdp_perst_n;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.topsw_clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.topsw_clk, ASSOCIATED_BUSIF GPU_ACELITE:PCIE_OUTBOUND:PCIE_INBOUND:DC_AXI:USB_GEM_AXI, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpx_mmi_topsw_clk, INSERT_VIP 0" *)
input wire fpx_mmi_topsw_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.cfg_clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.cfg_clk, ASSOCIATED_BUSIF CFG_AXI, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_ps_axi_cfg_clk, INSERT_VIP 0" *)
input wire ps_axi_cfg_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ref_clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ref_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_ps_mmi_ref_clk, INSERT_VIP 0" *)
input wire ps_mmi_ref_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_gt_hsdp_pipeclk" *)
input wire ps_gt_hsdp_pipeclk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_gt_hsdp_rxusrclk" *)
input wire ps_gt_hsdp_rxusrclk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI gt_ps_hsdp_txoutclk" *)
output wire gt_ps_hsdp_txoutclk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI gt_ps_hsdp_rxoutclk" *)
output wire gt_ps_hsdp_rxoutclk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI mmi_rclk_0" *)
output wire [11 : 0] mmi_rclk_0;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.sysmon_clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.sysmon_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_ps_mmi_sysmon_clk, INSERT_VIP 0" *)
input wire ps_mmi_sysmon_clk;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.dmon_clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.dmon_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_pspl_mmi_gt_fti_dmonitor_clk, INSERT_VIP 0" *)
input wire pspl_mmi_gt_fti_dmonitor_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI fpd_mmi_por_n" *)
input wire fpd_mmi_por_n;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_dbg_raw_rst_n" *)
input wire ps_mmi_dbg_raw_rst_n;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI fpd_init_vccaux_lvlsh_b" *)
input wire fpd_init_vccaux_lvlsh_b;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI lpd_mmi_switch_timeout_cnt" *)
input wire lpd_mmi_switch_timeout_cnt;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ps_tsu_clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ps_tsu_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_ps_tsu_clk, INSERT_VIP 0" *)
input wire ps_tsu_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_gem_tsu_rstn" *)
input wire ps_gem_tsu_rstn;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI mmi_ps_mdc" *)
output wire mmi_ps_mdc;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI mmi_ps_mdio_en" *)
output wire mmi_ps_mdio_en;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_mdio_in" *)
input wire ps_mmi_mdio_in;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI mmi_ps_mdio_out" *)
output wire mmi_ps_mdio_out;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_ext_tsu_timer" *)
input wire [93 : 0] ps_mmi_ext_tsu_timer;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI pspl_mmi_gem_tsu_inc_ctrl" *)
input wire [1 : 0] pspl_mmi_gem_tsu_inc_ctrl;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_mio_dp_sink_hpd_i" *)
input wire ps_mmi_mio_dp_sink_hpd_i;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.pspl_mmi_aux_ref_clk CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.pspl_mmi_aux_ref_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_7f7a_ps11_0_0_pspl_mmi_aux_ref_clk, INSERT_VIP 0" *)
input wire pspl_mmi_aux_ref_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_dc_t10mode_clk" *)
input wire ps_mmi_dc_t10mode_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI ps_mmi_dc_t10mode_i2s_clk" *)
input wire ps_mmi_dc_t10mode_i2s_clk;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txdata" *)
input wire [31 : 0] if_ps_gtyp_hsdp_txdata;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxdata" *)
output wire [31 : 0] if_ps_gtyp_hsdp_rxdata;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_powerdown" *)
input wire [1 : 0] if_ps_gtyp_hsdp_powerdown;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxpolarity" *)
input wire if_ps_gtyp_hsdp_rxpolarity;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txdeemph" *)
input wire if_ps_gtyp_hsdp_txdeemph;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txmargin" *)
input wire [2 : 0] if_ps_gtyp_hsdp_txmargin;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txswing" *)
input wire if_ps_gtyp_hsdp_txswing;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txprecursor" *)
input wire [4 : 0] if_ps_gtyp_hsdp_txprecursor;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txpostcursor" *)
input wire [4 : 0] if_ps_gtyp_hsdp_txpostcursor;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txmaincursor" *)
input wire [6 : 0] if_ps_gtyp_hsdp_txmaincursor;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxtermination" *)
input wire if_ps_gtyp_hsdp_rxtermination;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txheader" *)
input wire [1 : 0] if_ps_gtyp_hsdp_txheader;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txsequence" *)
input wire [6 : 0] if_ps_gtyp_hsdp_txsequence;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxdatavalid" *)
output wire if_ps_gtyp_hsdp_rxdatavalid;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxheader" *)
output wire [1 : 0] if_ps_gtyp_hsdp_rxheader;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxheadervalid" *)
output wire if_ps_gtyp_hsdp_rxheadervalid;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxgearboxslip" *)
input wire if_ps_gtyp_hsdp_rxgearboxslip;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxpcsreset" *)
input wire if_ps_gtyp_hsdp_rxpcsreset;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_txresetdone" *)
output wire if_ps_gtyp_hsdp_txresetdone;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_rxresetdone" *)
output wire if_ps_gtyp_hsdp_rxresetdone;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_ps_gtyp_hsdp_phyready" *)
output wire if_ps_gtyp_hsdp_phyready;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_pl_gtyp_fti64_dmonfiforeset" *)
input wire if_pl_gtyp_fti64_dmonfiforeset;
(* X_INTERFACE_INFO = "xilinx.com:display_mmi:ps_mmi:1.0 IF_PS_MMI if_pl_gtyp_fti64_dmonitorout" *)
output wire [63 : 0] if_pl_gtyp_fti64_dmonitorout;
(* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 INTERRUPT.irq0 INTERRUPT" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME INTERRUPT.irq0, SENSITIVITY LEVEL_HIGH, PortWidth 1" *)
input wire pl_ps_mmi_irq0;
(* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 INTERRUPT.irq1 INTERRUPT" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME INTERRUPT.irq1, SENSITIVITY LEVEL_HIGH, PortWidth 1" *)
input wire pl_ps_mmi_irq1;

  bd_7f7a_mmi_0_0_core_top #(
    .C_DISPLAY_CONTROLLER_MODE("FUNCTIONAL"),
    .C_DISPLAY_PORT_LANES(2),
    .C_DISPLAY_PORT_ENABLE("OFF"),
    .C_STREAM0_PIXEL(4),
    .C_STREAM0_PIXEL_ST(143),
    .C_STREAM1_PIXEL(2),
    .C_STREAM1_PIXEL_ST(71),
    .C_LIVE_VIDEO0_ALPHA_EN(0),
    .C_LIVE_VIDEO1_ALPHA_EN(0),
    .C_LIVE_VIDEO0_EN(1),
    .C_LIVE_VIDEO1_EN(1),
    .C_GPU_FREQUENCY(900),
    .C_GPU_CORE0_ACTIVITY_FACTOR(1),
    .C_GPU_CORE0_CLOCK_ENABLE("ON"),
    .C_GPU_CORE0_POWER_ENABLE("ON"),
    .C_GPU_CORE1_ACTIVITY_FACTOR(1),
    .C_GPU_CORE1_CLOCK_ENABLE("ON"),
    .C_GPU_CORE1_POWER_ENABLE("ON"),
    .C_GPU_CORE2_ACTIVITY_FACTOR(1),
    .C_GPU_CORE2_CLOCK_ENABLE("ON"),
    .C_GPU_CORE2_POWER_ENABLE("ON"),
    .C_GPU_CORE3_ACTIVITY_FACTOR(1),
    .C_GPU_CORE3_CLOCK_ENABLE("ON"),
    .C_GPU_CORE3_POWER_ENABLE("ON"),
    .C_SLICE0_ACTIVITY_FACTOR(1),
    .C_SLICE0_CLOCK_ENABLE("ON"),
    .C_SLICE0_POWER_ENABLE("ON"),
    .C_SLICE1_ACTIVITY_FACTOR(1),
    .C_SLICE1_CLOCK_ENABLE("ON"),
    .C_SLICE1_POWER_ENABLE("ON"),
    .C_PCIE0_LINK_SPEED("GEN4"),
    .C_PCIE1_LINK_SPEED("GEN4"),
    .C_PCIE0_LINK_WIDTH("NONE"),
    .C_PCIE1_LINK_WIDTH("NONE"),
    .C_USB2_ENABLE("OFF"),
    .C_USB3_ENABLE("OFF"),
    .C_ETHERNET_ENABLE("OFF"),
    .C_LIVE_AUDIO_EN(0),
    .C_LIVE00_SDP_EN(0),
    .C_LIVE01_SDP_EN(0),
    .C_DP_EXT_INTERRUPTS_EN(0),
    .C_DPDC_OPERATING_MODE("DC_Functional"),
    .C_DPDC_PRESENTATION_MODE("Live"),
    .C_STREAM0_PIXEL_MODE("None"),
    .C_STREAM1_PIXEL_MODE("None"),
    .C_STREAM2_PIXEL_MODE("None"),
    .C_STREAM3_PIXEL_MODE("None"),
    .C_DC_FEEDBACK(0),
    .C_STREAM0_EN(0),
    .C_STREAM1_EN(0),
    .C_STREAM2_EN(0),
    .C_STREAM3_EN(0)
  ) inst (
    .if_ps_mmi_cfg_axi_arvalid(if_ps_mmi_cfg_axi_arvalid),
    .if_ps_mmi_cfg_axi_arready(if_ps_mmi_cfg_axi_arready),
    .if_ps_mmi_cfg_axi_arid(if_ps_mmi_cfg_axi_arid),
    .if_ps_mmi_cfg_axi_araddr(if_ps_mmi_cfg_axi_araddr),
    .if_ps_mmi_cfg_axi_arlen(if_ps_mmi_cfg_axi_arlen),
    .if_ps_mmi_cfg_axi_arsize(if_ps_mmi_cfg_axi_arsize),
    .if_ps_mmi_cfg_axi_arburst(if_ps_mmi_cfg_axi_arburst),
    .if_ps_mmi_cfg_axi_arcache(if_ps_mmi_cfg_axi_arcache),
    .if_ps_mmi_cfg_axi_arprot(if_ps_mmi_cfg_axi_arprot),
    .if_ps_mmi_cfg_axi_aruser(if_ps_mmi_cfg_axi_aruser),
    .if_ps_mmi_cfg_axi_awvalid(if_ps_mmi_cfg_axi_awvalid),
    .if_ps_mmi_cfg_axi_awready(if_ps_mmi_cfg_axi_awready),
    .if_ps_mmi_cfg_axi_awid(if_ps_mmi_cfg_axi_awid),
    .if_ps_mmi_cfg_axi_awaddr(if_ps_mmi_cfg_axi_awaddr),
    .if_ps_mmi_cfg_axi_awlen(if_ps_mmi_cfg_axi_awlen),
    .if_ps_mmi_cfg_axi_awsize(if_ps_mmi_cfg_axi_awsize),
    .if_ps_mmi_cfg_axi_awburst(if_ps_mmi_cfg_axi_awburst),
    .if_ps_mmi_cfg_axi_awcache(if_ps_mmi_cfg_axi_awcache),
    .if_ps_mmi_cfg_axi_awprot(if_ps_mmi_cfg_axi_awprot),
    .if_ps_mmi_cfg_axi_awuser(if_ps_mmi_cfg_axi_awuser),
    .if_ps_mmi_cfg_axi_wvalid(if_ps_mmi_cfg_axi_wvalid),
    .if_ps_mmi_cfg_axi_wready(if_ps_mmi_cfg_axi_wready),
    .if_ps_mmi_cfg_axi_wlast(if_ps_mmi_cfg_axi_wlast),
    .if_ps_mmi_cfg_axi_wdata(if_ps_mmi_cfg_axi_wdata),
    .if_ps_mmi_cfg_axi_wstrb(if_ps_mmi_cfg_axi_wstrb),
    .if_ps_mmi_cfg_axi_wuser(if_ps_mmi_cfg_axi_wuser),
    .if_ps_mmi_cfg_axi_rvalid(if_ps_mmi_cfg_axi_rvalid),
    .if_ps_mmi_cfg_axi_rready(if_ps_mmi_cfg_axi_rready),
    .if_ps_mmi_cfg_axi_rlast(if_ps_mmi_cfg_axi_rlast),
    .if_ps_mmi_cfg_axi_rid(if_ps_mmi_cfg_axi_rid),
    .if_ps_mmi_cfg_axi_rresp(if_ps_mmi_cfg_axi_rresp),
    .if_ps_mmi_cfg_axi_rdata(if_ps_mmi_cfg_axi_rdata),
    .if_ps_mmi_cfg_axi_ruser(if_ps_mmi_cfg_axi_ruser),
    .if_ps_mmi_cfg_axi_bvalid(if_ps_mmi_cfg_axi_bvalid),
    .if_ps_mmi_cfg_axi_bready(if_ps_mmi_cfg_axi_bready),
    .if_ps_mmi_cfg_axi_bid(if_ps_mmi_cfg_axi_bid),
    .if_ps_mmi_cfg_axi_bresp(if_ps_mmi_cfg_axi_bresp),
    .if_ps_mmi_pcsr_pcr_initstate(if_ps_mmi_pcsr_pcr_initstate),
    .if_ps_mmi_pcsr_pcr_holdstate(if_ps_mmi_pcsr_pcr_holdstate),
    .if_ps_mmi_pcsr_pcr_fabricen(if_ps_mmi_pcsr_pcr_fabricen),
    .if_ps_mmi_pcsr_pcr_mmi_other_scanclr(if_ps_mmi_pcsr_pcr_mmi_other_scanclr),
    .if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr(if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr),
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
    .if_mmi_ps_gpu_acelite_awready(if_mmi_ps_gpu_acelite_awready),
    .if_mmi_ps_gpu_acelite_awqos(if_mmi_ps_gpu_acelite_awqos),
    .if_mmi_ps_gpu_acelite_awakeup(if_mmi_ps_gpu_acelite_awakeup),
    .if_mmi_ps_gpu_acelite_wstrb(if_mmi_ps_gpu_acelite_wstrb),
    .if_mmi_ps_gpu_acelite_wlast(if_mmi_ps_gpu_acelite_wlast),
    .if_mmi_ps_gpu_acelite_wdata(if_mmi_ps_gpu_acelite_wdata),
    .if_mmi_ps_gpu_acelite_wvalid(if_mmi_ps_gpu_acelite_wvalid),
    .if_mmi_ps_gpu_acelite_wready(if_mmi_ps_gpu_acelite_wready),
    .if_mmi_ps_gpu_acelite_bid(if_mmi_ps_gpu_acelite_bid),
    .if_mmi_ps_gpu_acelite_bresp(if_mmi_ps_gpu_acelite_bresp),
    .if_mmi_ps_gpu_acelite_bvalid(if_mmi_ps_gpu_acelite_bvalid),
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
    .if_mmi_ps_gpu_acelite_arready(if_mmi_ps_gpu_acelite_arready),
    .if_mmi_ps_gpu_acelite_arsnoop(if_mmi_ps_gpu_acelite_arsnoop),
    .if_mmi_ps_gpu_acelite_ardomain(if_mmi_ps_gpu_acelite_ardomain),
    .if_mmi_ps_gpu_acelite_arqos(if_mmi_ps_gpu_acelite_arqos),
    .if_mmi_ps_gpu_acelite_rid(if_mmi_ps_gpu_acelite_rid),
    .if_mmi_ps_gpu_acelite_rdata(if_mmi_ps_gpu_acelite_rdata),
    .if_mmi_ps_gpu_acelite_rvalid(if_mmi_ps_gpu_acelite_rvalid),
    .if_mmi_ps_gpu_acelite_rready(if_mmi_ps_gpu_acelite_rready),
    .if_mmi_ps_gpu_acelite_rlast(if_mmi_ps_gpu_acelite_rlast),
    .if_mmi_ps_gpu_acelite_rresp(if_mmi_ps_gpu_acelite_rresp),
    .if_mmi_ps_gpu_acelite_awvalidchk(if_mmi_ps_gpu_acelite_awvalidchk),
    .if_mmi_ps_gpu_acelite_awreadychk(if_mmi_ps_gpu_acelite_awreadychk),
    .if_mmi_ps_gpu_acelite_awidchk(if_mmi_ps_gpu_acelite_awidchk),
    .if_mmi_ps_gpu_acelite_awaddrchk(if_mmi_ps_gpu_acelite_awaddrchk),
    .if_mmi_ps_gpu_acelite_awlenchk(if_mmi_ps_gpu_acelite_awlenchk),
    .if_mmi_ps_gpu_acelite_awctlchk0(if_mmi_ps_gpu_acelite_awctlchk0),
    .if_mmi_ps_gpu_acelite_awctlchk1(if_mmi_ps_gpu_acelite_awctlchk1),
    .if_mmi_ps_gpu_acelite_awctlchk2(if_mmi_ps_gpu_acelite_awctlchk2),
    .if_mmi_ps_gpu_acelite_awuserchk(if_mmi_ps_gpu_acelite_awuserchk),
    .if_mmi_ps_gpu_acelite_wvalidchk(if_mmi_ps_gpu_acelite_wvalidchk),
    .if_mmi_ps_gpu_acelite_wreadychk(if_mmi_ps_gpu_acelite_wreadychk),
    .if_mmi_ps_gpu_acelite_wdatachk(if_mmi_ps_gpu_acelite_wdatachk),
    .if_mmi_ps_gpu_acelite_wlastchk(if_mmi_ps_gpu_acelite_wlastchk),
    .if_mmi_ps_gpu_acelite_wstrbchk(if_mmi_ps_gpu_acelite_wstrbchk),
    .if_mmi_ps_gpu_acelite_bvalidchk(if_mmi_ps_gpu_acelite_bvalidchk),
    .if_mmi_ps_gpu_acelite_breadychk(if_mmi_ps_gpu_acelite_breadychk),
    .if_mmi_ps_gpu_acelite_bidchk(if_mmi_ps_gpu_acelite_bidchk),
    .if_mmi_ps_gpu_acelite_brespchk(if_mmi_ps_gpu_acelite_brespchk),
    .if_mmi_ps_gpu_acelite_arvalidchk(if_mmi_ps_gpu_acelite_arvalidchk),
    .if_mmi_ps_gpu_acelite_arreadychk(if_mmi_ps_gpu_acelite_arreadychk),
    .if_mmi_ps_gpu_acelite_aridchk(if_mmi_ps_gpu_acelite_aridchk),
    .if_mmi_ps_gpu_acelite_araddrchk(if_mmi_ps_gpu_acelite_araddrchk),
    .if_mmi_ps_gpu_acelite_arlenchk(if_mmi_ps_gpu_acelite_arlenchk),
    .if_mmi_ps_gpu_acelite_arctlchk0(if_mmi_ps_gpu_acelite_arctlchk0),
    .if_mmi_ps_gpu_acelite_arctlchk1(if_mmi_ps_gpu_acelite_arctlchk1),
    .if_mmi_ps_gpu_acelite_arctlchk2(if_mmi_ps_gpu_acelite_arctlchk2),
    .if_mmi_ps_gpu_acelite_aruserchk(if_mmi_ps_gpu_acelite_aruserchk),
    .if_mmi_ps_gpu_acelite_rvalidchk(if_mmi_ps_gpu_acelite_rvalidchk),
    .if_mmi_ps_gpu_acelite_rreadychk(if_mmi_ps_gpu_acelite_rreadychk),
    .if_mmi_ps_gpu_acelite_rdatachk(if_mmi_ps_gpu_acelite_rdatachk),
    .if_mmi_ps_gpu_acelite_rrespchk(if_mmi_ps_gpu_acelite_rrespchk),
    .if_mmi_ps_gpu_acelite_rlastchk(if_mmi_ps_gpu_acelite_rlastchk),
    .if_mmi_ps_gpu_acelite_ridchk(if_mmi_ps_gpu_acelite_ridchk),
    .if_mmi_ps_gpu_acelite_awakeupchk(if_mmi_ps_gpu_acelite_awakeupchk),
    .if_ps_mmi_pcie_axi_arvalid(if_ps_mmi_pcie_axi_arvalid),
    .if_ps_mmi_pcie_axi_arready(if_ps_mmi_pcie_axi_arready),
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
    .if_ps_mmi_pcie_axi_awready(if_ps_mmi_pcie_axi_awready),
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
    .if_ps_mmi_pcie_axi_wready(if_ps_mmi_pcie_axi_wready),
    .if_ps_mmi_pcie_axi_wlast(if_ps_mmi_pcie_axi_wlast),
    .if_ps_mmi_pcie_axi_wdata(if_ps_mmi_pcie_axi_wdata),
    .if_ps_mmi_pcie_axi_wstrb(if_ps_mmi_pcie_axi_wstrb),
    .if_ps_mmi_pcie_axi_wuser(if_ps_mmi_pcie_axi_wuser),
    .if_ps_mmi_pcie_axi_rvalid(if_ps_mmi_pcie_axi_rvalid),
    .if_ps_mmi_pcie_axi_rready(if_ps_mmi_pcie_axi_rready),
    .if_ps_mmi_pcie_axi_rlast(if_ps_mmi_pcie_axi_rlast),
    .if_ps_mmi_pcie_axi_rid(if_ps_mmi_pcie_axi_rid),
    .if_ps_mmi_pcie_axi_rresp(if_ps_mmi_pcie_axi_rresp),
    .if_ps_mmi_pcie_axi_rdata(if_ps_mmi_pcie_axi_rdata),
    .if_ps_mmi_pcie_axi_ruser(if_ps_mmi_pcie_axi_ruser),
    .if_ps_mmi_pcie_axi_bvalid(if_ps_mmi_pcie_axi_bvalid),
    .if_ps_mmi_pcie_axi_bready(if_ps_mmi_pcie_axi_bready),
    .if_ps_mmi_pcie_axi_bid(if_ps_mmi_pcie_axi_bid),
    .if_ps_mmi_pcie_axi_bresp(if_ps_mmi_pcie_axi_bresp),
    .if_ps_mmi_pcie_axi_buser(if_ps_mmi_pcie_axi_buser),
    .if_mmi_ps_pcie_axi_arvalid(if_mmi_ps_pcie_axi_arvalid),
    .if_mmi_ps_pcie_axi_arready(if_mmi_ps_pcie_axi_arready),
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
    .if_mmi_ps_pcie_axi_awready(if_mmi_ps_pcie_axi_awready),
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
    .if_mmi_ps_pcie_axi_wready(if_mmi_ps_pcie_axi_wready),
    .if_mmi_ps_pcie_axi_wlast(if_mmi_ps_pcie_axi_wlast),
    .if_mmi_ps_pcie_axi_wdata(if_mmi_ps_pcie_axi_wdata),
    .if_mmi_ps_pcie_axi_wstrb(if_mmi_ps_pcie_axi_wstrb),
    .if_mmi_ps_pcie_axi_wuser(if_mmi_ps_pcie_axi_wuser),
    .if_mmi_ps_pcie_axi_rvalid(if_mmi_ps_pcie_axi_rvalid),
    .if_mmi_ps_pcie_axi_rready(if_mmi_ps_pcie_axi_rready),
    .if_mmi_ps_pcie_axi_rlast(if_mmi_ps_pcie_axi_rlast),
    .if_mmi_ps_pcie_axi_rid(if_mmi_ps_pcie_axi_rid),
    .if_mmi_ps_pcie_axi_rresp(if_mmi_ps_pcie_axi_rresp),
    .if_mmi_ps_pcie_axi_rdata(if_mmi_ps_pcie_axi_rdata),
    .if_mmi_ps_pcie_axi_ruser(if_mmi_ps_pcie_axi_ruser),
    .if_mmi_ps_pcie_axi_bvalid(if_mmi_ps_pcie_axi_bvalid),
    .if_mmi_ps_pcie_axi_bready(if_mmi_ps_pcie_axi_bready),
    .if_mmi_ps_pcie_axi_bid(if_mmi_ps_pcie_axi_bid),
    .if_mmi_ps_pcie_axi_bresp(if_mmi_ps_pcie_axi_bresp),
    .if_mmi_ps_pcie_axi_buser(if_mmi_ps_pcie_axi_buser),
    .if_mmi_ps_dc_axi_arvalid(if_mmi_ps_dc_axi_arvalid),
    .if_mmi_ps_dc_axi_arready(if_mmi_ps_dc_axi_arready),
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
    .if_mmi_ps_dc_axi_awready(if_mmi_ps_dc_axi_awready),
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
    .if_mmi_ps_dc_axi_wready(if_mmi_ps_dc_axi_wready),
    .if_mmi_ps_dc_axi_wlast(if_mmi_ps_dc_axi_wlast),
    .if_mmi_ps_dc_axi_wdata(if_mmi_ps_dc_axi_wdata),
    .if_mmi_ps_dc_axi_wstrb(if_mmi_ps_dc_axi_wstrb),
    .if_mmi_ps_dc_axi_wuser(if_mmi_ps_dc_axi_wuser),
    .if_mmi_ps_dc_axi_rvalid(if_mmi_ps_dc_axi_rvalid),
    .if_mmi_ps_dc_axi_rready(if_mmi_ps_dc_axi_rready),
    .if_mmi_ps_dc_axi_rlast(if_mmi_ps_dc_axi_rlast),
    .if_mmi_ps_dc_axi_rid(if_mmi_ps_dc_axi_rid),
    .if_mmi_ps_dc_axi_rresp(if_mmi_ps_dc_axi_rresp),
    .if_mmi_ps_dc_axi_rdata(if_mmi_ps_dc_axi_rdata),
    .if_mmi_ps_dc_axi_ruser(if_mmi_ps_dc_axi_ruser),
    .if_mmi_ps_dc_axi_bvalid(if_mmi_ps_dc_axi_bvalid),
    .if_mmi_ps_dc_axi_bready(if_mmi_ps_dc_axi_bready),
    .if_mmi_ps_dc_axi_bid(if_mmi_ps_dc_axi_bid),
    .if_mmi_ps_dc_axi_bresp(if_mmi_ps_dc_axi_bresp),
    .if_mmi_ps_dc_axi_buser(if_mmi_ps_dc_axi_buser),
    .if_mmi_ps_dc_axi_arvalidchk(if_mmi_ps_dc_axi_arvalidchk),
    .if_mmi_ps_dc_axi_arreadychk(if_mmi_ps_dc_axi_arreadychk),
    .if_mmi_ps_dc_axi_aridchk(if_mmi_ps_dc_axi_aridchk),
    .if_mmi_ps_dc_axi_araddrchk(if_mmi_ps_dc_axi_araddrchk),
    .if_mmi_ps_dc_axi_arlenchk(if_mmi_ps_dc_axi_arlenchk),
    .if_mmi_ps_dc_axi_arctlchk0(if_mmi_ps_dc_axi_arctlchk0),
    .if_mmi_ps_dc_axi_arctlchk1(if_mmi_ps_dc_axi_arctlchk1),
    .if_mmi_ps_dc_axi_aruserchk(if_mmi_ps_dc_axi_aruserchk),
    .if_mmi_ps_dc_axi_awvalidchk(if_mmi_ps_dc_axi_awvalidchk),
    .if_mmi_ps_dc_axi_awreadychk(if_mmi_ps_dc_axi_awreadychk),
    .if_mmi_ps_dc_axi_awidchk(if_mmi_ps_dc_axi_awidchk),
    .if_mmi_ps_dc_axi_awaddrchk(if_mmi_ps_dc_axi_awaddrchk),
    .if_mmi_ps_dc_axi_awlenchk(if_mmi_ps_dc_axi_awlenchk),
    .if_mmi_ps_dc_axi_awctlchk0(if_mmi_ps_dc_axi_awctlchk0),
    .if_mmi_ps_dc_axi_awctlchk1(if_mmi_ps_dc_axi_awctlchk1),
    .if_mmi_ps_dc_axi_awuserchk(if_mmi_ps_dc_axi_awuserchk),
    .if_mmi_ps_dc_axi_wvalidchk(if_mmi_ps_dc_axi_wvalidchk),
    .if_mmi_ps_dc_axi_wreadychk(if_mmi_ps_dc_axi_wreadychk),
    .if_mmi_ps_dc_axi_wdatachk(if_mmi_ps_dc_axi_wdatachk),
    .if_mmi_ps_dc_axi_wstrbchk(if_mmi_ps_dc_axi_wstrbchk),
    .if_mmi_ps_dc_axi_wlastchk(if_mmi_ps_dc_axi_wlastchk),
    .if_mmi_ps_dc_axi_wuserchk(if_mmi_ps_dc_axi_wuserchk),
    .if_mmi_ps_dc_axi_rvalidchk(if_mmi_ps_dc_axi_rvalidchk),
    .if_mmi_ps_dc_axi_rreadychk(if_mmi_ps_dc_axi_rreadychk),
    .if_mmi_ps_dc_axi_rdatachk(if_mmi_ps_dc_axi_rdatachk),
    .if_mmi_ps_dc_axi_rrespchk(if_mmi_ps_dc_axi_rrespchk),
    .if_mmi_ps_dc_axi_rlastchk(if_mmi_ps_dc_axi_rlastchk),
    .if_mmi_ps_dc_axi_ruserchk(if_mmi_ps_dc_axi_ruserchk),
    .if_mmi_ps_dc_axi_ridchk(if_mmi_ps_dc_axi_ridchk),
    .if_mmi_ps_dc_axi_bvalidchk(if_mmi_ps_dc_axi_bvalidchk),
    .if_mmi_ps_dc_axi_breadychk(if_mmi_ps_dc_axi_breadychk),
    .if_mmi_ps_dc_axi_bidchk(if_mmi_ps_dc_axi_bidchk),
    .if_mmi_ps_dc_axi_brespchk(if_mmi_ps_dc_axi_brespchk),
    .if_mmi_ps_dc_axi_buserchk(if_mmi_ps_dc_axi_buserchk),
    .if_mmi_ps_merged_axi_arvalid(if_mmi_ps_merged_axi_arvalid),
    .if_mmi_ps_merged_axi_arready(if_mmi_ps_merged_axi_arready),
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
    .if_mmi_ps_merged_axi_awready(if_mmi_ps_merged_axi_awready),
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
    .if_mmi_ps_merged_axi_wready(if_mmi_ps_merged_axi_wready),
    .if_mmi_ps_merged_axi_wlast(if_mmi_ps_merged_axi_wlast),
    .if_mmi_ps_merged_axi_wdata(if_mmi_ps_merged_axi_wdata),
    .if_mmi_ps_merged_axi_wstrb(if_mmi_ps_merged_axi_wstrb),
    .if_mmi_ps_merged_axi_wuser(if_mmi_ps_merged_axi_wuser),
    .if_mmi_ps_merged_axi_rvalid(if_mmi_ps_merged_axi_rvalid),
    .if_mmi_ps_merged_axi_rready(if_mmi_ps_merged_axi_rready),
    .if_mmi_ps_merged_axi_rlast(if_mmi_ps_merged_axi_rlast),
    .if_mmi_ps_merged_axi_rid(if_mmi_ps_merged_axi_rid),
    .if_mmi_ps_merged_axi_rresp(if_mmi_ps_merged_axi_rresp),
    .if_mmi_ps_merged_axi_rdata(if_mmi_ps_merged_axi_rdata),
    .if_mmi_ps_merged_axi_ruser(if_mmi_ps_merged_axi_ruser),
    .if_mmi_ps_merged_axi_bvalid(if_mmi_ps_merged_axi_bvalid),
    .if_mmi_ps_merged_axi_bready(if_mmi_ps_merged_axi_bready),
    .if_mmi_ps_merged_axi_bid(if_mmi_ps_merged_axi_bid),
    .if_mmi_ps_merged_axi_bresp(if_mmi_ps_merged_axi_bresp),
    .if_mmi_ps_merged_axi_buser(if_mmi_ps_merged_axi_buser),
    .ps_mmi_stc_100mhz_clk(ps_mmi_stc_100mhz_clk),
    .ps_mmi_stc_cnt_load(ps_mmi_stc_cnt_load),
    .pcie0_perst_n(pcie0_perst_n),
    .pcie1_perst_n(pcie1_perst_n),
    .hsdp_perst_n(hsdp_perst_n),
    .fpx_mmi_topsw_clk(fpx_mmi_topsw_clk),
    .ps_axi_cfg_clk(ps_axi_cfg_clk),
    .ps_mmi_ref_clk(ps_mmi_ref_clk),
    .ps_gt_hsdp_pipeclk(ps_gt_hsdp_pipeclk),
    .ps_gt_hsdp_rxusrclk(ps_gt_hsdp_rxusrclk),
    .gt_ps_hsdp_txoutclk(gt_ps_hsdp_txoutclk),
    .gt_ps_hsdp_rxoutclk(gt_ps_hsdp_rxoutclk),
    .mmi_rclk_0(mmi_rclk_0),
    .ps_mmi_sysmon_clk(ps_mmi_sysmon_clk),
    .pspl_mmi_gt_fti_dmonitor_clk(pspl_mmi_gt_fti_dmonitor_clk),
    .fpd_mmi_por_n(fpd_mmi_por_n),
    .ps_mmi_dbg_raw_rst_n(ps_mmi_dbg_raw_rst_n),
    .fpd_init_vccaux_lvlsh_b(fpd_init_vccaux_lvlsh_b),
    .lpd_mmi_switch_timeout_cnt(lpd_mmi_switch_timeout_cnt),
    .ps_tsu_clk(ps_tsu_clk),
    .ps_gem_tsu_rstn(ps_gem_tsu_rstn),
    .mmi_ps_mdc(mmi_ps_mdc),
    .mmi_ps_mdio_en(mmi_ps_mdio_en),
    .ps_mmi_mdio_in(ps_mmi_mdio_in),
    .mmi_ps_mdio_out(mmi_ps_mdio_out),
    .ps_mmi_ext_tsu_timer(ps_mmi_ext_tsu_timer),
    .pspl_mmi_gem_tsu_inc_ctrl(pspl_mmi_gem_tsu_inc_ctrl),
    .ps_mmi_mio_dp_sink_hpd_i(ps_mmi_mio_dp_sink_hpd_i),
    .pspl_mmi_aux_ref_clk(pspl_mmi_aux_ref_clk),
    .ps_mmi_dc_t10mode_clk(ps_mmi_dc_t10mode_clk),
    .ps_mmi_dc_t10mode_i2s_clk(ps_mmi_dc_t10mode_i2s_clk),
    .if_ps_gtyp_hsdp_txdata(if_ps_gtyp_hsdp_txdata),
    .if_ps_gtyp_hsdp_rxdata(if_ps_gtyp_hsdp_rxdata),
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
    .if_ps_gtyp_hsdp_rxdatavalid(if_ps_gtyp_hsdp_rxdatavalid),
    .if_ps_gtyp_hsdp_rxheader(if_ps_gtyp_hsdp_rxheader),
    .if_ps_gtyp_hsdp_rxheadervalid(if_ps_gtyp_hsdp_rxheadervalid),
    .if_ps_gtyp_hsdp_rxgearboxslip(if_ps_gtyp_hsdp_rxgearboxslip),
    .if_ps_gtyp_hsdp_rxpcsreset(if_ps_gtyp_hsdp_rxpcsreset),
    .if_ps_gtyp_hsdp_txresetdone(if_ps_gtyp_hsdp_txresetdone),
    .if_ps_gtyp_hsdp_rxresetdone(if_ps_gtyp_hsdp_rxresetdone),
    .if_ps_gtyp_hsdp_phyready(if_ps_gtyp_hsdp_phyready),
    .if_pl_gtyp_fti64_dmonfiforeset(if_pl_gtyp_fti64_dmonfiforeset),
    .if_pl_gtyp_fti64_dmonitorout(if_pl_gtyp_fti64_dmonitorout),
    .if_mmi_pl_isr_corr_event(),
    .if_mmi_pl_isr_uncorr_event(),
    .if_mmi_pl_isr_misc_event(),
    .mmi_pl_pcie0_perstn(),
    .mmi_pl_spare(),
    .pl_mmi_spare(32'B0),
    .pl_gem_tx_clk(1'B0),
    .pl_gem_rx_clk(1'B0),
    .gem_pl_tx_clk(),
    .gem_pl_rx_clk(),
    .mmipl_mmi_tsu_clk(1'B0),
    .mmi_mmipl_tsu_clk(),
    .mmi_mmipl_tsu_timer_cnt(),
    .mmi_mmipl_tsu_timer_cmp_val(),
    .if_pl_mmi_gem_ext_fifo_tx_r_data(64'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_mod(4'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_sop(1'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_eop(1'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_eop_early(1'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_err(1'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_valid(1'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_data_rdy(4'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_underflow(1'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_flushed(1'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_control(1'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_frame_size_vld(4'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_frame_size(56'B0),
    .if_pl_mmi_gem_ext_fifo_dma_tx_status_tog(1'B0),
    .if_pl_mmi_gem_ext_fifo_rx_w_wr(),
    .if_pl_mmi_gem_ext_fifo_rx_w_data(),
    .if_pl_mmi_gem_ext_fifo_rx_w_mod(),
    .if_pl_mmi_gem_ext_fifo_rx_w_sop(),
    .if_pl_mmi_gem_ext_fifo_rx_w_eop(),
    .if_pl_mmi_gem_ext_fifo_rx_w_err(),
    .if_pl_mmi_gem_ext_fifo_rx_w_flush(),
    .if_pl_mmi_gem_ext_fifo_rx_w_status(),
    .if_pl_mmi_gem_ext_fifo_rx_w_queue(),
    .if_pl_mmi_gem_ext_fifo_rx_databuf_wr_q0(),
    .if_pl_mmi_gem_ext_fifo_rx_databuf_wr_q1(),
    .if_pl_mmi_gem_ext_fifo_rx_databuf_wr_q2(),
    .if_pl_mmi_gem_ext_fifo_rx_databuf_wr_q3(),
    .if_pl_mmi_gem_ext_fifo_add_match_vec(),
    .if_pl_mmi_gem_ext_fifo_rx_w_timestamp(),
    .if_pl_mmi_gem_ext_fifo_tx_r_timestamp(),
    .if_pl_mmi_gem_ext_fifo_rx_w_overflow(1'B0),
    .if_pl_mmi_gem_ext_fifo_tx_r_queue(),
    .if_pl_mmi_gem_ext_fifo_tx_r_rd(),
    .if_pl_mmi_gem_ext_fifo_tx_r_status(),
    .if_pl_mmi_gem_ext_fifo_dma_tx_end_tog(),
    .if_pl_mmi_gem_1588_ptp_sof_tx(),
    .if_pl_mmi_gem_1588_ptp_sync_frame_tx(),
    .if_pl_mmi_gem_1588_ptp_delay_req_tx(),
    .if_pl_mmi_gem_1588_ptp_pdelay_req_tx(),
    .if_pl_mmi_gem_1588_ptp_pdelay_resp_tx(),
    .if_pl_mmi_gem_1588_ptp_sof_rx(),
    .if_pl_mmi_gem_1588_ptp_sync_frame_rx(),
    .if_pl_mmi_gem_1588_ptp_delay_req_rx(),
    .if_pl_mmi_gem_1588_ptp_pdelay_req_rx(),
    .if_pl_mmi_gem_1588_ptp_pdelay_resp_rx(),
    .pl_mmi_dc_2x_clk(1'B0),
    .pl_mmi_dc_1x_clk(1'B0),
    .pl_mmi_dc_s1_clk(1'B0),
    .pl_mmi_dc_s2_clk(1'B0),
    .pl_mmi_dc_s3_clk(1'B0),
    .dp_external_vsync_event(1'B0),
    .dp_external_custom_event1(1'B0),
    .dp_external_custom_event2(1'B0),
    .video_format(3'B0),
    .if_pl_mmi_video_s0_vdata(144'B0),
    .if_pl_mmi_video_s0_dataen(1'B0),
    .if_pl_mmi_video_s0_hsync(1'B0),
    .if_pl_mmi_video_s0_vsync(1'B0),
    .if_pl_mmi_video_s1_vdata(72'B0),
    .if_pl_mmi_video_s1_dataen(1'B0),
    .if_pl_mmi_video_s1_hsync(1'B0),
    .if_pl_mmi_video_s1_vsync(1'B0),
    .if_pl_mmi_video_s2_vdata(36'B0),
    .if_pl_mmi_video_s3_vdata(36'B0),
    .if_pl_mmi_video_s2_dataen(1'B0),
    .if_pl_mmi_video_s3_dataen(1'B0),
    .if_pl_mmi_video_s2_hsync(1'B0),
    .if_pl_mmi_video_s3_hsync(1'B0),
    .if_pl_mmi_video_s2_vsync(1'B0),
    .if_pl_mmi_video_s3_vsync(1'B0),
    .if_pl_mmi_vp0_vdata(72'B0),
    .if_pl_mmi_vp1_vdata(72'B0),
    .if_pl_mmi_vp0_dataen(1'B0),
    .if_pl_mmi_vp0_hsync(1'B0),
    .if_pl_mmi_vp0_vsync(1'B0),
    .if_pl_mmi_vp1_dataen(1'B0),
    .if_pl_mmi_vp1_hsync(1'B0),
    .if_pl_mmi_vp1_vsync(1'B0),
    .if_mmi_pl_video_s0_vdata(),
    .if_mmi_pl_video_s0_dataen(),
    .if_mmi_pl_video_s0_hsync(),
    .if_mmi_pl_video_s0_vsync(),
    .hsync_err(),
    .vsync_err(),
    .dataen_err(),
    .strt_capture(),
    .vsync0_cnt(),
    .vsync1_cnt(),
    .video_ctrl(11'B0),
    .if_pl_mmi_sdp0_extsdpreqi(1'B0),
    .if_pl_mmi_sdp0_extsdpdatai(72'B0),
    .if_pl_mmi_sdp0_extsdpacko(),
    .if_pl_mmi_sdp0_extsdpverticalblankingo(),
    .if_pl_mmi_sdp0_extsdphorizontalblankingo(),
    .if_pl_mmi_sdp0_extsdplinecntmat(),
    .if_pl_mmi_sdp1_extsdpreqi(1'B0),
    .if_pl_mmi_sdp2_extsdpreqi(1'B0),
    .if_pl_mmi_sdp3_extsdpreqi(1'B0),
    .if_pl_mmi_sdp1_extsdpdatai(72'B0),
    .if_pl_mmi_sdp2_extsdpdatai(72'B0),
    .if_pl_mmi_sdp3_extsdpdatai(72'B0),
    .if_pl_mmi_sdp1_extsdpacko(),
    .if_pl_mmi_sdp2_extsdpacko(),
    .if_pl_mmi_sdp3_extsdpacko(),
    .if_pl_mmi_sdp1_extsdpverticalblankingo(),
    .if_pl_mmi_sdp2_extsdpverticalblankingo(),
    .if_pl_mmi_sdp3_extsdpverticalblankingo(),
    .if_pl_mmi_sdp1_extsdphorizontalblankingo(),
    .if_pl_mmi_sdp2_extsdphorizontalblankingo(),
    .if_pl_mmi_sdp3_extsdphorizontalblankingo(),
    .if_pl_mmi_sdp1_extsdplinecntmat(),
    .if_pl_mmi_sdp2_extsdplinecntmat(),
    .if_pl_mmi_sdp3_extsdplinecntmat(),
    .if_pl_mmi_sdp00_extsdpreqi(1'B0),
    .if_pl_mmi_sdp00_extsdpdatai(72'B0),
    .if_pl_mmi_sdp00_extsdpacko(),
    .if_pl_mmi_sdp00_extsdpverticalblankingo(),
    .if_pl_mmi_sdp00_extsdphorizontalblankingo(),
    .if_pl_mmi_sdp00_extsdplinecntmat(),
    .if_pl_mmi_sdp01_extsdpreqi(1'B0),
    .if_pl_mmi_sdp01_extsdpdatai(72'B0),
    .if_pl_mmi_sdp01_extsdpacko(),
    .if_pl_mmi_sdp01_extsdpverticalblankingo(),
    .if_pl_mmi_sdp01_extsdphorizontalblankingo(),
    .if_pl_mmi_sdp01_extsdplinecntmat(),
    .if_mmi_pl_sdpfb0_extsdpreqi(),
    .if_mmi_pl_sdpfb1_extsdpreqi(),
    .if_mmi_pl_sdpfb0_extsdpdatai(),
    .if_mmi_pl_sdpfb1_extsdpdatai(),
    .if_mmi_pl_sdpfb0_extsdpverticalblankingo(1'B0),
    .if_mmi_pl_sdpfb1_extsdpverticalblankingo(1'B0),
    .if_mmi_pl_sdpfb0_extsdphorizontalblankingo(1'B0),
    .if_mmi_pl_sdpfb1_extsdphorizontalblankingo(1'B0),
    .if_mmi_pl_sdpfb0_extdpsdpacki(),
    .if_mmi_pl_sdpfb1_extdpsdpacki(),
    .if_mmi_pl_sdpfb0_extdpsdpverticalblankingi(),
    .if_mmi_pl_sdpfb1_extdpsdpverticalblankingi(),
    .if_mmi_pl_sdpfb0_extdpsdphorizontalblankingi(),
    .if_mmi_pl_sdpfb1_extdpsdphorizontalblankingi(),
    .if_mmi_pl_sdpfb0_extsdpacko(1'B0),
    .if_mmi_pl_sdpfb1_extsdpacko(1'B0),
    .pl_mmi_dc_i2s_s1_clk(1'B0),
    .pl_mmi_dc_i2s_s2_clk(1'B0),
    .pl_mmi_dc_i2s_s3_clk(1'B0),
    .pl_mmi_dc_i2s_s0_clk(1'B0),
    .if_pl_mmi_i2s1_i2sdatai(4'B0),
    .if_pl_mmi_i2s2_i2sdatai(4'B0),
    .if_pl_mmi_i2s3_i2sdatai(4'B0),
    .if_pl_mmi_i2s1_i2slrclki(1'B0),
    .if_pl_mmi_i2s2_i2slrclki(1'B0),
    .if_pl_mmi_i2s3_i2slrclki(1'B0),
    .if_pl_mmi_i2s0_i2sdatai(4'B0),
    .if_pl_mmi_i2s0_i2slrclki(1'B0),
    .if_mmi_pl_i2s0_i2sdatai(),
    .if_mmi_pl_i2s0_i2slrclki(),
    .mmi_pl_gpo(),
    .pl_mmi_gpi(16'B0),
    .iso_mmi_pl_n(),
    .pl_ps_mmi_irq0(pl_ps_mmi_irq0),
    .pl_ps_mmi_irq1(pl_ps_mmi_irq1),
    .pl_mmi_debug_clk(1'B0),
    .mmi_pl_debug_clk(),
    .mmi_pl_debug_o(),
    .pcie0_m_axis_dbg_tlast(),
    .pcie1_m_axis_dbg_tlast(),
    .pcie0_m_axis_dbg_tdata(),
    .pcie1_m_axis_dbg_tdata(),
    .pcie0_m_axis_dbg_tvalid(),
    .pcie1_m_axis_dbg_tvalid(),
    .pcie0_m_axis_dbg_tready(1'B1),
    .pcie1_m_axis_dbg_tready(1'B1),
    .pcie0_s_axis_dbg_tready(),
    .pcie1_s_axis_dbg_tready(),
    .pcie0_s_axis_dbg_tlast(1'B0),
    .pcie1_s_axis_dbg_tlast(1'B0),
    .pcie0_s_axis_dbg_tdata(32'B0),
    .pcie1_s_axis_dbg_tdata(32'B0),
    .pcie0_s_axis_dbg_tvalid(1'B0),
    .pcie1_s_axis_dbg_tvalid(1'B0),
    .pcie0_dbg_aclk(1'B0),
    .pcie1_dbg_aclk(1'B0),
    .pcie0_dbg_aresetn(1'B1),
    .pcie1_dbg_aresetn(1'B1),
    .mmipl_mmi_ptm_clk(1'B0),
    .mmipl_mmi_ptm_load(1'B0),
    .gt_refclk0_n(1'B0),
    .gt_refclk0_p(1'B0),
    .gt_txn(),
    .gt_txp(),
    .gt_rxn(4'B0),
    .gt_rxp(4'B0),
    .gt_refclk1_n(1'B0),
    .gt_refclk1_p(1'B0),
    .vp0_video_in_tdata(72'B0),
    .vp0_video_in_tlast(1'B0),
    .vp0_video_in_tready(),
    .vp0_video_in_tuser(1'B0),
    .vp0_video_in_tvalid(1'B0),
    .vp1_video_in_tdata(72'B0),
    .vp1_video_in_tlast(1'B0),
    .vp1_video_in_tready(),
    .vp1_video_in_tuser(1'B0),
    .vp1_video_in_tvalid(1'B0),
    .vid_fdbk_reset(1'B0),
    .vid_fdbk_bpc(3'B0),
    .vid_fdbk_color_format(3'B0),
    .vid_fdbk_pixel_mode(3'B0),
    .vid_fdbk_hres(16'B0),
    .vid_fdbk_hres_cntr(),
    .vid_fdbk_vres_cntr(),
    .m_axis_video_tdata(),
    .m_axis_video_tlast(),
    .m_axis_video_tready(1'B0),
    .m_axis_video_tuser(),
    .m_axis_video_tvalid(),
    .s0_in_dataen(1'B0),
    .s0_in_hblank(1'B0),
    .s0_in_hsync(1'B0),
    .s0_in_vblank(1'B0),
    .s0_in_vsync(1'B0),
    .s0_vid_io_out_ce(1'B0),
    .s0_vtg_ce(),
    .s0_sof_out(),
    .s0_video_in_tdata(144'B0),
    .s0_video_in_tlast(1'B0),
    .s0_video_in_tready(),
    .s0_video_in_tuser(1'B0),
    .s0_video_in_tvalid(1'B0),
    .s0_video_aresetn(1'B0),
    .s0_video_aclken(1'B0),
    .s0_aclk(1'B0),
    .s0_vid_io_out_reset(1'B0),
    .s1_video_in_tdata(72'B0),
    .s1_video_in_tlast(1'B0),
    .s1_video_in_tready(),
    .s1_video_in_tuser(1'B0),
    .s1_video_in_tvalid(1'B0),
    .s1_in_dataen(1'B0),
    .s1_in_hblank(1'B0),
    .s1_in_hsync(1'B0),
    .s1_in_vblank(1'B0),
    .s1_in_vsync(1'B0),
    .s1_video_aresetn(1'B0),
    .s1_video_aclken(1'B0),
    .s1_vid_io_out_ce(1'B0),
    .s1_vtg_ce(),
    .s1_sof_out(),
    .s1_aclk(1'B0),
    .s1_vid_io_out_reset(1'B0),
    .s2_video_in_tdata(40'B0),
    .s2_video_in_tlast(1'B0),
    .s2_video_in_tready(),
    .s2_video_in_tuser(1'B0),
    .s2_video_in_tvalid(1'B0),
    .s2_in_dataen(1'B0),
    .s2_in_hblank(1'B0),
    .s2_in_hsync(1'B0),
    .s2_in_vblank(1'B0),
    .s2_in_vsync(1'B0),
    .s2_video_aresetn(1'B0),
    .s2_video_aclken(1'B0),
    .s2_vid_io_out_ce(1'B0),
    .s2_vtg_ce(),
    .s2_sof_out(),
    .s2_aclk(1'B0),
    .s2_vid_io_out_reset(1'B0),
    .s3_video_in_tdata(40'B0),
    .s3_video_in_tlast(1'B0),
    .s3_video_in_tready(),
    .s3_video_in_tuser(1'B0),
    .s3_video_in_tvalid(1'B0),
    .s3_in_dataen(1'B0),
    .s3_in_hblank(1'B0),
    .s3_in_hsync(1'B0),
    .s3_in_vblank(1'B0),
    .s3_in_vsync(1'B0),
    .s3_video_aresetn(1'B0),
    .s3_video_aclken(1'B0),
    .s3_vid_io_out_ce(1'B0),
    .s3_vtg_ce(),
    .s3_sof_out(),
    .s3_aclk(1'B0),
    .s3_vid_io_out_reset(1'B0)
  );
endmodule
