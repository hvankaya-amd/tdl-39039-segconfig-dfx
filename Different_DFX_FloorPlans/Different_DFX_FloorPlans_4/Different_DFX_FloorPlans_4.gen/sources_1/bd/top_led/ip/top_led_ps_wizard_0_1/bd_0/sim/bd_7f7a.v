//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Command: generate_target bd_7f7a.bd
//Design : bd_7f7a
//Purpose: IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "bd_7f7a,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=bd_7f7a,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "top_led_ps_wizard_0_1.hwdef" *) 
module bd_7f7a
   (FPD_AXI_NOC0_araddr,
    FPD_AXI_NOC0_arburst,
    FPD_AXI_NOC0_arcache,
    FPD_AXI_NOC0_arid,
    FPD_AXI_NOC0_arlen,
    FPD_AXI_NOC0_arlock,
    FPD_AXI_NOC0_arprot,
    FPD_AXI_NOC0_arqos,
    FPD_AXI_NOC0_arready,
    FPD_AXI_NOC0_arsize,
    FPD_AXI_NOC0_aruser,
    FPD_AXI_NOC0_arvalid,
    FPD_AXI_NOC0_awaddr,
    FPD_AXI_NOC0_awburst,
    FPD_AXI_NOC0_awcache,
    FPD_AXI_NOC0_awid,
    FPD_AXI_NOC0_awlen,
    FPD_AXI_NOC0_awlock,
    FPD_AXI_NOC0_awprot,
    FPD_AXI_NOC0_awqos,
    FPD_AXI_NOC0_awready,
    FPD_AXI_NOC0_awsize,
    FPD_AXI_NOC0_awuser,
    FPD_AXI_NOC0_awvalid,
    FPD_AXI_NOC0_bid,
    FPD_AXI_NOC0_bready,
    FPD_AXI_NOC0_bresp,
    FPD_AXI_NOC0_bvalid,
    FPD_AXI_NOC0_rdata,
    FPD_AXI_NOC0_rid,
    FPD_AXI_NOC0_rlast,
    FPD_AXI_NOC0_rready,
    FPD_AXI_NOC0_rresp,
    FPD_AXI_NOC0_rvalid,
    FPD_AXI_NOC0_wdata,
    FPD_AXI_NOC0_wlast,
    FPD_AXI_NOC0_wready,
    FPD_AXI_NOC0_wstrb,
    FPD_AXI_NOC0_wuser,
    FPD_AXI_NOC0_wvalid,
    FPD_AXI_NOC1_araddr,
    FPD_AXI_NOC1_arburst,
    FPD_AXI_NOC1_arcache,
    FPD_AXI_NOC1_arid,
    FPD_AXI_NOC1_arlen,
    FPD_AXI_NOC1_arlock,
    FPD_AXI_NOC1_arprot,
    FPD_AXI_NOC1_arqos,
    FPD_AXI_NOC1_arready,
    FPD_AXI_NOC1_arsize,
    FPD_AXI_NOC1_aruser,
    FPD_AXI_NOC1_arvalid,
    FPD_AXI_NOC1_awaddr,
    FPD_AXI_NOC1_awburst,
    FPD_AXI_NOC1_awcache,
    FPD_AXI_NOC1_awid,
    FPD_AXI_NOC1_awlen,
    FPD_AXI_NOC1_awlock,
    FPD_AXI_NOC1_awprot,
    FPD_AXI_NOC1_awqos,
    FPD_AXI_NOC1_awready,
    FPD_AXI_NOC1_awsize,
    FPD_AXI_NOC1_awuser,
    FPD_AXI_NOC1_awvalid,
    FPD_AXI_NOC1_bid,
    FPD_AXI_NOC1_bready,
    FPD_AXI_NOC1_bresp,
    FPD_AXI_NOC1_bvalid,
    FPD_AXI_NOC1_rdata,
    FPD_AXI_NOC1_rid,
    FPD_AXI_NOC1_rlast,
    FPD_AXI_NOC1_rready,
    FPD_AXI_NOC1_rresp,
    FPD_AXI_NOC1_rvalid,
    FPD_AXI_NOC1_wdata,
    FPD_AXI_NOC1_wlast,
    FPD_AXI_NOC1_wready,
    FPD_AXI_NOC1_wstrb,
    FPD_AXI_NOC1_wuser,
    FPD_AXI_NOC1_wvalid,
    FPD_AXI_NOC2_araddr,
    FPD_AXI_NOC2_arburst,
    FPD_AXI_NOC2_arcache,
    FPD_AXI_NOC2_arid,
    FPD_AXI_NOC2_arlen,
    FPD_AXI_NOC2_arlock,
    FPD_AXI_NOC2_arprot,
    FPD_AXI_NOC2_arqos,
    FPD_AXI_NOC2_arready,
    FPD_AXI_NOC2_arsize,
    FPD_AXI_NOC2_aruser,
    FPD_AXI_NOC2_arvalid,
    FPD_AXI_NOC2_awaddr,
    FPD_AXI_NOC2_awburst,
    FPD_AXI_NOC2_awcache,
    FPD_AXI_NOC2_awid,
    FPD_AXI_NOC2_awlen,
    FPD_AXI_NOC2_awlock,
    FPD_AXI_NOC2_awprot,
    FPD_AXI_NOC2_awqos,
    FPD_AXI_NOC2_awready,
    FPD_AXI_NOC2_awsize,
    FPD_AXI_NOC2_awuser,
    FPD_AXI_NOC2_awvalid,
    FPD_AXI_NOC2_bid,
    FPD_AXI_NOC2_bready,
    FPD_AXI_NOC2_bresp,
    FPD_AXI_NOC2_bvalid,
    FPD_AXI_NOC2_rdata,
    FPD_AXI_NOC2_rid,
    FPD_AXI_NOC2_rlast,
    FPD_AXI_NOC2_rready,
    FPD_AXI_NOC2_rresp,
    FPD_AXI_NOC2_rvalid,
    FPD_AXI_NOC2_wdata,
    FPD_AXI_NOC2_wlast,
    FPD_AXI_NOC2_wready,
    FPD_AXI_NOC2_wstrb,
    FPD_AXI_NOC2_wuser,
    FPD_AXI_NOC2_wvalid,
    FPD_AXI_NOC3_araddr,
    FPD_AXI_NOC3_arburst,
    FPD_AXI_NOC3_arcache,
    FPD_AXI_NOC3_arid,
    FPD_AXI_NOC3_arlen,
    FPD_AXI_NOC3_arlock,
    FPD_AXI_NOC3_arprot,
    FPD_AXI_NOC3_arqos,
    FPD_AXI_NOC3_arready,
    FPD_AXI_NOC3_arsize,
    FPD_AXI_NOC3_aruser,
    FPD_AXI_NOC3_arvalid,
    FPD_AXI_NOC3_awaddr,
    FPD_AXI_NOC3_awburst,
    FPD_AXI_NOC3_awcache,
    FPD_AXI_NOC3_awid,
    FPD_AXI_NOC3_awlen,
    FPD_AXI_NOC3_awlock,
    FPD_AXI_NOC3_awprot,
    FPD_AXI_NOC3_awqos,
    FPD_AXI_NOC3_awready,
    FPD_AXI_NOC3_awsize,
    FPD_AXI_NOC3_awuser,
    FPD_AXI_NOC3_awvalid,
    FPD_AXI_NOC3_bid,
    FPD_AXI_NOC3_bready,
    FPD_AXI_NOC3_bresp,
    FPD_AXI_NOC3_bvalid,
    FPD_AXI_NOC3_rdata,
    FPD_AXI_NOC3_rid,
    FPD_AXI_NOC3_rlast,
    FPD_AXI_NOC3_rready,
    FPD_AXI_NOC3_rresp,
    FPD_AXI_NOC3_rvalid,
    FPD_AXI_NOC3_wdata,
    FPD_AXI_NOC3_wlast,
    FPD_AXI_NOC3_wready,
    FPD_AXI_NOC3_wstrb,
    FPD_AXI_NOC3_wuser,
    FPD_AXI_NOC3_wvalid,
    FPD_AXI_NOC4_araddr,
    FPD_AXI_NOC4_arburst,
    FPD_AXI_NOC4_arcache,
    FPD_AXI_NOC4_arid,
    FPD_AXI_NOC4_arlen,
    FPD_AXI_NOC4_arlock,
    FPD_AXI_NOC4_arprot,
    FPD_AXI_NOC4_arqos,
    FPD_AXI_NOC4_arready,
    FPD_AXI_NOC4_arsize,
    FPD_AXI_NOC4_aruser,
    FPD_AXI_NOC4_arvalid,
    FPD_AXI_NOC4_awaddr,
    FPD_AXI_NOC4_awburst,
    FPD_AXI_NOC4_awcache,
    FPD_AXI_NOC4_awid,
    FPD_AXI_NOC4_awlen,
    FPD_AXI_NOC4_awlock,
    FPD_AXI_NOC4_awprot,
    FPD_AXI_NOC4_awqos,
    FPD_AXI_NOC4_awready,
    FPD_AXI_NOC4_awsize,
    FPD_AXI_NOC4_awuser,
    FPD_AXI_NOC4_awvalid,
    FPD_AXI_NOC4_bid,
    FPD_AXI_NOC4_bready,
    FPD_AXI_NOC4_bresp,
    FPD_AXI_NOC4_bvalid,
    FPD_AXI_NOC4_rdata,
    FPD_AXI_NOC4_rid,
    FPD_AXI_NOC4_rlast,
    FPD_AXI_NOC4_rready,
    FPD_AXI_NOC4_rresp,
    FPD_AXI_NOC4_rvalid,
    FPD_AXI_NOC4_wdata,
    FPD_AXI_NOC4_wlast,
    FPD_AXI_NOC4_wready,
    FPD_AXI_NOC4_wstrb,
    FPD_AXI_NOC4_wuser,
    FPD_AXI_NOC4_wvalid,
    FPD_AXI_NOC5_araddr,
    FPD_AXI_NOC5_arburst,
    FPD_AXI_NOC5_arcache,
    FPD_AXI_NOC5_arid,
    FPD_AXI_NOC5_arlen,
    FPD_AXI_NOC5_arlock,
    FPD_AXI_NOC5_arprot,
    FPD_AXI_NOC5_arqos,
    FPD_AXI_NOC5_arready,
    FPD_AXI_NOC5_arsize,
    FPD_AXI_NOC5_aruser,
    FPD_AXI_NOC5_arvalid,
    FPD_AXI_NOC5_awaddr,
    FPD_AXI_NOC5_awburst,
    FPD_AXI_NOC5_awcache,
    FPD_AXI_NOC5_awid,
    FPD_AXI_NOC5_awlen,
    FPD_AXI_NOC5_awlock,
    FPD_AXI_NOC5_awprot,
    FPD_AXI_NOC5_awqos,
    FPD_AXI_NOC5_awready,
    FPD_AXI_NOC5_awsize,
    FPD_AXI_NOC5_awuser,
    FPD_AXI_NOC5_awvalid,
    FPD_AXI_NOC5_bid,
    FPD_AXI_NOC5_bready,
    FPD_AXI_NOC5_bresp,
    FPD_AXI_NOC5_bvalid,
    FPD_AXI_NOC5_rdata,
    FPD_AXI_NOC5_rid,
    FPD_AXI_NOC5_rlast,
    FPD_AXI_NOC5_rready,
    FPD_AXI_NOC5_rresp,
    FPD_AXI_NOC5_rvalid,
    FPD_AXI_NOC5_wdata,
    FPD_AXI_NOC5_wlast,
    FPD_AXI_NOC5_wready,
    FPD_AXI_NOC5_wstrb,
    FPD_AXI_NOC5_wuser,
    FPD_AXI_NOC5_wvalid,
    FPD_AXI_NOC6_araddr,
    FPD_AXI_NOC6_arburst,
    FPD_AXI_NOC6_arcache,
    FPD_AXI_NOC6_arid,
    FPD_AXI_NOC6_arlen,
    FPD_AXI_NOC6_arlock,
    FPD_AXI_NOC6_arprot,
    FPD_AXI_NOC6_arqos,
    FPD_AXI_NOC6_arready,
    FPD_AXI_NOC6_arsize,
    FPD_AXI_NOC6_aruser,
    FPD_AXI_NOC6_arvalid,
    FPD_AXI_NOC6_awaddr,
    FPD_AXI_NOC6_awburst,
    FPD_AXI_NOC6_awcache,
    FPD_AXI_NOC6_awid,
    FPD_AXI_NOC6_awlen,
    FPD_AXI_NOC6_awlock,
    FPD_AXI_NOC6_awprot,
    FPD_AXI_NOC6_awqos,
    FPD_AXI_NOC6_awready,
    FPD_AXI_NOC6_awsize,
    FPD_AXI_NOC6_awuser,
    FPD_AXI_NOC6_awvalid,
    FPD_AXI_NOC6_bid,
    FPD_AXI_NOC6_bready,
    FPD_AXI_NOC6_bresp,
    FPD_AXI_NOC6_bvalid,
    FPD_AXI_NOC6_rdata,
    FPD_AXI_NOC6_rid,
    FPD_AXI_NOC6_rlast,
    FPD_AXI_NOC6_rready,
    FPD_AXI_NOC6_rresp,
    FPD_AXI_NOC6_rvalid,
    FPD_AXI_NOC6_wdata,
    FPD_AXI_NOC6_wlast,
    FPD_AXI_NOC6_wready,
    FPD_AXI_NOC6_wstrb,
    FPD_AXI_NOC6_wuser,
    FPD_AXI_NOC6_wvalid,
    FPD_AXI_NOC7_araddr,
    FPD_AXI_NOC7_arburst,
    FPD_AXI_NOC7_arcache,
    FPD_AXI_NOC7_arid,
    FPD_AXI_NOC7_arlen,
    FPD_AXI_NOC7_arlock,
    FPD_AXI_NOC7_arprot,
    FPD_AXI_NOC7_arqos,
    FPD_AXI_NOC7_arready,
    FPD_AXI_NOC7_arsize,
    FPD_AXI_NOC7_aruser,
    FPD_AXI_NOC7_arvalid,
    FPD_AXI_NOC7_awaddr,
    FPD_AXI_NOC7_awburst,
    FPD_AXI_NOC7_awcache,
    FPD_AXI_NOC7_awid,
    FPD_AXI_NOC7_awlen,
    FPD_AXI_NOC7_awlock,
    FPD_AXI_NOC7_awprot,
    FPD_AXI_NOC7_awqos,
    FPD_AXI_NOC7_awready,
    FPD_AXI_NOC7_awsize,
    FPD_AXI_NOC7_awuser,
    FPD_AXI_NOC7_awvalid,
    FPD_AXI_NOC7_bid,
    FPD_AXI_NOC7_bready,
    FPD_AXI_NOC7_bresp,
    FPD_AXI_NOC7_bvalid,
    FPD_AXI_NOC7_rdata,
    FPD_AXI_NOC7_rid,
    FPD_AXI_NOC7_rlast,
    FPD_AXI_NOC7_rready,
    FPD_AXI_NOC7_rresp,
    FPD_AXI_NOC7_rvalid,
    FPD_AXI_NOC7_wdata,
    FPD_AXI_NOC7_wlast,
    FPD_AXI_NOC7_wready,
    FPD_AXI_NOC7_wstrb,
    FPD_AXI_NOC7_wuser,
    FPD_AXI_NOC7_wvalid,
    LPD_AXI_NOC0_araddr,
    LPD_AXI_NOC0_arburst,
    LPD_AXI_NOC0_arcache,
    LPD_AXI_NOC0_arid,
    LPD_AXI_NOC0_arlen,
    LPD_AXI_NOC0_arlock,
    LPD_AXI_NOC0_arprot,
    LPD_AXI_NOC0_arqos,
    LPD_AXI_NOC0_arready,
    LPD_AXI_NOC0_arsize,
    LPD_AXI_NOC0_aruser,
    LPD_AXI_NOC0_arvalid,
    LPD_AXI_NOC0_awaddr,
    LPD_AXI_NOC0_awburst,
    LPD_AXI_NOC0_awcache,
    LPD_AXI_NOC0_awid,
    LPD_AXI_NOC0_awlen,
    LPD_AXI_NOC0_awlock,
    LPD_AXI_NOC0_awprot,
    LPD_AXI_NOC0_awqos,
    LPD_AXI_NOC0_awready,
    LPD_AXI_NOC0_awsize,
    LPD_AXI_NOC0_awuser,
    LPD_AXI_NOC0_awvalid,
    LPD_AXI_NOC0_bid,
    LPD_AXI_NOC0_bready,
    LPD_AXI_NOC0_bresp,
    LPD_AXI_NOC0_bvalid,
    LPD_AXI_NOC0_rdata,
    LPD_AXI_NOC0_rid,
    LPD_AXI_NOC0_rlast,
    LPD_AXI_NOC0_rready,
    LPD_AXI_NOC0_rresp,
    LPD_AXI_NOC0_rvalid,
    LPD_AXI_NOC0_wdata,
    LPD_AXI_NOC0_wlast,
    LPD_AXI_NOC0_wready,
    LPD_AXI_NOC0_wstrb,
    LPD_AXI_NOC0_wvalid,
    PMC_AXI_NOC0_araddr,
    PMC_AXI_NOC0_arburst,
    PMC_AXI_NOC0_arcache,
    PMC_AXI_NOC0_arid,
    PMC_AXI_NOC0_arlen,
    PMC_AXI_NOC0_arlock,
    PMC_AXI_NOC0_arprot,
    PMC_AXI_NOC0_arqos,
    PMC_AXI_NOC0_arready,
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
    PMC_AXI_NOC0_awready,
    PMC_AXI_NOC0_awregion,
    PMC_AXI_NOC0_awsize,
    PMC_AXI_NOC0_awuser,
    PMC_AXI_NOC0_awvalid,
    PMC_AXI_NOC0_bid,
    PMC_AXI_NOC0_bready,
    PMC_AXI_NOC0_bresp,
    PMC_AXI_NOC0_buser,
    PMC_AXI_NOC0_bvalid,
    PMC_AXI_NOC0_rdata,
    PMC_AXI_NOC0_rid,
    PMC_AXI_NOC0_rlast,
    PMC_AXI_NOC0_rready,
    PMC_AXI_NOC0_rresp,
    PMC_AXI_NOC0_ruser,
    PMC_AXI_NOC0_rvalid,
    PMC_AXI_NOC0_wdata,
    PMC_AXI_NOC0_wid,
    PMC_AXI_NOC0_wlast,
    PMC_AXI_NOC0_wready,
    PMC_AXI_NOC0_wstrb,
    PMC_AXI_NOC0_wuser,
    PMC_AXI_NOC0_wvalid,
    fpd_axi_noc0_clk,
    fpd_axi_noc1_clk,
    fpd_axi_noc2_clk,
    fpd_axi_noc3_clk,
    fpd_axi_noc4_clk,
    fpd_axi_noc5_clk,
    fpd_axi_noc6_clk,
    fpd_axi_noc7_clk,
    lpd_axi_noc0_clk,
    pl0_ref_clk,
    pl0_resetn,
    pmc_axi_noc0_clk);
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC0, ADDR_WIDTH 64, ARUSER_WIDTH 16, AWUSER_WIDTH 16, BUSER_WIDTH 0, CATEGORY noc, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc0_clk, DATA_WIDTH 128, FREQ_HZ 933323975, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INDEX 0, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY ps_cci, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 16" *) output [63:0]FPD_AXI_NOC0_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARBURST" *) output [1:0]FPD_AXI_NOC0_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARCACHE" *) output [3:0]FPD_AXI_NOC0_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARID" *) output [15:0]FPD_AXI_NOC0_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARLEN" *) output [7:0]FPD_AXI_NOC0_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARLOCK" *) output FPD_AXI_NOC0_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARPROT" *) output [2:0]FPD_AXI_NOC0_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARQOS" *) output [3:0]FPD_AXI_NOC0_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARREADY" *) input FPD_AXI_NOC0_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARSIZE" *) output [2:0]FPD_AXI_NOC0_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARUSER" *) output [15:0]FPD_AXI_NOC0_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 ARVALID" *) output FPD_AXI_NOC0_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWADDR" *) output [63:0]FPD_AXI_NOC0_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWBURST" *) output [1:0]FPD_AXI_NOC0_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWCACHE" *) output [3:0]FPD_AXI_NOC0_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWID" *) output [15:0]FPD_AXI_NOC0_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWLEN" *) output [7:0]FPD_AXI_NOC0_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWLOCK" *) output FPD_AXI_NOC0_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWPROT" *) output [2:0]FPD_AXI_NOC0_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWQOS" *) output [3:0]FPD_AXI_NOC0_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWREADY" *) input FPD_AXI_NOC0_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWSIZE" *) output [2:0]FPD_AXI_NOC0_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWUSER" *) output [15:0]FPD_AXI_NOC0_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 AWVALID" *) output FPD_AXI_NOC0_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BID" *) input [15:0]FPD_AXI_NOC0_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BREADY" *) output FPD_AXI_NOC0_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BRESP" *) input [1:0]FPD_AXI_NOC0_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 BVALID" *) input FPD_AXI_NOC0_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RDATA" *) input [127:0]FPD_AXI_NOC0_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RID" *) input [15:0]FPD_AXI_NOC0_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RLAST" *) input FPD_AXI_NOC0_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RREADY" *) output FPD_AXI_NOC0_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RRESP" *) input [1:0]FPD_AXI_NOC0_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 RVALID" *) input FPD_AXI_NOC0_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WDATA" *) output [127:0]FPD_AXI_NOC0_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WLAST" *) output FPD_AXI_NOC0_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WREADY" *) input FPD_AXI_NOC0_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WSTRB" *) output [15:0]FPD_AXI_NOC0_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WUSER" *) output [15:0]FPD_AXI_NOC0_wuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC0 WVALID" *) output FPD_AXI_NOC0_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC1, ADDR_WIDTH 64, ARUSER_WIDTH 16, AWUSER_WIDTH 16, BUSER_WIDTH 0, CATEGORY noc, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc1_clk, DATA_WIDTH 128, FREQ_HZ 933323975, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INDEX 1, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY ps_cci, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 16" *) output [63:0]FPD_AXI_NOC1_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARBURST" *) output [1:0]FPD_AXI_NOC1_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARCACHE" *) output [3:0]FPD_AXI_NOC1_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARID" *) output [15:0]FPD_AXI_NOC1_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARLEN" *) output [7:0]FPD_AXI_NOC1_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARLOCK" *) output FPD_AXI_NOC1_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARPROT" *) output [2:0]FPD_AXI_NOC1_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARQOS" *) output [3:0]FPD_AXI_NOC1_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARREADY" *) input FPD_AXI_NOC1_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARSIZE" *) output [2:0]FPD_AXI_NOC1_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARUSER" *) output [15:0]FPD_AXI_NOC1_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 ARVALID" *) output FPD_AXI_NOC1_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWADDR" *) output [63:0]FPD_AXI_NOC1_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWBURST" *) output [1:0]FPD_AXI_NOC1_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWCACHE" *) output [3:0]FPD_AXI_NOC1_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWID" *) output [15:0]FPD_AXI_NOC1_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWLEN" *) output [7:0]FPD_AXI_NOC1_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWLOCK" *) output FPD_AXI_NOC1_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWPROT" *) output [2:0]FPD_AXI_NOC1_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWQOS" *) output [3:0]FPD_AXI_NOC1_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWREADY" *) input FPD_AXI_NOC1_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWSIZE" *) output [2:0]FPD_AXI_NOC1_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWUSER" *) output [15:0]FPD_AXI_NOC1_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 AWVALID" *) output FPD_AXI_NOC1_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BID" *) input [15:0]FPD_AXI_NOC1_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BREADY" *) output FPD_AXI_NOC1_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BRESP" *) input [1:0]FPD_AXI_NOC1_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 BVALID" *) input FPD_AXI_NOC1_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RDATA" *) input [127:0]FPD_AXI_NOC1_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RID" *) input [15:0]FPD_AXI_NOC1_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RLAST" *) input FPD_AXI_NOC1_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RREADY" *) output FPD_AXI_NOC1_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RRESP" *) input [1:0]FPD_AXI_NOC1_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 RVALID" *) input FPD_AXI_NOC1_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WDATA" *) output [127:0]FPD_AXI_NOC1_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WLAST" *) output FPD_AXI_NOC1_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WREADY" *) input FPD_AXI_NOC1_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WSTRB" *) output [15:0]FPD_AXI_NOC1_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WUSER" *) output [15:0]FPD_AXI_NOC1_wuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC1 WVALID" *) output FPD_AXI_NOC1_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC2, ADDR_WIDTH 64, ARUSER_WIDTH 16, AWUSER_WIDTH 16, BUSER_WIDTH 0, CATEGORY noc, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc2_clk, DATA_WIDTH 128, FREQ_HZ 933323975, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INDEX 2, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY ps_cci, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 16" *) output [63:0]FPD_AXI_NOC2_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARBURST" *) output [1:0]FPD_AXI_NOC2_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARCACHE" *) output [3:0]FPD_AXI_NOC2_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARID" *) output [15:0]FPD_AXI_NOC2_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARLEN" *) output [7:0]FPD_AXI_NOC2_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARLOCK" *) output FPD_AXI_NOC2_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARPROT" *) output [2:0]FPD_AXI_NOC2_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARQOS" *) output [3:0]FPD_AXI_NOC2_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARREADY" *) input FPD_AXI_NOC2_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARSIZE" *) output [2:0]FPD_AXI_NOC2_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARUSER" *) output [15:0]FPD_AXI_NOC2_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 ARVALID" *) output FPD_AXI_NOC2_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWADDR" *) output [63:0]FPD_AXI_NOC2_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWBURST" *) output [1:0]FPD_AXI_NOC2_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWCACHE" *) output [3:0]FPD_AXI_NOC2_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWID" *) output [15:0]FPD_AXI_NOC2_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWLEN" *) output [7:0]FPD_AXI_NOC2_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWLOCK" *) output FPD_AXI_NOC2_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWPROT" *) output [2:0]FPD_AXI_NOC2_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWQOS" *) output [3:0]FPD_AXI_NOC2_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWREADY" *) input FPD_AXI_NOC2_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWSIZE" *) output [2:0]FPD_AXI_NOC2_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWUSER" *) output [15:0]FPD_AXI_NOC2_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 AWVALID" *) output FPD_AXI_NOC2_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BID" *) input [15:0]FPD_AXI_NOC2_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BREADY" *) output FPD_AXI_NOC2_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BRESP" *) input [1:0]FPD_AXI_NOC2_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 BVALID" *) input FPD_AXI_NOC2_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RDATA" *) input [127:0]FPD_AXI_NOC2_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RID" *) input [15:0]FPD_AXI_NOC2_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RLAST" *) input FPD_AXI_NOC2_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RREADY" *) output FPD_AXI_NOC2_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RRESP" *) input [1:0]FPD_AXI_NOC2_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 RVALID" *) input FPD_AXI_NOC2_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WDATA" *) output [127:0]FPD_AXI_NOC2_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WLAST" *) output FPD_AXI_NOC2_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WREADY" *) input FPD_AXI_NOC2_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WSTRB" *) output [15:0]FPD_AXI_NOC2_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WUSER" *) output [15:0]FPD_AXI_NOC2_wuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC2 WVALID" *) output FPD_AXI_NOC2_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC3, ADDR_WIDTH 64, ARUSER_WIDTH 16, AWUSER_WIDTH 16, BUSER_WIDTH 0, CATEGORY noc, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc3_clk, DATA_WIDTH 128, FREQ_HZ 933323975, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INDEX 3, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY ps_cci, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 16" *) output [63:0]FPD_AXI_NOC3_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARBURST" *) output [1:0]FPD_AXI_NOC3_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARCACHE" *) output [3:0]FPD_AXI_NOC3_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARID" *) output [15:0]FPD_AXI_NOC3_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARLEN" *) output [7:0]FPD_AXI_NOC3_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARLOCK" *) output FPD_AXI_NOC3_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARPROT" *) output [2:0]FPD_AXI_NOC3_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARQOS" *) output [3:0]FPD_AXI_NOC3_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARREADY" *) input FPD_AXI_NOC3_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARSIZE" *) output [2:0]FPD_AXI_NOC3_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARUSER" *) output [15:0]FPD_AXI_NOC3_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 ARVALID" *) output FPD_AXI_NOC3_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWADDR" *) output [63:0]FPD_AXI_NOC3_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWBURST" *) output [1:0]FPD_AXI_NOC3_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWCACHE" *) output [3:0]FPD_AXI_NOC3_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWID" *) output [15:0]FPD_AXI_NOC3_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWLEN" *) output [7:0]FPD_AXI_NOC3_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWLOCK" *) output FPD_AXI_NOC3_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWPROT" *) output [2:0]FPD_AXI_NOC3_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWQOS" *) output [3:0]FPD_AXI_NOC3_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWREADY" *) input FPD_AXI_NOC3_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWSIZE" *) output [2:0]FPD_AXI_NOC3_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWUSER" *) output [15:0]FPD_AXI_NOC3_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 AWVALID" *) output FPD_AXI_NOC3_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BID" *) input [15:0]FPD_AXI_NOC3_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BREADY" *) output FPD_AXI_NOC3_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BRESP" *) input [1:0]FPD_AXI_NOC3_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 BVALID" *) input FPD_AXI_NOC3_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RDATA" *) input [127:0]FPD_AXI_NOC3_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RID" *) input [15:0]FPD_AXI_NOC3_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RLAST" *) input FPD_AXI_NOC3_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RREADY" *) output FPD_AXI_NOC3_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RRESP" *) input [1:0]FPD_AXI_NOC3_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 RVALID" *) input FPD_AXI_NOC3_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WDATA" *) output [127:0]FPD_AXI_NOC3_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WLAST" *) output FPD_AXI_NOC3_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WREADY" *) input FPD_AXI_NOC3_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WSTRB" *) output [15:0]FPD_AXI_NOC3_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WUSER" *) output [15:0]FPD_AXI_NOC3_wuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC3 WVALID" *) output FPD_AXI_NOC3_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC4, ADDR_WIDTH 64, ARUSER_WIDTH 16, AWUSER_WIDTH 16, BUSER_WIDTH 0, CATEGORY noc, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc4_clk, DATA_WIDTH 128, FREQ_HZ 933323975, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INDEX 4, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY ps_cci, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 16" *) output [63:0]FPD_AXI_NOC4_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARBURST" *) output [1:0]FPD_AXI_NOC4_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARCACHE" *) output [3:0]FPD_AXI_NOC4_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARID" *) output [15:0]FPD_AXI_NOC4_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARLEN" *) output [7:0]FPD_AXI_NOC4_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARLOCK" *) output FPD_AXI_NOC4_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARPROT" *) output [2:0]FPD_AXI_NOC4_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARQOS" *) output [3:0]FPD_AXI_NOC4_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARREADY" *) input FPD_AXI_NOC4_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARSIZE" *) output [2:0]FPD_AXI_NOC4_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARUSER" *) output [15:0]FPD_AXI_NOC4_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 ARVALID" *) output FPD_AXI_NOC4_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWADDR" *) output [63:0]FPD_AXI_NOC4_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWBURST" *) output [1:0]FPD_AXI_NOC4_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWCACHE" *) output [3:0]FPD_AXI_NOC4_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWID" *) output [15:0]FPD_AXI_NOC4_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWLEN" *) output [7:0]FPD_AXI_NOC4_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWLOCK" *) output FPD_AXI_NOC4_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWPROT" *) output [2:0]FPD_AXI_NOC4_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWQOS" *) output [3:0]FPD_AXI_NOC4_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWREADY" *) input FPD_AXI_NOC4_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWSIZE" *) output [2:0]FPD_AXI_NOC4_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWUSER" *) output [15:0]FPD_AXI_NOC4_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 AWVALID" *) output FPD_AXI_NOC4_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BID" *) input [15:0]FPD_AXI_NOC4_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BREADY" *) output FPD_AXI_NOC4_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BRESP" *) input [1:0]FPD_AXI_NOC4_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 BVALID" *) input FPD_AXI_NOC4_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RDATA" *) input [127:0]FPD_AXI_NOC4_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RID" *) input [15:0]FPD_AXI_NOC4_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RLAST" *) input FPD_AXI_NOC4_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RREADY" *) output FPD_AXI_NOC4_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RRESP" *) input [1:0]FPD_AXI_NOC4_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 RVALID" *) input FPD_AXI_NOC4_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WDATA" *) output [127:0]FPD_AXI_NOC4_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WLAST" *) output FPD_AXI_NOC4_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WREADY" *) input FPD_AXI_NOC4_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WSTRB" *) output [15:0]FPD_AXI_NOC4_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WUSER" *) output [15:0]FPD_AXI_NOC4_wuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC4 WVALID" *) output FPD_AXI_NOC4_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC5, ADDR_WIDTH 64, ARUSER_WIDTH 16, AWUSER_WIDTH 16, BUSER_WIDTH 0, CATEGORY noc, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc5_clk, DATA_WIDTH 128, FREQ_HZ 933323975, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INDEX 5, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY ps_cci, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 16" *) output [63:0]FPD_AXI_NOC5_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARBURST" *) output [1:0]FPD_AXI_NOC5_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARCACHE" *) output [3:0]FPD_AXI_NOC5_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARID" *) output [15:0]FPD_AXI_NOC5_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARLEN" *) output [7:0]FPD_AXI_NOC5_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARLOCK" *) output FPD_AXI_NOC5_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARPROT" *) output [2:0]FPD_AXI_NOC5_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARQOS" *) output [3:0]FPD_AXI_NOC5_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARREADY" *) input FPD_AXI_NOC5_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARSIZE" *) output [2:0]FPD_AXI_NOC5_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARUSER" *) output [15:0]FPD_AXI_NOC5_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 ARVALID" *) output FPD_AXI_NOC5_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWADDR" *) output [63:0]FPD_AXI_NOC5_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWBURST" *) output [1:0]FPD_AXI_NOC5_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWCACHE" *) output [3:0]FPD_AXI_NOC5_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWID" *) output [15:0]FPD_AXI_NOC5_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWLEN" *) output [7:0]FPD_AXI_NOC5_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWLOCK" *) output FPD_AXI_NOC5_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWPROT" *) output [2:0]FPD_AXI_NOC5_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWQOS" *) output [3:0]FPD_AXI_NOC5_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWREADY" *) input FPD_AXI_NOC5_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWSIZE" *) output [2:0]FPD_AXI_NOC5_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWUSER" *) output [15:0]FPD_AXI_NOC5_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 AWVALID" *) output FPD_AXI_NOC5_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BID" *) input [15:0]FPD_AXI_NOC5_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BREADY" *) output FPD_AXI_NOC5_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BRESP" *) input [1:0]FPD_AXI_NOC5_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 BVALID" *) input FPD_AXI_NOC5_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RDATA" *) input [127:0]FPD_AXI_NOC5_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RID" *) input [15:0]FPD_AXI_NOC5_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RLAST" *) input FPD_AXI_NOC5_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RREADY" *) output FPD_AXI_NOC5_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RRESP" *) input [1:0]FPD_AXI_NOC5_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 RVALID" *) input FPD_AXI_NOC5_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WDATA" *) output [127:0]FPD_AXI_NOC5_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WLAST" *) output FPD_AXI_NOC5_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WREADY" *) input FPD_AXI_NOC5_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WSTRB" *) output [15:0]FPD_AXI_NOC5_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WUSER" *) output [15:0]FPD_AXI_NOC5_wuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC5 WVALID" *) output FPD_AXI_NOC5_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC6, ADDR_WIDTH 64, ARUSER_WIDTH 16, AWUSER_WIDTH 16, BUSER_WIDTH 0, CATEGORY noc, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc6_clk, DATA_WIDTH 128, FREQ_HZ 933323975, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INDEX 6, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY ps_cci, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 16" *) output [63:0]FPD_AXI_NOC6_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARBURST" *) output [1:0]FPD_AXI_NOC6_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARCACHE" *) output [3:0]FPD_AXI_NOC6_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARID" *) output [15:0]FPD_AXI_NOC6_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARLEN" *) output [7:0]FPD_AXI_NOC6_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARLOCK" *) output FPD_AXI_NOC6_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARPROT" *) output [2:0]FPD_AXI_NOC6_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARQOS" *) output [3:0]FPD_AXI_NOC6_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARREADY" *) input FPD_AXI_NOC6_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARSIZE" *) output [2:0]FPD_AXI_NOC6_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARUSER" *) output [15:0]FPD_AXI_NOC6_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 ARVALID" *) output FPD_AXI_NOC6_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWADDR" *) output [63:0]FPD_AXI_NOC6_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWBURST" *) output [1:0]FPD_AXI_NOC6_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWCACHE" *) output [3:0]FPD_AXI_NOC6_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWID" *) output [15:0]FPD_AXI_NOC6_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWLEN" *) output [7:0]FPD_AXI_NOC6_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWLOCK" *) output FPD_AXI_NOC6_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWPROT" *) output [2:0]FPD_AXI_NOC6_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWQOS" *) output [3:0]FPD_AXI_NOC6_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWREADY" *) input FPD_AXI_NOC6_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWSIZE" *) output [2:0]FPD_AXI_NOC6_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWUSER" *) output [15:0]FPD_AXI_NOC6_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 AWVALID" *) output FPD_AXI_NOC6_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BID" *) input [15:0]FPD_AXI_NOC6_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BREADY" *) output FPD_AXI_NOC6_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BRESP" *) input [1:0]FPD_AXI_NOC6_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 BVALID" *) input FPD_AXI_NOC6_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RDATA" *) input [127:0]FPD_AXI_NOC6_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RID" *) input [15:0]FPD_AXI_NOC6_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RLAST" *) input FPD_AXI_NOC6_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RREADY" *) output FPD_AXI_NOC6_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RRESP" *) input [1:0]FPD_AXI_NOC6_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 RVALID" *) input FPD_AXI_NOC6_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WDATA" *) output [127:0]FPD_AXI_NOC6_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WLAST" *) output FPD_AXI_NOC6_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WREADY" *) input FPD_AXI_NOC6_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WSTRB" *) output [15:0]FPD_AXI_NOC6_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WUSER" *) output [15:0]FPD_AXI_NOC6_wuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC6 WVALID" *) output FPD_AXI_NOC6_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FPD_AXI_NOC7, ADDR_WIDTH 64, ARUSER_WIDTH 16, AWUSER_WIDTH 16, BUSER_WIDTH 0, CATEGORY noc, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc7_clk, DATA_WIDTH 128, FREQ_HZ 933323975, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INDEX 7, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY ps_cci, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 16" *) output [63:0]FPD_AXI_NOC7_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARBURST" *) output [1:0]FPD_AXI_NOC7_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARCACHE" *) output [3:0]FPD_AXI_NOC7_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARID" *) output [15:0]FPD_AXI_NOC7_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARLEN" *) output [7:0]FPD_AXI_NOC7_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARLOCK" *) output FPD_AXI_NOC7_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARPROT" *) output [2:0]FPD_AXI_NOC7_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARQOS" *) output [3:0]FPD_AXI_NOC7_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARREADY" *) input FPD_AXI_NOC7_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARSIZE" *) output [2:0]FPD_AXI_NOC7_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARUSER" *) output [15:0]FPD_AXI_NOC7_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 ARVALID" *) output FPD_AXI_NOC7_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWADDR" *) output [63:0]FPD_AXI_NOC7_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWBURST" *) output [1:0]FPD_AXI_NOC7_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWCACHE" *) output [3:0]FPD_AXI_NOC7_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWID" *) output [15:0]FPD_AXI_NOC7_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWLEN" *) output [7:0]FPD_AXI_NOC7_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWLOCK" *) output FPD_AXI_NOC7_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWPROT" *) output [2:0]FPD_AXI_NOC7_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWQOS" *) output [3:0]FPD_AXI_NOC7_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWREADY" *) input FPD_AXI_NOC7_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWSIZE" *) output [2:0]FPD_AXI_NOC7_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWUSER" *) output [15:0]FPD_AXI_NOC7_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 AWVALID" *) output FPD_AXI_NOC7_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BID" *) input [15:0]FPD_AXI_NOC7_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BREADY" *) output FPD_AXI_NOC7_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BRESP" *) input [1:0]FPD_AXI_NOC7_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 BVALID" *) input FPD_AXI_NOC7_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RDATA" *) input [127:0]FPD_AXI_NOC7_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RID" *) input [15:0]FPD_AXI_NOC7_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RLAST" *) input FPD_AXI_NOC7_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RREADY" *) output FPD_AXI_NOC7_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RRESP" *) input [1:0]FPD_AXI_NOC7_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 RVALID" *) input FPD_AXI_NOC7_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WDATA" *) output [127:0]FPD_AXI_NOC7_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WLAST" *) output FPD_AXI_NOC7_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WREADY" *) input FPD_AXI_NOC7_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WSTRB" *) output [15:0]FPD_AXI_NOC7_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WUSER" *) output [15:0]FPD_AXI_NOC7_wuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 FPD_AXI_NOC7 WVALID" *) output FPD_AXI_NOC7_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME LPD_AXI_NOC0, ADDR_WIDTH 64, ARUSER_WIDTH 16, AWUSER_WIDTH 16, BUSER_WIDTH 0, CATEGORY noc, CLK_DOMAIN bd_7f7a_ps11_0_0_lpd_axi_noc0_clk, DATA_WIDTH 128, FREQ_HZ 874991272, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INDEX 0, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY ps_rpu, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_CHANNEL PS_RPU_TO_NOC_NMU, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) output [63:0]LPD_AXI_NOC0_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARBURST" *) output [1:0]LPD_AXI_NOC0_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARCACHE" *) output [3:0]LPD_AXI_NOC0_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARID" *) output [15:0]LPD_AXI_NOC0_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARLEN" *) output [7:0]LPD_AXI_NOC0_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARLOCK" *) output LPD_AXI_NOC0_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARPROT" *) output [2:0]LPD_AXI_NOC0_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARQOS" *) output [3:0]LPD_AXI_NOC0_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARREADY" *) input LPD_AXI_NOC0_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARSIZE" *) output [2:0]LPD_AXI_NOC0_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARUSER" *) output [15:0]LPD_AXI_NOC0_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 ARVALID" *) output LPD_AXI_NOC0_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWADDR" *) output [63:0]LPD_AXI_NOC0_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWBURST" *) output [1:0]LPD_AXI_NOC0_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWCACHE" *) output [3:0]LPD_AXI_NOC0_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWID" *) output [15:0]LPD_AXI_NOC0_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWLEN" *) output [7:0]LPD_AXI_NOC0_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWLOCK" *) output LPD_AXI_NOC0_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWPROT" *) output [2:0]LPD_AXI_NOC0_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWQOS" *) output [3:0]LPD_AXI_NOC0_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWREADY" *) input LPD_AXI_NOC0_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWSIZE" *) output [2:0]LPD_AXI_NOC0_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWUSER" *) output [15:0]LPD_AXI_NOC0_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 AWVALID" *) output LPD_AXI_NOC0_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BID" *) input [15:0]LPD_AXI_NOC0_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BREADY" *) output LPD_AXI_NOC0_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BRESP" *) input [1:0]LPD_AXI_NOC0_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 BVALID" *) input LPD_AXI_NOC0_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RDATA" *) input [127:0]LPD_AXI_NOC0_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RID" *) input [15:0]LPD_AXI_NOC0_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RLAST" *) input LPD_AXI_NOC0_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RREADY" *) output LPD_AXI_NOC0_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RRESP" *) input [1:0]LPD_AXI_NOC0_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 RVALID" *) input LPD_AXI_NOC0_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WDATA" *) output [127:0]LPD_AXI_NOC0_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WLAST" *) output LPD_AXI_NOC0_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WREADY" *) input LPD_AXI_NOC0_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WSTRB" *) output [15:0]LPD_AXI_NOC0_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 LPD_AXI_NOC0 WVALID" *) output LPD_AXI_NOC0_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME PMC_AXI_NOC0, ADDR_WIDTH 64, ARUSER_WIDTH 16, AWUSER_WIDTH 16, BUSER_WIDTH 16, CATEGORY noc, CLK_DOMAIN bd_7f7a_ps11_0_0_pmc_axi_noc0_clk, DATA_WIDTH 128, FREQ_HZ 460000000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 1, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INDEX 0, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY ps_pmc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_CHANNEL PS_PMC_TO_NOC_NMU, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 16, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 16" *) output [63:0]PMC_AXI_NOC0_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARBURST" *) output [1:0]PMC_AXI_NOC0_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARCACHE" *) output [3:0]PMC_AXI_NOC0_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARID" *) output [15:0]PMC_AXI_NOC0_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARLEN" *) output [7:0]PMC_AXI_NOC0_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARLOCK" *) output PMC_AXI_NOC0_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARPROT" *) output [2:0]PMC_AXI_NOC0_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARQOS" *) output [3:0]PMC_AXI_NOC0_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARREADY" *) input PMC_AXI_NOC0_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARREGION" *) output [3:0]PMC_AXI_NOC0_arregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARSIZE" *) output [2:0]PMC_AXI_NOC0_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARUSER" *) output [15:0]PMC_AXI_NOC0_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 ARVALID" *) output PMC_AXI_NOC0_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWADDR" *) output [63:0]PMC_AXI_NOC0_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWBURST" *) output [1:0]PMC_AXI_NOC0_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWCACHE" *) output [3:0]PMC_AXI_NOC0_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWID" *) output [15:0]PMC_AXI_NOC0_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWLEN" *) output [7:0]PMC_AXI_NOC0_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWLOCK" *) output PMC_AXI_NOC0_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWPROT" *) output [2:0]PMC_AXI_NOC0_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWQOS" *) output [3:0]PMC_AXI_NOC0_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWREADY" *) input PMC_AXI_NOC0_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWREGION" *) output [3:0]PMC_AXI_NOC0_awregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWSIZE" *) output [2:0]PMC_AXI_NOC0_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWUSER" *) output [15:0]PMC_AXI_NOC0_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 AWVALID" *) output PMC_AXI_NOC0_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BID" *) input [15:0]PMC_AXI_NOC0_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BREADY" *) output PMC_AXI_NOC0_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BRESP" *) input [1:0]PMC_AXI_NOC0_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BUSER" *) input [15:0]PMC_AXI_NOC0_buser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 BVALID" *) input PMC_AXI_NOC0_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RDATA" *) input [127:0]PMC_AXI_NOC0_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RID" *) input [15:0]PMC_AXI_NOC0_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RLAST" *) input PMC_AXI_NOC0_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RREADY" *) output PMC_AXI_NOC0_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RRESP" *) input [1:0]PMC_AXI_NOC0_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RUSER" *) input [15:0]PMC_AXI_NOC0_ruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 RVALID" *) input PMC_AXI_NOC0_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WDATA" *) output [127:0]PMC_AXI_NOC0_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WID" *) output [15:0]PMC_AXI_NOC0_wid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WLAST" *) output PMC_AXI_NOC0_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WREADY" *) input PMC_AXI_NOC0_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WSTRB" *) output [15:0]PMC_AXI_NOC0_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WUSER" *) output [15:0]PMC_AXI_NOC0_wuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 PMC_AXI_NOC0 WVALID" *) output PMC_AXI_NOC0_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FPD_AXI_NOC0_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FPD_AXI_NOC0_CLK, ASSOCIATED_BUSIF FPD_AXI_NOC0, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc0_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *) output fpd_axi_noc0_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FPD_AXI_NOC1_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FPD_AXI_NOC1_CLK, ASSOCIATED_BUSIF FPD_AXI_NOC1, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc1_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *) output fpd_axi_noc1_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FPD_AXI_NOC2_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FPD_AXI_NOC2_CLK, ASSOCIATED_BUSIF FPD_AXI_NOC2, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc2_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *) output fpd_axi_noc2_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FPD_AXI_NOC3_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FPD_AXI_NOC3_CLK, ASSOCIATED_BUSIF FPD_AXI_NOC3, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc3_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *) output fpd_axi_noc3_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FPD_AXI_NOC4_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FPD_AXI_NOC4_CLK, ASSOCIATED_BUSIF FPD_AXI_NOC4, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc4_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *) output fpd_axi_noc4_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FPD_AXI_NOC5_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FPD_AXI_NOC5_CLK, ASSOCIATED_BUSIF FPD_AXI_NOC5, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc5_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *) output fpd_axi_noc5_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FPD_AXI_NOC6_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FPD_AXI_NOC6_CLK, ASSOCIATED_BUSIF FPD_AXI_NOC6, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc6_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *) output fpd_axi_noc6_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.FPD_AXI_NOC7_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.FPD_AXI_NOC7_CLK, ASSOCIATED_BUSIF FPD_AXI_NOC7, CLK_DOMAIN bd_7f7a_ps11_0_0_fpd_axi_noc7_clk, FREQ_HZ 933323975, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL PS_CCI_TO_NOC_NMU" *) output fpd_axi_noc7_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.LPD_AXI_NOC0_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.LPD_AXI_NOC0_CLK, ASSOCIATED_BUSIF LPD_AXI_NOC0, CLK_DOMAIN bd_7f7a_ps11_0_0_lpd_axi_noc0_clk, FREQ_HZ 874991272, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL PS_RPU_TO_NOC_NMU" *) output lpd_axi_noc0_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PL0_REF_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PL0_REF_CLK, CLK_DOMAIN bd_7f7a_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output pl0_ref_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.PL0_RESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.PL0_RESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) output pl0_resetn;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PMC_AXI_NOC0_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PMC_AXI_NOC0_CLK, ASSOCIATED_BUSIF PMC_AXI_NOC0, CLK_DOMAIN bd_7f7a_ps11_0_0_pmc_axi_noc0_clk, FREQ_HZ 460000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0, PHYSICAL_CHANNEL PS_PMC_TO_NOC_NMU" *) output pmc_axi_noc0_clk;

  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC0_araddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC0_arburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC0_arcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC0_arid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC0_arlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_arlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC0_arprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC0_arqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_arready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC0_arsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC0_aruser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC0_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC0_awburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC0_awcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC0_awid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC0_awlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_awlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC0_awprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC0_awqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_awready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC0_awsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC0_awuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC0_bid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_bready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC0_bresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_bvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC0_rdata;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC0_rid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_rlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_rready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC0_rresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_rvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC0_wdata;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_wlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_wready;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC0_wstrb;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC0_wuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC0_wvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC1_araddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC1_arburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC1_arcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC1_arid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC1_arlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_arlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC1_arprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC1_arqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_arready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC1_arsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC1_aruser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC1_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC1_awburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC1_awcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC1_awid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC1_awlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_awlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC1_awprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC1_awqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_awready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC1_awsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC1_awuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC1_bid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_bready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC1_bresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_bvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC1_rdata;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC1_rid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_rlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_rready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC1_rresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_rvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC1_wdata;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_wlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_wready;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC1_wstrb;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC1_wuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC1_wvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC2_araddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC2_arburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC2_arcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC2_arid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC2_arlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_arlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC2_arprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC2_arqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_arready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC2_arsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC2_aruser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC2_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC2_awburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC2_awcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC2_awid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC2_awlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_awlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC2_awprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC2_awqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_awready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC2_awsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC2_awuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC2_bid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_bready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC2_bresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_bvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC2_rdata;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC2_rid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_rlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_rready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC2_rresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_rvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC2_wdata;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_wlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_wready;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC2_wstrb;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC2_wuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC2_wvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC3_araddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC3_arburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC3_arcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC3_arid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC3_arlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_arlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC3_arprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC3_arqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_arready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC3_arsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC3_aruser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC3_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC3_awburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC3_awcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC3_awid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC3_awlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_awlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC3_awprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC3_awqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_awready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC3_awsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC3_awuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC3_bid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_bready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC3_bresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_bvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC3_rdata;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC3_rid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_rlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_rready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC3_rresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_rvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC3_wdata;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_wlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_wready;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC3_wstrb;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC3_wuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC3_wvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC4_araddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC4_arburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC4_arcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC4_arid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC4_arlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_arlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC4_arprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC4_arqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_arready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC4_arsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC4_aruser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC4_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC4_awburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC4_awcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC4_awid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC4_awlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_awlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC4_awprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC4_awqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_awready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC4_awsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC4_awuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC4_bid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_bready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC4_bresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_bvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC4_rdata;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC4_rid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_rlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_rready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC4_rresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_rvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC4_wdata;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_wlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_wready;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC4_wstrb;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC4_wuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC4_wvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC5_araddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC5_arburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC5_arcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC5_arid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC5_arlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_arlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC5_arprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC5_arqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_arready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC5_arsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC5_aruser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC5_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC5_awburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC5_awcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC5_awid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC5_awlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_awlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC5_awprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC5_awqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_awready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC5_awsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC5_awuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC5_bid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_bready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC5_bresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_bvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC5_rdata;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC5_rid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_rlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_rready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC5_rresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_rvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC5_wdata;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_wlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_wready;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC5_wstrb;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC5_wuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC5_wvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC6_araddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC6_arburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC6_arcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC6_arid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC6_arlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_arlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC6_arprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC6_arqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_arready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC6_arsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC6_aruser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC6_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC6_awburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC6_awcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC6_awid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC6_awlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_awlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC6_awprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC6_awqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_awready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC6_awsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC6_awuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC6_bid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_bready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC6_bresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_bvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC6_rdata;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC6_rid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_rlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_rready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC6_rresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_rvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC6_wdata;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_wlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_wready;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC6_wstrb;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC6_wuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC6_wvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC7_araddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC7_arburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC7_arcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC7_arid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC7_arlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_arlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC7_arprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC7_arqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_arready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC7_arsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC7_aruser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]FPD_AXI_NOC7_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC7_awburst;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC7_awcache;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC7_awid;
  (* HARD_CONN = "true" *) wire [7:0]FPD_AXI_NOC7_awlen;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_awlock;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC7_awprot;
  (* HARD_CONN = "true" *) wire [3:0]FPD_AXI_NOC7_awqos;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_awready;
  (* HARD_CONN = "true" *) wire [2:0]FPD_AXI_NOC7_awsize;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC7_awuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC7_bid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_bready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC7_bresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_bvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC7_rdata;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC7_rid;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_rlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_rready;
  (* HARD_CONN = "true" *) wire [1:0]FPD_AXI_NOC7_rresp;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_rvalid;
  (* HARD_CONN = "true" *) wire [127:0]FPD_AXI_NOC7_wdata;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_wlast;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_wready;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC7_wstrb;
  (* HARD_CONN = "true" *) wire [15:0]FPD_AXI_NOC7_wuser;
  (* HARD_CONN = "true" *) wire FPD_AXI_NOC7_wvalid;
  (* HARD_CONN = "true" *) wire [63:0]LPD_AXI_NOC0_araddr;
  (* HARD_CONN = "true" *) wire [1:0]LPD_AXI_NOC0_arburst;
  (* HARD_CONN = "true" *) wire [3:0]LPD_AXI_NOC0_arcache;
  (* HARD_CONN = "true" *) wire [15:0]LPD_AXI_NOC0_arid;
  (* HARD_CONN = "true" *) wire [7:0]LPD_AXI_NOC0_arlen;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_arlock;
  (* HARD_CONN = "true" *) wire [2:0]LPD_AXI_NOC0_arprot;
  (* HARD_CONN = "true" *) wire [3:0]LPD_AXI_NOC0_arqos;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_arready;
  (* HARD_CONN = "true" *) wire [2:0]LPD_AXI_NOC0_arsize;
  (* HARD_CONN = "true" *) wire [15:0]LPD_AXI_NOC0_aruser;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]LPD_AXI_NOC0_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]LPD_AXI_NOC0_awburst;
  (* HARD_CONN = "true" *) wire [3:0]LPD_AXI_NOC0_awcache;
  (* HARD_CONN = "true" *) wire [15:0]LPD_AXI_NOC0_awid;
  (* HARD_CONN = "true" *) wire [7:0]LPD_AXI_NOC0_awlen;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_awlock;
  (* HARD_CONN = "true" *) wire [2:0]LPD_AXI_NOC0_awprot;
  (* HARD_CONN = "true" *) wire [3:0]LPD_AXI_NOC0_awqos;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_awready;
  (* HARD_CONN = "true" *) wire [2:0]LPD_AXI_NOC0_awsize;
  (* HARD_CONN = "true" *) wire [15:0]LPD_AXI_NOC0_awuser;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]LPD_AXI_NOC0_bid;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_bready;
  (* HARD_CONN = "true" *) wire [1:0]LPD_AXI_NOC0_bresp;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_bvalid;
  (* HARD_CONN = "true" *) wire [127:0]LPD_AXI_NOC0_rdata;
  (* HARD_CONN = "true" *) wire [15:0]LPD_AXI_NOC0_rid;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_rlast;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_rready;
  (* HARD_CONN = "true" *) wire [1:0]LPD_AXI_NOC0_rresp;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_rvalid;
  (* HARD_CONN = "true" *) wire [127:0]LPD_AXI_NOC0_wdata;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_wlast;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_wready;
  (* HARD_CONN = "true" *) wire [15:0]LPD_AXI_NOC0_wstrb;
  (* HARD_CONN = "true" *) wire LPD_AXI_NOC0_wvalid;
  (* HARD_CONN = "true" *) wire [63:0]PMC_AXI_NOC0_araddr;
  (* HARD_CONN = "true" *) wire [1:0]PMC_AXI_NOC0_arburst;
  (* HARD_CONN = "true" *) wire [3:0]PMC_AXI_NOC0_arcache;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_arid;
  (* HARD_CONN = "true" *) wire [7:0]PMC_AXI_NOC0_arlen;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_arlock;
  (* HARD_CONN = "true" *) wire [2:0]PMC_AXI_NOC0_arprot;
  (* HARD_CONN = "true" *) wire [3:0]PMC_AXI_NOC0_arqos;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_arready;
  (* HARD_CONN = "true" *) wire [3:0]PMC_AXI_NOC0_arregion;
  (* HARD_CONN = "true" *) wire [2:0]PMC_AXI_NOC0_arsize;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_aruser;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_arvalid;
  (* HARD_CONN = "true" *) wire [63:0]PMC_AXI_NOC0_awaddr;
  (* HARD_CONN = "true" *) wire [1:0]PMC_AXI_NOC0_awburst;
  (* HARD_CONN = "true" *) wire [3:0]PMC_AXI_NOC0_awcache;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_awid;
  (* HARD_CONN = "true" *) wire [7:0]PMC_AXI_NOC0_awlen;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_awlock;
  (* HARD_CONN = "true" *) wire [2:0]PMC_AXI_NOC0_awprot;
  (* HARD_CONN = "true" *) wire [3:0]PMC_AXI_NOC0_awqos;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_awready;
  (* HARD_CONN = "true" *) wire [3:0]PMC_AXI_NOC0_awregion;
  (* HARD_CONN = "true" *) wire [2:0]PMC_AXI_NOC0_awsize;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_awuser;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_awvalid;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_bid;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_bready;
  (* HARD_CONN = "true" *) wire [1:0]PMC_AXI_NOC0_bresp;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_buser;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_bvalid;
  (* HARD_CONN = "true" *) wire [127:0]PMC_AXI_NOC0_rdata;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_rid;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_rlast;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_rready;
  (* HARD_CONN = "true" *) wire [1:0]PMC_AXI_NOC0_rresp;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_ruser;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_rvalid;
  (* HARD_CONN = "true" *) wire [127:0]PMC_AXI_NOC0_wdata;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_wid;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_wlast;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_wready;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_wstrb;
  (* HARD_CONN = "true" *) wire [15:0]PMC_AXI_NOC0_wuser;
  (* HARD_CONN = "true" *) wire PMC_AXI_NOC0_wvalid;
  (* HARD_CONN = "true" *) wire fpd_axi_noc0_clk;
  (* HARD_CONN = "true" *) wire fpd_axi_noc1_clk;
  (* HARD_CONN = "true" *) wire fpd_axi_noc2_clk;
  (* HARD_CONN = "true" *) wire fpd_axi_noc3_clk;
  (* HARD_CONN = "true" *) wire fpd_axi_noc4_clk;
  (* HARD_CONN = "true" *) wire fpd_axi_noc5_clk;
  (* HARD_CONN = "true" *) wire fpd_axi_noc6_clk;
  (* HARD_CONN = "true" *) wire fpd_axi_noc7_clk;
  (* HARD_CONN = "true" *) wire lpd_axi_noc0_clk;
  wire [51:0]mmi_0_DC_AXI_ARADDR;
  wire [1:0]mmi_0_DC_AXI_ARBURST;
  wire [3:0]mmi_0_DC_AXI_ARCACHE;
  wire [11:0]mmi_0_DC_AXI_ARID;
  wire [7:0]mmi_0_DC_AXI_ARLEN;
  wire mmi_0_DC_AXI_ARLOCK;
  wire [2:0]mmi_0_DC_AXI_ARPROT;
  wire [3:0]mmi_0_DC_AXI_ARQOS;
  wire mmi_0_DC_AXI_ARREADY;
  wire [2:0]mmi_0_DC_AXI_ARSIZE;
  wire [15:0]mmi_0_DC_AXI_ARUSER;
  wire mmi_0_DC_AXI_ARVALID;
  wire [51:0]mmi_0_DC_AXI_AWADDR;
  wire [1:0]mmi_0_DC_AXI_AWBURST;
  wire [3:0]mmi_0_DC_AXI_AWCACHE;
  wire [11:0]mmi_0_DC_AXI_AWID;
  wire [7:0]mmi_0_DC_AXI_AWLEN;
  wire mmi_0_DC_AXI_AWLOCK;
  wire [2:0]mmi_0_DC_AXI_AWPROT;
  wire [3:0]mmi_0_DC_AXI_AWQOS;
  wire mmi_0_DC_AXI_AWREADY;
  wire [2:0]mmi_0_DC_AXI_AWSIZE;
  wire [15:0]mmi_0_DC_AXI_AWUSER;
  wire mmi_0_DC_AXI_AWVALID;
  wire [11:0]mmi_0_DC_AXI_BID;
  wire mmi_0_DC_AXI_BREADY;
  wire [1:0]mmi_0_DC_AXI_BRESP;
  wire mmi_0_DC_AXI_BUSER;
  wire mmi_0_DC_AXI_BVALID;
  wire [127:0]mmi_0_DC_AXI_RDATA;
  wire [11:0]mmi_0_DC_AXI_RID;
  wire mmi_0_DC_AXI_RLAST;
  wire mmi_0_DC_AXI_RREADY;
  wire [1:0]mmi_0_DC_AXI_RRESP;
  wire [1:0]mmi_0_DC_AXI_RUSER;
  wire mmi_0_DC_AXI_RVALID;
  wire [127:0]mmi_0_DC_AXI_WDATA;
  wire mmi_0_DC_AXI_WLAST;
  wire mmi_0_DC_AXI_WREADY;
  wire [15:0]mmi_0_DC_AXI_WSTRB;
  wire [1:0]mmi_0_DC_AXI_WUSER;
  wire mmi_0_DC_AXI_WVALID;
  wire [39:0]mmi_0_GPU_ACELITE_ARADDR;
  wire [1:0]mmi_0_GPU_ACELITE_ARBURST;
  wire [3:0]mmi_0_GPU_ACELITE_ARCACHE;
  wire [1:0]mmi_0_GPU_ACELITE_ARDOMAIN;
  wire [6:0]mmi_0_GPU_ACELITE_ARID;
  wire [7:0]mmi_0_GPU_ACELITE_ARLEN;
  wire mmi_0_GPU_ACELITE_ARLOCK;
  wire [2:0]mmi_0_GPU_ACELITE_ARPROT;
  wire [3:0]mmi_0_GPU_ACELITE_ARQOS;
  wire mmi_0_GPU_ACELITE_ARREADY;
  wire [2:0]mmi_0_GPU_ACELITE_ARSIZE;
  wire [3:0]mmi_0_GPU_ACELITE_ARSNOOP;
  wire [31:0]mmi_0_GPU_ACELITE_ARUSER;
  wire mmi_0_GPU_ACELITE_ARVALID;
  wire [39:0]mmi_0_GPU_ACELITE_AWADDR;
  wire [1:0]mmi_0_GPU_ACELITE_AWBURST;
  wire [3:0]mmi_0_GPU_ACELITE_AWCACHE;
  wire [1:0]mmi_0_GPU_ACELITE_AWDOMAIN;
  wire [5:0]mmi_0_GPU_ACELITE_AWID;
  wire [7:0]mmi_0_GPU_ACELITE_AWLEN;
  wire mmi_0_GPU_ACELITE_AWLOCK;
  wire [2:0]mmi_0_GPU_ACELITE_AWPROT;
  wire [3:0]mmi_0_GPU_ACELITE_AWQOS;
  wire mmi_0_GPU_ACELITE_AWREADY;
  wire [2:0]mmi_0_GPU_ACELITE_AWSIZE;
  wire [3:0]mmi_0_GPU_ACELITE_AWSNOOP;
  wire [31:0]mmi_0_GPU_ACELITE_AWUSER;
  wire mmi_0_GPU_ACELITE_AWVALID;
  wire [5:0]mmi_0_GPU_ACELITE_BID;
  wire mmi_0_GPU_ACELITE_BREADY;
  wire [1:0]mmi_0_GPU_ACELITE_BRESP;
  wire mmi_0_GPU_ACELITE_BVALID;
  wire [255:0]mmi_0_GPU_ACELITE_RDATA;
  wire [6:0]mmi_0_GPU_ACELITE_RID;
  wire mmi_0_GPU_ACELITE_RLAST;
  wire mmi_0_GPU_ACELITE_RREADY;
  wire [1:0]mmi_0_GPU_ACELITE_RRESP;
  wire mmi_0_GPU_ACELITE_RVALID;
  wire [255:0]mmi_0_GPU_ACELITE_WDATA;
  wire mmi_0_GPU_ACELITE_WLAST;
  wire mmi_0_GPU_ACELITE_WREADY;
  wire [31:0]mmi_0_GPU_ACELITE_WSTRB;
  wire mmi_0_GPU_ACELITE_WVALID;
  wire [51:0]mmi_0_PCIE_INBOUND_ARADDR;
  wire [1:0]mmi_0_PCIE_INBOUND_ARBURST;
  wire [3:0]mmi_0_PCIE_INBOUND_ARCACHE;
  wire [11:0]mmi_0_PCIE_INBOUND_ARID;
  wire [7:0]mmi_0_PCIE_INBOUND_ARLEN;
  wire mmi_0_PCIE_INBOUND_ARLOCK;
  wire [2:0]mmi_0_PCIE_INBOUND_ARPROT;
  wire [3:0]mmi_0_PCIE_INBOUND_ARQOS;
  wire mmi_0_PCIE_INBOUND_ARREADY;
  wire [2:0]mmi_0_PCIE_INBOUND_ARSIZE;
  wire [56:0]mmi_0_PCIE_INBOUND_ARUSER;
  wire mmi_0_PCIE_INBOUND_ARVALID;
  wire [51:0]mmi_0_PCIE_INBOUND_AWADDR;
  wire [1:0]mmi_0_PCIE_INBOUND_AWBURST;
  wire [3:0]mmi_0_PCIE_INBOUND_AWCACHE;
  wire [11:0]mmi_0_PCIE_INBOUND_AWID;
  wire [7:0]mmi_0_PCIE_INBOUND_AWLEN;
  wire mmi_0_PCIE_INBOUND_AWLOCK;
  wire [2:0]mmi_0_PCIE_INBOUND_AWPROT;
  wire [3:0]mmi_0_PCIE_INBOUND_AWQOS;
  wire mmi_0_PCIE_INBOUND_AWREADY;
  wire [2:0]mmi_0_PCIE_INBOUND_AWSIZE;
  wire [56:0]mmi_0_PCIE_INBOUND_AWUSER;
  wire mmi_0_PCIE_INBOUND_AWVALID;
  wire [11:0]mmi_0_PCIE_INBOUND_BID;
  wire mmi_0_PCIE_INBOUND_BREADY;
  wire [1:0]mmi_0_PCIE_INBOUND_BRESP;
  wire mmi_0_PCIE_INBOUND_BUSER;
  wire mmi_0_PCIE_INBOUND_BVALID;
  wire [255:0]mmi_0_PCIE_INBOUND_RDATA;
  wire [11:0]mmi_0_PCIE_INBOUND_RID;
  wire mmi_0_PCIE_INBOUND_RLAST;
  wire mmi_0_PCIE_INBOUND_RREADY;
  wire [1:0]mmi_0_PCIE_INBOUND_RRESP;
  wire [3:0]mmi_0_PCIE_INBOUND_RUSER;
  wire mmi_0_PCIE_INBOUND_RVALID;
  wire [255:0]mmi_0_PCIE_INBOUND_WDATA;
  wire mmi_0_PCIE_INBOUND_WLAST;
  wire mmi_0_PCIE_INBOUND_WREADY;
  wire [31:0]mmi_0_PCIE_INBOUND_WSTRB;
  wire [3:0]mmi_0_PCIE_INBOUND_WUSER;
  wire mmi_0_PCIE_INBOUND_WVALID;
  wire [51:0]mmi_0_USB_GEM_AXI_ARADDR;
  wire [1:0]mmi_0_USB_GEM_AXI_ARBURST;
  wire [3:0]mmi_0_USB_GEM_AXI_ARCACHE;
  wire [11:0]mmi_0_USB_GEM_AXI_ARID;
  wire [7:0]mmi_0_USB_GEM_AXI_ARLEN;
  wire mmi_0_USB_GEM_AXI_ARLOCK;
  wire [2:0]mmi_0_USB_GEM_AXI_ARPROT;
  wire [3:0]mmi_0_USB_GEM_AXI_ARQOS;
  wire mmi_0_USB_GEM_AXI_ARREADY;
  wire [2:0]mmi_0_USB_GEM_AXI_ARSIZE;
  wire [15:0]mmi_0_USB_GEM_AXI_ARUSER;
  wire mmi_0_USB_GEM_AXI_ARVALID;
  wire [51:0]mmi_0_USB_GEM_AXI_AWADDR;
  wire [1:0]mmi_0_USB_GEM_AXI_AWBURST;
  wire [3:0]mmi_0_USB_GEM_AXI_AWCACHE;
  wire [11:0]mmi_0_USB_GEM_AXI_AWID;
  wire [7:0]mmi_0_USB_GEM_AXI_AWLEN;
  wire mmi_0_USB_GEM_AXI_AWLOCK;
  wire [2:0]mmi_0_USB_GEM_AXI_AWPROT;
  wire [3:0]mmi_0_USB_GEM_AXI_AWQOS;
  wire mmi_0_USB_GEM_AXI_AWREADY;
  wire [2:0]mmi_0_USB_GEM_AXI_AWSIZE;
  wire [15:0]mmi_0_USB_GEM_AXI_AWUSER;
  wire mmi_0_USB_GEM_AXI_AWVALID;
  wire [11:0]mmi_0_USB_GEM_AXI_BID;
  wire mmi_0_USB_GEM_AXI_BREADY;
  wire [1:0]mmi_0_USB_GEM_AXI_BRESP;
  wire mmi_0_USB_GEM_AXI_BUSER;
  wire mmi_0_USB_GEM_AXI_BVALID;
  wire [127:0]mmi_0_USB_GEM_AXI_RDATA;
  wire [11:0]mmi_0_USB_GEM_AXI_RID;
  wire mmi_0_USB_GEM_AXI_RLAST;
  wire mmi_0_USB_GEM_AXI_RREADY;
  wire [1:0]mmi_0_USB_GEM_AXI_RRESP;
  wire [17:0]mmi_0_USB_GEM_AXI_RUSER;
  wire mmi_0_USB_GEM_AXI_RVALID;
  wire [127:0]mmi_0_USB_GEM_AXI_WDATA;
  wire mmi_0_USB_GEM_AXI_WLAST;
  wire mmi_0_USB_GEM_AXI_WREADY;
  wire [15:0]mmi_0_USB_GEM_AXI_WSTRB;
  wire [17:0]mmi_0_USB_GEM_AXI_WUSER;
  wire mmi_0_USB_GEM_AXI_WVALID;
  wire pl0_ref_clk;
  wire pl0_resetn;
  (* HARD_CONN = "true" *) wire pmc_axi_noc0_clk;
  wire [23:0]ps11_0_CFG_AXI_ARADDR;
  wire [1:0]ps11_0_CFG_AXI_ARBURST;
  wire [3:0]ps11_0_CFG_AXI_ARCACHE;
  wire [3:0]ps11_0_CFG_AXI_ARID;
  wire [3:0]ps11_0_CFG_AXI_ARLEN;
  wire [2:0]ps11_0_CFG_AXI_ARPROT;
  wire ps11_0_CFG_AXI_ARREADY;
  wire [2:0]ps11_0_CFG_AXI_ARSIZE;
  wire [9:0]ps11_0_CFG_AXI_ARUSER;
  wire ps11_0_CFG_AXI_ARVALID;
  wire [23:0]ps11_0_CFG_AXI_AWADDR;
  wire [1:0]ps11_0_CFG_AXI_AWBURST;
  wire [3:0]ps11_0_CFG_AXI_AWCACHE;
  wire [3:0]ps11_0_CFG_AXI_AWID;
  wire [3:0]ps11_0_CFG_AXI_AWLEN;
  wire [2:0]ps11_0_CFG_AXI_AWPROT;
  wire ps11_0_CFG_AXI_AWREADY;
  wire [2:0]ps11_0_CFG_AXI_AWSIZE;
  wire [9:0]ps11_0_CFG_AXI_AWUSER;
  wire ps11_0_CFG_AXI_AWVALID;
  wire [3:0]ps11_0_CFG_AXI_BID;
  wire ps11_0_CFG_AXI_BREADY;
  wire [1:0]ps11_0_CFG_AXI_BRESP;
  wire ps11_0_CFG_AXI_BVALID;
  wire [31:0]ps11_0_CFG_AXI_RDATA;
  wire [3:0]ps11_0_CFG_AXI_RID;
  wire ps11_0_CFG_AXI_RLAST;
  wire ps11_0_CFG_AXI_RREADY;
  wire [1:0]ps11_0_CFG_AXI_RRESP;
  wire [3:0]ps11_0_CFG_AXI_RUSER;
  wire ps11_0_CFG_AXI_RVALID;
  wire [31:0]ps11_0_CFG_AXI_WDATA;
  wire ps11_0_CFG_AXI_WLAST;
  wire ps11_0_CFG_AXI_WREADY;
  wire [3:0]ps11_0_CFG_AXI_WSTRB;
  wire [3:0]ps11_0_CFG_AXI_WUSER;
  wire ps11_0_CFG_AXI_WVALID;
  wire ps11_0_IF_PS_MMI_fpd_init_vccaux_lvlsh_b;
  wire ps11_0_IF_PS_MMI_fpd_mmi_por_n;
  wire ps11_0_IF_PS_MMI_gt_ps_hsdp_rxoutclk;
  wire ps11_0_IF_PS_MMI_gt_ps_hsdp_txoutclk;
  wire ps11_0_IF_PS_MMI_hsdp_perst_n;
  wire [6:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_araddrchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arctlchk0;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arctlchk1;
  wire [1:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_aridchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arlenchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arreadychk;
  wire [1:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_aruserchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arvalidchk;
  wire [6:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awaddrchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awctlchk0;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awctlchk1;
  wire [1:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awidchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awlenchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awreadychk;
  wire [1:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awuserchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awvalidchk;
  wire [1:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_bidchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_breadychk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_brespchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_buserchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_bvalidchk;
  wire [15:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rdatachk;
  wire [1:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_ridchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rlastchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rreadychk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rrespchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_ruserchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rvalidchk;
  wire [15:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wdatachk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wlastchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wreadychk;
  wire [1:0]ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wstrbchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wuserchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wvalidchk;
  wire [4:0]ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_araddrchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arctlchk0;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arctlchk1;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arctlchk2;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_aridchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arlenchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arreadychk;
  wire [3:0]ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_aruserchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arvalidchk;
  wire [4:0]ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awaddrchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awakeup;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awakeupchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awctlchk0;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awctlchk1;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awctlchk2;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awidchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awlenchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awreadychk;
  wire [3:0]ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awuserchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awvalidchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_bidchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_breadychk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_brespchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_bvalidchk;
  wire [31:0]ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rdatachk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_ridchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rlastchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rreadychk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rrespchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rvalidchk;
  wire [31:0]ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wdatachk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wlastchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wreadychk;
  wire [3:0]ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wstrbchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wvalidchk;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_corr_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_dc_cor_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_dc_misc_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_dp_misc_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_gem_cor_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_gem_misc_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_gpu_cor_event;
  wire [9:0]ps11_0_IF_PS_MMI_if_mmi_ps_isr_gpu_misc_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_hdcp_misc_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_misc_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie0_cor_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie0_misc_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie1_cor_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie1_misc_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_udh_cor_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_udh_misc_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_uncorr_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_usbdrd_misc_event;
  wire ps11_0_IF_PS_MMI_if_mmi_ps_isr_usbphy_misc_event;
  wire ps11_0_IF_PS_MMI_if_pl_gtyp_fti64_dmonfiforeset;
  wire [63:0]ps11_0_IF_PS_MMI_if_pl_gtyp_fti64_dmonitorout;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_phyready;
  wire [1:0]ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_powerdown;
  wire [31:0]ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxdata;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxdatavalid;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxgearboxslip;
  wire [1:0]ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxheader;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxheadervalid;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxpcsreset;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxpolarity;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxresetdone;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxtermination;
  wire [31:0]ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txdata;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txdeemph;
  wire [1:0]ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txheader;
  wire [6:0]ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txmaincursor;
  wire [2:0]ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txmargin;
  wire [4:0]ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txpostcursor;
  wire [4:0]ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txprecursor;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txresetdone;
  wire [6:0]ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txsequence;
  wire ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txswing;
  wire ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_fabricen;
  wire ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_holdstate;
  wire ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_initstate;
  wire [5:0]ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr;
  wire [5:0]ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone;
  wire [5:0]ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass;
  wire ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_other_scanclr;
  wire ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone;
  wire ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass;
  wire ps11_0_IF_PS_MMI_lpd_mmi_switch_timeout_cnt;
  wire ps11_0_IF_PS_MMI_mmi_ps_mdc;
  wire ps11_0_IF_PS_MMI_mmi_ps_mdio_en;
  wire ps11_0_IF_PS_MMI_mmi_ps_mdio_out;
  wire [11:0]ps11_0_IF_PS_MMI_mmi_rclk_0;
  wire ps11_0_IF_PS_MMI_pcie0_perst_n;
  wire ps11_0_IF_PS_MMI_pcie1_perst_n;
  wire ps11_0_IF_PS_MMI_ps_gem_tsu_rstn;
  wire ps11_0_IF_PS_MMI_ps_gt_hsdp_pipeclk;
  wire ps11_0_IF_PS_MMI_ps_gt_hsdp_rxusrclk;
  wire ps11_0_IF_PS_MMI_ps_mmi_dbg_raw_rst_n;
  wire ps11_0_IF_PS_MMI_ps_mmi_dc_t10mode_clk;
  wire ps11_0_IF_PS_MMI_ps_mmi_dc_t10mode_i2s_clk;
  wire [93:0]ps11_0_IF_PS_MMI_ps_mmi_ext_tsu_timer;
  wire ps11_0_IF_PS_MMI_ps_mmi_mdio_in;
  wire ps11_0_IF_PS_MMI_ps_mmi_mio_dp_sink_hpd_i;
  wire ps11_0_IF_PS_MMI_ps_mmi_stc_cnt_load;
  wire [1:0]ps11_0_IF_PS_MMI_pspl_mmi_gem_tsu_inc_ctrl;
  wire [51:0]ps11_0_PCIE_OUTBOUND_ARADDR;
  wire [1:0]ps11_0_PCIE_OUTBOUND_ARBURST;
  wire [3:0]ps11_0_PCIE_OUTBOUND_ARCACHE;
  wire [11:0]ps11_0_PCIE_OUTBOUND_ARID;
  wire [7:0]ps11_0_PCIE_OUTBOUND_ARLEN;
  wire ps11_0_PCIE_OUTBOUND_ARLOCK;
  wire [2:0]ps11_0_PCIE_OUTBOUND_ARPROT;
  wire [3:0]ps11_0_PCIE_OUTBOUND_ARQOS;
  wire ps11_0_PCIE_OUTBOUND_ARREADY;
  wire [2:0]ps11_0_PCIE_OUTBOUND_ARSIZE;
  wire [31:0]ps11_0_PCIE_OUTBOUND_ARUSER;
  wire ps11_0_PCIE_OUTBOUND_ARVALID;
  wire [51:0]ps11_0_PCIE_OUTBOUND_AWADDR;
  wire [1:0]ps11_0_PCIE_OUTBOUND_AWBURST;
  wire [3:0]ps11_0_PCIE_OUTBOUND_AWCACHE;
  wire [11:0]ps11_0_PCIE_OUTBOUND_AWID;
  wire [7:0]ps11_0_PCIE_OUTBOUND_AWLEN;
  wire ps11_0_PCIE_OUTBOUND_AWLOCK;
  wire [2:0]ps11_0_PCIE_OUTBOUND_AWPROT;
  wire [3:0]ps11_0_PCIE_OUTBOUND_AWQOS;
  wire ps11_0_PCIE_OUTBOUND_AWREADY;
  wire [2:0]ps11_0_PCIE_OUTBOUND_AWSIZE;
  wire [31:0]ps11_0_PCIE_OUTBOUND_AWUSER;
  wire ps11_0_PCIE_OUTBOUND_AWVALID;
  wire [11:0]ps11_0_PCIE_OUTBOUND_BID;
  wire ps11_0_PCIE_OUTBOUND_BREADY;
  wire [1:0]ps11_0_PCIE_OUTBOUND_BRESP;
  wire ps11_0_PCIE_OUTBOUND_BUSER;
  wire ps11_0_PCIE_OUTBOUND_BVALID;
  wire [255:0]ps11_0_PCIE_OUTBOUND_RDATA;
  wire [11:0]ps11_0_PCIE_OUTBOUND_RID;
  wire ps11_0_PCIE_OUTBOUND_RLAST;
  wire ps11_0_PCIE_OUTBOUND_RREADY;
  wire [1:0]ps11_0_PCIE_OUTBOUND_RRESP;
  wire [33:0]ps11_0_PCIE_OUTBOUND_RUSER;
  wire ps11_0_PCIE_OUTBOUND_RVALID;
  wire [255:0]ps11_0_PCIE_OUTBOUND_WDATA;
  wire ps11_0_PCIE_OUTBOUND_WLAST;
  wire ps11_0_PCIE_OUTBOUND_WREADY;
  wire [31:0]ps11_0_PCIE_OUTBOUND_WSTRB;
  wire [33:0]ps11_0_PCIE_OUTBOUND_WUSER;
  wire ps11_0_PCIE_OUTBOUND_WVALID;
  wire ps11_0_fpx_mmi_topsw_clk;
  wire ps11_0_pl_ps_mmi_irq0;
  wire ps11_0_pl_ps_mmi_irq1;
  wire ps11_0_ps_axi_cfg_clk;
  wire ps11_0_ps_mmi_ref_clk;
  wire ps11_0_ps_mmi_stc_100mhz_clk;
  wire ps11_0_ps_mmi_sysmon_clk;
  wire ps11_0_ps_tsu_clk;
  wire ps11_0_pspl_mmi_aux_ref_clk;
  wire ps11_0_pspl_mmi_gt_fti_dmonitor_clk;

  bd_7f7a_mmi_0_0 mmi_0
       (.fpd_init_vccaux_lvlsh_b(ps11_0_IF_PS_MMI_fpd_init_vccaux_lvlsh_b),
        .fpd_mmi_por_n(ps11_0_IF_PS_MMI_fpd_mmi_por_n),
        .fpx_mmi_topsw_clk(ps11_0_fpx_mmi_topsw_clk),
        .gt_ps_hsdp_rxoutclk(ps11_0_IF_PS_MMI_gt_ps_hsdp_rxoutclk),
        .gt_ps_hsdp_txoutclk(ps11_0_IF_PS_MMI_gt_ps_hsdp_txoutclk),
        .hsdp_perst_n(ps11_0_IF_PS_MMI_hsdp_perst_n),
        .if_mmi_ps_dc_axi_araddr(mmi_0_DC_AXI_ARADDR),
        .if_mmi_ps_dc_axi_araddrchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_araddrchk),
        .if_mmi_ps_dc_axi_arburst(mmi_0_DC_AXI_ARBURST),
        .if_mmi_ps_dc_axi_arcache(mmi_0_DC_AXI_ARCACHE),
        .if_mmi_ps_dc_axi_arctlchk0(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arctlchk0),
        .if_mmi_ps_dc_axi_arctlchk1(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arctlchk1),
        .if_mmi_ps_dc_axi_arid(mmi_0_DC_AXI_ARID),
        .if_mmi_ps_dc_axi_aridchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_aridchk),
        .if_mmi_ps_dc_axi_arlen(mmi_0_DC_AXI_ARLEN),
        .if_mmi_ps_dc_axi_arlenchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arlenchk),
        .if_mmi_ps_dc_axi_arlock(mmi_0_DC_AXI_ARLOCK),
        .if_mmi_ps_dc_axi_arprot(mmi_0_DC_AXI_ARPROT),
        .if_mmi_ps_dc_axi_arqos(mmi_0_DC_AXI_ARQOS),
        .if_mmi_ps_dc_axi_arready(mmi_0_DC_AXI_ARREADY),
        .if_mmi_ps_dc_axi_arreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arreadychk),
        .if_mmi_ps_dc_axi_arsize(mmi_0_DC_AXI_ARSIZE),
        .if_mmi_ps_dc_axi_aruser(mmi_0_DC_AXI_ARUSER),
        .if_mmi_ps_dc_axi_aruserchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_aruserchk),
        .if_mmi_ps_dc_axi_arvalid(mmi_0_DC_AXI_ARVALID),
        .if_mmi_ps_dc_axi_arvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arvalidchk),
        .if_mmi_ps_dc_axi_awaddr(mmi_0_DC_AXI_AWADDR),
        .if_mmi_ps_dc_axi_awaddrchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awaddrchk),
        .if_mmi_ps_dc_axi_awburst(mmi_0_DC_AXI_AWBURST),
        .if_mmi_ps_dc_axi_awcache(mmi_0_DC_AXI_AWCACHE),
        .if_mmi_ps_dc_axi_awctlchk0(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awctlchk0),
        .if_mmi_ps_dc_axi_awctlchk1(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awctlchk1),
        .if_mmi_ps_dc_axi_awid(mmi_0_DC_AXI_AWID),
        .if_mmi_ps_dc_axi_awidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awidchk),
        .if_mmi_ps_dc_axi_awlen(mmi_0_DC_AXI_AWLEN),
        .if_mmi_ps_dc_axi_awlenchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awlenchk),
        .if_mmi_ps_dc_axi_awlock(mmi_0_DC_AXI_AWLOCK),
        .if_mmi_ps_dc_axi_awprot(mmi_0_DC_AXI_AWPROT),
        .if_mmi_ps_dc_axi_awqos(mmi_0_DC_AXI_AWQOS),
        .if_mmi_ps_dc_axi_awready(mmi_0_DC_AXI_AWREADY),
        .if_mmi_ps_dc_axi_awreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awreadychk),
        .if_mmi_ps_dc_axi_awsize(mmi_0_DC_AXI_AWSIZE),
        .if_mmi_ps_dc_axi_awuser(mmi_0_DC_AXI_AWUSER),
        .if_mmi_ps_dc_axi_awuserchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awuserchk),
        .if_mmi_ps_dc_axi_awvalid(mmi_0_DC_AXI_AWVALID),
        .if_mmi_ps_dc_axi_awvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awvalidchk),
        .if_mmi_ps_dc_axi_bid(mmi_0_DC_AXI_BID),
        .if_mmi_ps_dc_axi_bidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_bidchk),
        .if_mmi_ps_dc_axi_bready(mmi_0_DC_AXI_BREADY),
        .if_mmi_ps_dc_axi_breadychk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_breadychk),
        .if_mmi_ps_dc_axi_bresp(mmi_0_DC_AXI_BRESP),
        .if_mmi_ps_dc_axi_brespchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_brespchk),
        .if_mmi_ps_dc_axi_buser(mmi_0_DC_AXI_BUSER),
        .if_mmi_ps_dc_axi_buserchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_buserchk),
        .if_mmi_ps_dc_axi_bvalid(mmi_0_DC_AXI_BVALID),
        .if_mmi_ps_dc_axi_bvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_bvalidchk),
        .if_mmi_ps_dc_axi_rdata(mmi_0_DC_AXI_RDATA),
        .if_mmi_ps_dc_axi_rdatachk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rdatachk),
        .if_mmi_ps_dc_axi_rid(mmi_0_DC_AXI_RID),
        .if_mmi_ps_dc_axi_ridchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_ridchk),
        .if_mmi_ps_dc_axi_rlast(mmi_0_DC_AXI_RLAST),
        .if_mmi_ps_dc_axi_rlastchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rlastchk),
        .if_mmi_ps_dc_axi_rready(mmi_0_DC_AXI_RREADY),
        .if_mmi_ps_dc_axi_rreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rreadychk),
        .if_mmi_ps_dc_axi_rresp(mmi_0_DC_AXI_RRESP),
        .if_mmi_ps_dc_axi_rrespchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rrespchk),
        .if_mmi_ps_dc_axi_ruser(mmi_0_DC_AXI_RUSER),
        .if_mmi_ps_dc_axi_ruserchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_ruserchk),
        .if_mmi_ps_dc_axi_rvalid(mmi_0_DC_AXI_RVALID),
        .if_mmi_ps_dc_axi_rvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rvalidchk),
        .if_mmi_ps_dc_axi_wdata(mmi_0_DC_AXI_WDATA),
        .if_mmi_ps_dc_axi_wdatachk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wdatachk),
        .if_mmi_ps_dc_axi_wlast(mmi_0_DC_AXI_WLAST),
        .if_mmi_ps_dc_axi_wlastchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wlastchk),
        .if_mmi_ps_dc_axi_wready(mmi_0_DC_AXI_WREADY),
        .if_mmi_ps_dc_axi_wreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wreadychk),
        .if_mmi_ps_dc_axi_wstrb(mmi_0_DC_AXI_WSTRB),
        .if_mmi_ps_dc_axi_wstrbchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wstrbchk),
        .if_mmi_ps_dc_axi_wuser(mmi_0_DC_AXI_WUSER),
        .if_mmi_ps_dc_axi_wuserchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wuserchk),
        .if_mmi_ps_dc_axi_wvalid(mmi_0_DC_AXI_WVALID),
        .if_mmi_ps_dc_axi_wvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wvalidchk),
        .if_mmi_ps_gpu_acelite_araddr(mmi_0_GPU_ACELITE_ARADDR),
        .if_mmi_ps_gpu_acelite_araddrchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_araddrchk),
        .if_mmi_ps_gpu_acelite_arburst(mmi_0_GPU_ACELITE_ARBURST),
        .if_mmi_ps_gpu_acelite_arcache(mmi_0_GPU_ACELITE_ARCACHE),
        .if_mmi_ps_gpu_acelite_arctlchk0(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arctlchk0),
        .if_mmi_ps_gpu_acelite_arctlchk1(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arctlchk1),
        .if_mmi_ps_gpu_acelite_arctlchk2(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arctlchk2),
        .if_mmi_ps_gpu_acelite_ardomain(mmi_0_GPU_ACELITE_ARDOMAIN),
        .if_mmi_ps_gpu_acelite_arid(mmi_0_GPU_ACELITE_ARID),
        .if_mmi_ps_gpu_acelite_aridchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_aridchk),
        .if_mmi_ps_gpu_acelite_arlen(mmi_0_GPU_ACELITE_ARLEN),
        .if_mmi_ps_gpu_acelite_arlenchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arlenchk),
        .if_mmi_ps_gpu_acelite_arlock(mmi_0_GPU_ACELITE_ARLOCK),
        .if_mmi_ps_gpu_acelite_arprot(mmi_0_GPU_ACELITE_ARPROT),
        .if_mmi_ps_gpu_acelite_arqos(mmi_0_GPU_ACELITE_ARQOS),
        .if_mmi_ps_gpu_acelite_arready(mmi_0_GPU_ACELITE_ARREADY),
        .if_mmi_ps_gpu_acelite_arreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arreadychk),
        .if_mmi_ps_gpu_acelite_arsize(mmi_0_GPU_ACELITE_ARSIZE),
        .if_mmi_ps_gpu_acelite_arsnoop(mmi_0_GPU_ACELITE_ARSNOOP),
        .if_mmi_ps_gpu_acelite_aruser(mmi_0_GPU_ACELITE_ARUSER),
        .if_mmi_ps_gpu_acelite_aruserchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_aruserchk),
        .if_mmi_ps_gpu_acelite_arvalid(mmi_0_GPU_ACELITE_ARVALID),
        .if_mmi_ps_gpu_acelite_arvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arvalidchk),
        .if_mmi_ps_gpu_acelite_awaddr(mmi_0_GPU_ACELITE_AWADDR),
        .if_mmi_ps_gpu_acelite_awaddrchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awaddrchk),
        .if_mmi_ps_gpu_acelite_awakeup(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awakeup),
        .if_mmi_ps_gpu_acelite_awakeupchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awakeupchk),
        .if_mmi_ps_gpu_acelite_awburst(mmi_0_GPU_ACELITE_AWBURST),
        .if_mmi_ps_gpu_acelite_awcache(mmi_0_GPU_ACELITE_AWCACHE),
        .if_mmi_ps_gpu_acelite_awctlchk0(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awctlchk0),
        .if_mmi_ps_gpu_acelite_awctlchk1(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awctlchk1),
        .if_mmi_ps_gpu_acelite_awctlchk2(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awctlchk2),
        .if_mmi_ps_gpu_acelite_awdomain(mmi_0_GPU_ACELITE_AWDOMAIN),
        .if_mmi_ps_gpu_acelite_awid(mmi_0_GPU_ACELITE_AWID),
        .if_mmi_ps_gpu_acelite_awidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awidchk),
        .if_mmi_ps_gpu_acelite_awlen(mmi_0_GPU_ACELITE_AWLEN),
        .if_mmi_ps_gpu_acelite_awlenchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awlenchk),
        .if_mmi_ps_gpu_acelite_awlock(mmi_0_GPU_ACELITE_AWLOCK),
        .if_mmi_ps_gpu_acelite_awprot(mmi_0_GPU_ACELITE_AWPROT),
        .if_mmi_ps_gpu_acelite_awqos(mmi_0_GPU_ACELITE_AWQOS),
        .if_mmi_ps_gpu_acelite_awready(mmi_0_GPU_ACELITE_AWREADY),
        .if_mmi_ps_gpu_acelite_awreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awreadychk),
        .if_mmi_ps_gpu_acelite_awsize(mmi_0_GPU_ACELITE_AWSIZE),
        .if_mmi_ps_gpu_acelite_awsnoop(mmi_0_GPU_ACELITE_AWSNOOP),
        .if_mmi_ps_gpu_acelite_awuser(mmi_0_GPU_ACELITE_AWUSER),
        .if_mmi_ps_gpu_acelite_awuserchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awuserchk),
        .if_mmi_ps_gpu_acelite_awvalid(mmi_0_GPU_ACELITE_AWVALID),
        .if_mmi_ps_gpu_acelite_awvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awvalidchk),
        .if_mmi_ps_gpu_acelite_bid(mmi_0_GPU_ACELITE_BID),
        .if_mmi_ps_gpu_acelite_bidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_bidchk),
        .if_mmi_ps_gpu_acelite_bready(mmi_0_GPU_ACELITE_BREADY),
        .if_mmi_ps_gpu_acelite_breadychk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_breadychk),
        .if_mmi_ps_gpu_acelite_bresp(mmi_0_GPU_ACELITE_BRESP),
        .if_mmi_ps_gpu_acelite_brespchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_brespchk),
        .if_mmi_ps_gpu_acelite_bvalid(mmi_0_GPU_ACELITE_BVALID),
        .if_mmi_ps_gpu_acelite_bvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_bvalidchk),
        .if_mmi_ps_gpu_acelite_rdata(mmi_0_GPU_ACELITE_RDATA),
        .if_mmi_ps_gpu_acelite_rdatachk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rdatachk),
        .if_mmi_ps_gpu_acelite_rid(mmi_0_GPU_ACELITE_RID),
        .if_mmi_ps_gpu_acelite_ridchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_ridchk),
        .if_mmi_ps_gpu_acelite_rlast(mmi_0_GPU_ACELITE_RLAST),
        .if_mmi_ps_gpu_acelite_rlastchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rlastchk),
        .if_mmi_ps_gpu_acelite_rready(mmi_0_GPU_ACELITE_RREADY),
        .if_mmi_ps_gpu_acelite_rreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rreadychk),
        .if_mmi_ps_gpu_acelite_rresp(mmi_0_GPU_ACELITE_RRESP),
        .if_mmi_ps_gpu_acelite_rrespchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rrespchk),
        .if_mmi_ps_gpu_acelite_rvalid(mmi_0_GPU_ACELITE_RVALID),
        .if_mmi_ps_gpu_acelite_rvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rvalidchk),
        .if_mmi_ps_gpu_acelite_wdata(mmi_0_GPU_ACELITE_WDATA),
        .if_mmi_ps_gpu_acelite_wdatachk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wdatachk),
        .if_mmi_ps_gpu_acelite_wlast(mmi_0_GPU_ACELITE_WLAST),
        .if_mmi_ps_gpu_acelite_wlastchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wlastchk),
        .if_mmi_ps_gpu_acelite_wready(mmi_0_GPU_ACELITE_WREADY),
        .if_mmi_ps_gpu_acelite_wreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wreadychk),
        .if_mmi_ps_gpu_acelite_wstrb(mmi_0_GPU_ACELITE_WSTRB),
        .if_mmi_ps_gpu_acelite_wstrbchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wstrbchk),
        .if_mmi_ps_gpu_acelite_wvalid(mmi_0_GPU_ACELITE_WVALID),
        .if_mmi_ps_gpu_acelite_wvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wvalidchk),
        .if_mmi_ps_isr_corr_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_corr_event),
        .if_mmi_ps_isr_dc_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_dc_cor_event),
        .if_mmi_ps_isr_dc_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_dc_misc_event),
        .if_mmi_ps_isr_dp_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_dp_misc_event),
        .if_mmi_ps_isr_gem_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_gem_cor_event),
        .if_mmi_ps_isr_gem_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_gem_misc_event),
        .if_mmi_ps_isr_gpu_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_gpu_cor_event),
        .if_mmi_ps_isr_gpu_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_gpu_misc_event),
        .if_mmi_ps_isr_hdcp_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_hdcp_misc_event),
        .if_mmi_ps_isr_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_misc_event),
        .if_mmi_ps_isr_pcie0_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie0_cor_event),
        .if_mmi_ps_isr_pcie0_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie0_misc_event),
        .if_mmi_ps_isr_pcie1_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie1_cor_event),
        .if_mmi_ps_isr_pcie1_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie1_misc_event),
        .if_mmi_ps_isr_udh_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_udh_cor_event),
        .if_mmi_ps_isr_udh_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_udh_misc_event),
        .if_mmi_ps_isr_uncorr_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_uncorr_event),
        .if_mmi_ps_isr_usbdrd_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_usbdrd_misc_event),
        .if_mmi_ps_isr_usbphy_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_usbphy_misc_event),
        .if_mmi_ps_merged_axi_araddr(mmi_0_USB_GEM_AXI_ARADDR),
        .if_mmi_ps_merged_axi_arburst(mmi_0_USB_GEM_AXI_ARBURST),
        .if_mmi_ps_merged_axi_arcache(mmi_0_USB_GEM_AXI_ARCACHE),
        .if_mmi_ps_merged_axi_arid(mmi_0_USB_GEM_AXI_ARID),
        .if_mmi_ps_merged_axi_arlen(mmi_0_USB_GEM_AXI_ARLEN),
        .if_mmi_ps_merged_axi_arlock(mmi_0_USB_GEM_AXI_ARLOCK),
        .if_mmi_ps_merged_axi_arprot(mmi_0_USB_GEM_AXI_ARPROT),
        .if_mmi_ps_merged_axi_arqos(mmi_0_USB_GEM_AXI_ARQOS),
        .if_mmi_ps_merged_axi_arready(mmi_0_USB_GEM_AXI_ARREADY),
        .if_mmi_ps_merged_axi_arsize(mmi_0_USB_GEM_AXI_ARSIZE),
        .if_mmi_ps_merged_axi_aruser(mmi_0_USB_GEM_AXI_ARUSER),
        .if_mmi_ps_merged_axi_arvalid(mmi_0_USB_GEM_AXI_ARVALID),
        .if_mmi_ps_merged_axi_awaddr(mmi_0_USB_GEM_AXI_AWADDR),
        .if_mmi_ps_merged_axi_awburst(mmi_0_USB_GEM_AXI_AWBURST),
        .if_mmi_ps_merged_axi_awcache(mmi_0_USB_GEM_AXI_AWCACHE),
        .if_mmi_ps_merged_axi_awid(mmi_0_USB_GEM_AXI_AWID),
        .if_mmi_ps_merged_axi_awlen(mmi_0_USB_GEM_AXI_AWLEN),
        .if_mmi_ps_merged_axi_awlock(mmi_0_USB_GEM_AXI_AWLOCK),
        .if_mmi_ps_merged_axi_awprot(mmi_0_USB_GEM_AXI_AWPROT),
        .if_mmi_ps_merged_axi_awqos(mmi_0_USB_GEM_AXI_AWQOS),
        .if_mmi_ps_merged_axi_awready(mmi_0_USB_GEM_AXI_AWREADY),
        .if_mmi_ps_merged_axi_awsize(mmi_0_USB_GEM_AXI_AWSIZE),
        .if_mmi_ps_merged_axi_awuser(mmi_0_USB_GEM_AXI_AWUSER),
        .if_mmi_ps_merged_axi_awvalid(mmi_0_USB_GEM_AXI_AWVALID),
        .if_mmi_ps_merged_axi_bid(mmi_0_USB_GEM_AXI_BID),
        .if_mmi_ps_merged_axi_bready(mmi_0_USB_GEM_AXI_BREADY),
        .if_mmi_ps_merged_axi_bresp(mmi_0_USB_GEM_AXI_BRESP),
        .if_mmi_ps_merged_axi_buser(mmi_0_USB_GEM_AXI_BUSER),
        .if_mmi_ps_merged_axi_bvalid(mmi_0_USB_GEM_AXI_BVALID),
        .if_mmi_ps_merged_axi_rdata(mmi_0_USB_GEM_AXI_RDATA),
        .if_mmi_ps_merged_axi_rid(mmi_0_USB_GEM_AXI_RID),
        .if_mmi_ps_merged_axi_rlast(mmi_0_USB_GEM_AXI_RLAST),
        .if_mmi_ps_merged_axi_rready(mmi_0_USB_GEM_AXI_RREADY),
        .if_mmi_ps_merged_axi_rresp(mmi_0_USB_GEM_AXI_RRESP),
        .if_mmi_ps_merged_axi_ruser(mmi_0_USB_GEM_AXI_RUSER),
        .if_mmi_ps_merged_axi_rvalid(mmi_0_USB_GEM_AXI_RVALID),
        .if_mmi_ps_merged_axi_wdata(mmi_0_USB_GEM_AXI_WDATA),
        .if_mmi_ps_merged_axi_wlast(mmi_0_USB_GEM_AXI_WLAST),
        .if_mmi_ps_merged_axi_wready(mmi_0_USB_GEM_AXI_WREADY),
        .if_mmi_ps_merged_axi_wstrb(mmi_0_USB_GEM_AXI_WSTRB),
        .if_mmi_ps_merged_axi_wuser(mmi_0_USB_GEM_AXI_WUSER),
        .if_mmi_ps_merged_axi_wvalid(mmi_0_USB_GEM_AXI_WVALID),
        .if_mmi_ps_pcie_axi_araddr(mmi_0_PCIE_INBOUND_ARADDR),
        .if_mmi_ps_pcie_axi_arburst(mmi_0_PCIE_INBOUND_ARBURST),
        .if_mmi_ps_pcie_axi_arcache(mmi_0_PCIE_INBOUND_ARCACHE),
        .if_mmi_ps_pcie_axi_arid(mmi_0_PCIE_INBOUND_ARID),
        .if_mmi_ps_pcie_axi_arlen(mmi_0_PCIE_INBOUND_ARLEN),
        .if_mmi_ps_pcie_axi_arlock(mmi_0_PCIE_INBOUND_ARLOCK),
        .if_mmi_ps_pcie_axi_arprot(mmi_0_PCIE_INBOUND_ARPROT),
        .if_mmi_ps_pcie_axi_arqos(mmi_0_PCIE_INBOUND_ARQOS),
        .if_mmi_ps_pcie_axi_arready(mmi_0_PCIE_INBOUND_ARREADY),
        .if_mmi_ps_pcie_axi_arsize(mmi_0_PCIE_INBOUND_ARSIZE),
        .if_mmi_ps_pcie_axi_aruser(mmi_0_PCIE_INBOUND_ARUSER),
        .if_mmi_ps_pcie_axi_arvalid(mmi_0_PCIE_INBOUND_ARVALID),
        .if_mmi_ps_pcie_axi_awaddr(mmi_0_PCIE_INBOUND_AWADDR),
        .if_mmi_ps_pcie_axi_awburst(mmi_0_PCIE_INBOUND_AWBURST),
        .if_mmi_ps_pcie_axi_awcache(mmi_0_PCIE_INBOUND_AWCACHE),
        .if_mmi_ps_pcie_axi_awid(mmi_0_PCIE_INBOUND_AWID),
        .if_mmi_ps_pcie_axi_awlen(mmi_0_PCIE_INBOUND_AWLEN),
        .if_mmi_ps_pcie_axi_awlock(mmi_0_PCIE_INBOUND_AWLOCK),
        .if_mmi_ps_pcie_axi_awprot(mmi_0_PCIE_INBOUND_AWPROT),
        .if_mmi_ps_pcie_axi_awqos(mmi_0_PCIE_INBOUND_AWQOS),
        .if_mmi_ps_pcie_axi_awready(mmi_0_PCIE_INBOUND_AWREADY),
        .if_mmi_ps_pcie_axi_awsize(mmi_0_PCIE_INBOUND_AWSIZE),
        .if_mmi_ps_pcie_axi_awuser(mmi_0_PCIE_INBOUND_AWUSER),
        .if_mmi_ps_pcie_axi_awvalid(mmi_0_PCIE_INBOUND_AWVALID),
        .if_mmi_ps_pcie_axi_bid(mmi_0_PCIE_INBOUND_BID),
        .if_mmi_ps_pcie_axi_bready(mmi_0_PCIE_INBOUND_BREADY),
        .if_mmi_ps_pcie_axi_bresp(mmi_0_PCIE_INBOUND_BRESP),
        .if_mmi_ps_pcie_axi_buser(mmi_0_PCIE_INBOUND_BUSER),
        .if_mmi_ps_pcie_axi_bvalid(mmi_0_PCIE_INBOUND_BVALID),
        .if_mmi_ps_pcie_axi_rdata(mmi_0_PCIE_INBOUND_RDATA),
        .if_mmi_ps_pcie_axi_rid(mmi_0_PCIE_INBOUND_RID),
        .if_mmi_ps_pcie_axi_rlast(mmi_0_PCIE_INBOUND_RLAST),
        .if_mmi_ps_pcie_axi_rready(mmi_0_PCIE_INBOUND_RREADY),
        .if_mmi_ps_pcie_axi_rresp(mmi_0_PCIE_INBOUND_RRESP),
        .if_mmi_ps_pcie_axi_ruser(mmi_0_PCIE_INBOUND_RUSER),
        .if_mmi_ps_pcie_axi_rvalid(mmi_0_PCIE_INBOUND_RVALID),
        .if_mmi_ps_pcie_axi_wdata(mmi_0_PCIE_INBOUND_WDATA),
        .if_mmi_ps_pcie_axi_wlast(mmi_0_PCIE_INBOUND_WLAST),
        .if_mmi_ps_pcie_axi_wready(mmi_0_PCIE_INBOUND_WREADY),
        .if_mmi_ps_pcie_axi_wstrb(mmi_0_PCIE_INBOUND_WSTRB),
        .if_mmi_ps_pcie_axi_wuser(mmi_0_PCIE_INBOUND_WUSER),
        .if_mmi_ps_pcie_axi_wvalid(mmi_0_PCIE_INBOUND_WVALID),
        .if_pl_gtyp_fti64_dmonfiforeset(ps11_0_IF_PS_MMI_if_pl_gtyp_fti64_dmonfiforeset),
        .if_pl_gtyp_fti64_dmonitorout(ps11_0_IF_PS_MMI_if_pl_gtyp_fti64_dmonitorout),
        .if_ps_gtyp_hsdp_phyready(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_phyready),
        .if_ps_gtyp_hsdp_powerdown(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_powerdown),
        .if_ps_gtyp_hsdp_rxdata(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxdata),
        .if_ps_gtyp_hsdp_rxdatavalid(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxdatavalid),
        .if_ps_gtyp_hsdp_rxgearboxslip(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxgearboxslip),
        .if_ps_gtyp_hsdp_rxheader(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxheader),
        .if_ps_gtyp_hsdp_rxheadervalid(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxheadervalid),
        .if_ps_gtyp_hsdp_rxpcsreset(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxpcsreset),
        .if_ps_gtyp_hsdp_rxpolarity(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxpolarity),
        .if_ps_gtyp_hsdp_rxresetdone(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxresetdone),
        .if_ps_gtyp_hsdp_rxtermination(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxtermination),
        .if_ps_gtyp_hsdp_txdata(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txdata),
        .if_ps_gtyp_hsdp_txdeemph(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txdeemph),
        .if_ps_gtyp_hsdp_txheader(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txheader),
        .if_ps_gtyp_hsdp_txmaincursor(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txmaincursor),
        .if_ps_gtyp_hsdp_txmargin(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txmargin),
        .if_ps_gtyp_hsdp_txpostcursor(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txpostcursor),
        .if_ps_gtyp_hsdp_txprecursor(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txprecursor),
        .if_ps_gtyp_hsdp_txresetdone(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txresetdone),
        .if_ps_gtyp_hsdp_txsequence(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txsequence),
        .if_ps_gtyp_hsdp_txswing(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txswing),
        .if_ps_mmi_cfg_axi_araddr(ps11_0_CFG_AXI_ARADDR),
        .if_ps_mmi_cfg_axi_arburst(ps11_0_CFG_AXI_ARBURST),
        .if_ps_mmi_cfg_axi_arcache(ps11_0_CFG_AXI_ARCACHE),
        .if_ps_mmi_cfg_axi_arid(ps11_0_CFG_AXI_ARID),
        .if_ps_mmi_cfg_axi_arlen(ps11_0_CFG_AXI_ARLEN),
        .if_ps_mmi_cfg_axi_arprot(ps11_0_CFG_AXI_ARPROT),
        .if_ps_mmi_cfg_axi_arready(ps11_0_CFG_AXI_ARREADY),
        .if_ps_mmi_cfg_axi_arsize(ps11_0_CFG_AXI_ARSIZE),
        .if_ps_mmi_cfg_axi_aruser(ps11_0_CFG_AXI_ARUSER),
        .if_ps_mmi_cfg_axi_arvalid(ps11_0_CFG_AXI_ARVALID),
        .if_ps_mmi_cfg_axi_awaddr(ps11_0_CFG_AXI_AWADDR),
        .if_ps_mmi_cfg_axi_awburst(ps11_0_CFG_AXI_AWBURST),
        .if_ps_mmi_cfg_axi_awcache(ps11_0_CFG_AXI_AWCACHE),
        .if_ps_mmi_cfg_axi_awid(ps11_0_CFG_AXI_AWID),
        .if_ps_mmi_cfg_axi_awlen(ps11_0_CFG_AXI_AWLEN),
        .if_ps_mmi_cfg_axi_awprot(ps11_0_CFG_AXI_AWPROT),
        .if_ps_mmi_cfg_axi_awready(ps11_0_CFG_AXI_AWREADY),
        .if_ps_mmi_cfg_axi_awsize(ps11_0_CFG_AXI_AWSIZE),
        .if_ps_mmi_cfg_axi_awuser(ps11_0_CFG_AXI_AWUSER),
        .if_ps_mmi_cfg_axi_awvalid(ps11_0_CFG_AXI_AWVALID),
        .if_ps_mmi_cfg_axi_bid(ps11_0_CFG_AXI_BID),
        .if_ps_mmi_cfg_axi_bready(ps11_0_CFG_AXI_BREADY),
        .if_ps_mmi_cfg_axi_bresp(ps11_0_CFG_AXI_BRESP),
        .if_ps_mmi_cfg_axi_bvalid(ps11_0_CFG_AXI_BVALID),
        .if_ps_mmi_cfg_axi_rdata(ps11_0_CFG_AXI_RDATA),
        .if_ps_mmi_cfg_axi_rid(ps11_0_CFG_AXI_RID),
        .if_ps_mmi_cfg_axi_rlast(ps11_0_CFG_AXI_RLAST),
        .if_ps_mmi_cfg_axi_rready(ps11_0_CFG_AXI_RREADY),
        .if_ps_mmi_cfg_axi_rresp(ps11_0_CFG_AXI_RRESP),
        .if_ps_mmi_cfg_axi_ruser(ps11_0_CFG_AXI_RUSER),
        .if_ps_mmi_cfg_axi_rvalid(ps11_0_CFG_AXI_RVALID),
        .if_ps_mmi_cfg_axi_wdata(ps11_0_CFG_AXI_WDATA),
        .if_ps_mmi_cfg_axi_wlast(ps11_0_CFG_AXI_WLAST),
        .if_ps_mmi_cfg_axi_wready(ps11_0_CFG_AXI_WREADY),
        .if_ps_mmi_cfg_axi_wstrb(ps11_0_CFG_AXI_WSTRB),
        .if_ps_mmi_cfg_axi_wuser(ps11_0_CFG_AXI_WUSER),
        .if_ps_mmi_cfg_axi_wvalid(ps11_0_CFG_AXI_WVALID),
        .if_ps_mmi_pcie_axi_araddr(ps11_0_PCIE_OUTBOUND_ARADDR),
        .if_ps_mmi_pcie_axi_arburst(ps11_0_PCIE_OUTBOUND_ARBURST),
        .if_ps_mmi_pcie_axi_arcache(ps11_0_PCIE_OUTBOUND_ARCACHE),
        .if_ps_mmi_pcie_axi_arid(ps11_0_PCIE_OUTBOUND_ARID),
        .if_ps_mmi_pcie_axi_arlen(ps11_0_PCIE_OUTBOUND_ARLEN),
        .if_ps_mmi_pcie_axi_arlock(ps11_0_PCIE_OUTBOUND_ARLOCK),
        .if_ps_mmi_pcie_axi_arprot(ps11_0_PCIE_OUTBOUND_ARPROT),
        .if_ps_mmi_pcie_axi_arqos(ps11_0_PCIE_OUTBOUND_ARQOS),
        .if_ps_mmi_pcie_axi_arready(ps11_0_PCIE_OUTBOUND_ARREADY),
        .if_ps_mmi_pcie_axi_arsize(ps11_0_PCIE_OUTBOUND_ARSIZE),
        .if_ps_mmi_pcie_axi_aruser(ps11_0_PCIE_OUTBOUND_ARUSER),
        .if_ps_mmi_pcie_axi_arvalid(ps11_0_PCIE_OUTBOUND_ARVALID),
        .if_ps_mmi_pcie_axi_awaddr(ps11_0_PCIE_OUTBOUND_AWADDR),
        .if_ps_mmi_pcie_axi_awburst(ps11_0_PCIE_OUTBOUND_AWBURST),
        .if_ps_mmi_pcie_axi_awcache(ps11_0_PCIE_OUTBOUND_AWCACHE),
        .if_ps_mmi_pcie_axi_awid(ps11_0_PCIE_OUTBOUND_AWID),
        .if_ps_mmi_pcie_axi_awlen(ps11_0_PCIE_OUTBOUND_AWLEN),
        .if_ps_mmi_pcie_axi_awlock(ps11_0_PCIE_OUTBOUND_AWLOCK),
        .if_ps_mmi_pcie_axi_awprot(ps11_0_PCIE_OUTBOUND_AWPROT),
        .if_ps_mmi_pcie_axi_awqos(ps11_0_PCIE_OUTBOUND_AWQOS),
        .if_ps_mmi_pcie_axi_awready(ps11_0_PCIE_OUTBOUND_AWREADY),
        .if_ps_mmi_pcie_axi_awsize(ps11_0_PCIE_OUTBOUND_AWSIZE),
        .if_ps_mmi_pcie_axi_awuser(ps11_0_PCIE_OUTBOUND_AWUSER),
        .if_ps_mmi_pcie_axi_awvalid(ps11_0_PCIE_OUTBOUND_AWVALID),
        .if_ps_mmi_pcie_axi_bid(ps11_0_PCIE_OUTBOUND_BID),
        .if_ps_mmi_pcie_axi_bready(ps11_0_PCIE_OUTBOUND_BREADY),
        .if_ps_mmi_pcie_axi_bresp(ps11_0_PCIE_OUTBOUND_BRESP),
        .if_ps_mmi_pcie_axi_buser(ps11_0_PCIE_OUTBOUND_BUSER),
        .if_ps_mmi_pcie_axi_bvalid(ps11_0_PCIE_OUTBOUND_BVALID),
        .if_ps_mmi_pcie_axi_rdata(ps11_0_PCIE_OUTBOUND_RDATA),
        .if_ps_mmi_pcie_axi_rid(ps11_0_PCIE_OUTBOUND_RID),
        .if_ps_mmi_pcie_axi_rlast(ps11_0_PCIE_OUTBOUND_RLAST),
        .if_ps_mmi_pcie_axi_rready(ps11_0_PCIE_OUTBOUND_RREADY),
        .if_ps_mmi_pcie_axi_rresp(ps11_0_PCIE_OUTBOUND_RRESP),
        .if_ps_mmi_pcie_axi_ruser(ps11_0_PCIE_OUTBOUND_RUSER),
        .if_ps_mmi_pcie_axi_rvalid(ps11_0_PCIE_OUTBOUND_RVALID),
        .if_ps_mmi_pcie_axi_wdata(ps11_0_PCIE_OUTBOUND_WDATA),
        .if_ps_mmi_pcie_axi_wlast(ps11_0_PCIE_OUTBOUND_WLAST),
        .if_ps_mmi_pcie_axi_wready(ps11_0_PCIE_OUTBOUND_WREADY),
        .if_ps_mmi_pcie_axi_wstrb(ps11_0_PCIE_OUTBOUND_WSTRB),
        .if_ps_mmi_pcie_axi_wuser(ps11_0_PCIE_OUTBOUND_WUSER),
        .if_ps_mmi_pcie_axi_wvalid(ps11_0_PCIE_OUTBOUND_WVALID),
        .if_ps_mmi_pcsr_pcr_fabricen(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_fabricen),
        .if_ps_mmi_pcsr_pcr_holdstate(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_holdstate),
        .if_ps_mmi_pcsr_pcr_initstate(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_initstate),
        .if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr),
        .if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone),
        .if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass),
        .if_ps_mmi_pcsr_pcr_mmi_other_scanclr(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_other_scanclr),
        .if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone),
        .if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass),
        .lpd_mmi_switch_timeout_cnt(ps11_0_IF_PS_MMI_lpd_mmi_switch_timeout_cnt),
        .mmi_ps_mdc(ps11_0_IF_PS_MMI_mmi_ps_mdc),
        .mmi_ps_mdio_en(ps11_0_IF_PS_MMI_mmi_ps_mdio_en),
        .mmi_ps_mdio_out(ps11_0_IF_PS_MMI_mmi_ps_mdio_out),
        .mmi_rclk_0(ps11_0_IF_PS_MMI_mmi_rclk_0),
        .pcie0_perst_n(ps11_0_IF_PS_MMI_pcie0_perst_n),
        .pcie1_perst_n(ps11_0_IF_PS_MMI_pcie1_perst_n),
        .pl_ps_mmi_irq0(ps11_0_pl_ps_mmi_irq0),
        .pl_ps_mmi_irq1(ps11_0_pl_ps_mmi_irq1),
        .ps_axi_cfg_clk(ps11_0_ps_axi_cfg_clk),
        .ps_gem_tsu_rstn(ps11_0_IF_PS_MMI_ps_gem_tsu_rstn),
        .ps_gt_hsdp_pipeclk(ps11_0_IF_PS_MMI_ps_gt_hsdp_pipeclk),
        .ps_gt_hsdp_rxusrclk(ps11_0_IF_PS_MMI_ps_gt_hsdp_rxusrclk),
        .ps_mmi_dbg_raw_rst_n(ps11_0_IF_PS_MMI_ps_mmi_dbg_raw_rst_n),
        .ps_mmi_dc_t10mode_clk(ps11_0_IF_PS_MMI_ps_mmi_dc_t10mode_clk),
        .ps_mmi_dc_t10mode_i2s_clk(ps11_0_IF_PS_MMI_ps_mmi_dc_t10mode_i2s_clk),
        .ps_mmi_ext_tsu_timer(ps11_0_IF_PS_MMI_ps_mmi_ext_tsu_timer),
        .ps_mmi_mdio_in(ps11_0_IF_PS_MMI_ps_mmi_mdio_in),
        .ps_mmi_mio_dp_sink_hpd_i(ps11_0_IF_PS_MMI_ps_mmi_mio_dp_sink_hpd_i),
        .ps_mmi_ref_clk(ps11_0_ps_mmi_ref_clk),
        .ps_mmi_stc_100mhz_clk(ps11_0_ps_mmi_stc_100mhz_clk),
        .ps_mmi_stc_cnt_load(ps11_0_IF_PS_MMI_ps_mmi_stc_cnt_load),
        .ps_mmi_sysmon_clk(ps11_0_ps_mmi_sysmon_clk),
        .ps_tsu_clk(ps11_0_ps_tsu_clk),
        .pspl_mmi_aux_ref_clk(ps11_0_pspl_mmi_aux_ref_clk),
        .pspl_mmi_gem_tsu_inc_ctrl(ps11_0_IF_PS_MMI_pspl_mmi_gem_tsu_inc_ctrl),
        .pspl_mmi_gt_fti_dmonitor_clk(ps11_0_pspl_mmi_gt_fti_dmonitor_clk));
  bd_7f7a_ps11_0_0 ps11_0
       (.fpd_axi_noc0_araddr(FPD_AXI_NOC0_araddr),
        .fpd_axi_noc0_arburst(FPD_AXI_NOC0_arburst),
        .fpd_axi_noc0_arcache(FPD_AXI_NOC0_arcache),
        .fpd_axi_noc0_arid(FPD_AXI_NOC0_arid),
        .fpd_axi_noc0_arlen(FPD_AXI_NOC0_arlen),
        .fpd_axi_noc0_arlock(FPD_AXI_NOC0_arlock),
        .fpd_axi_noc0_arprot(FPD_AXI_NOC0_arprot),
        .fpd_axi_noc0_arqos(FPD_AXI_NOC0_arqos),
        .fpd_axi_noc0_arready(FPD_AXI_NOC0_arready),
        .fpd_axi_noc0_arsize(FPD_AXI_NOC0_arsize),
        .fpd_axi_noc0_aruser(FPD_AXI_NOC0_aruser),
        .fpd_axi_noc0_arvalid(FPD_AXI_NOC0_arvalid),
        .fpd_axi_noc0_awaddr(FPD_AXI_NOC0_awaddr),
        .fpd_axi_noc0_awburst(FPD_AXI_NOC0_awburst),
        .fpd_axi_noc0_awcache(FPD_AXI_NOC0_awcache),
        .fpd_axi_noc0_awid(FPD_AXI_NOC0_awid),
        .fpd_axi_noc0_awlen(FPD_AXI_NOC0_awlen),
        .fpd_axi_noc0_awlock(FPD_AXI_NOC0_awlock),
        .fpd_axi_noc0_awprot(FPD_AXI_NOC0_awprot),
        .fpd_axi_noc0_awqos(FPD_AXI_NOC0_awqos),
        .fpd_axi_noc0_awready(FPD_AXI_NOC0_awready),
        .fpd_axi_noc0_awsize(FPD_AXI_NOC0_awsize),
        .fpd_axi_noc0_awuser(FPD_AXI_NOC0_awuser),
        .fpd_axi_noc0_awvalid(FPD_AXI_NOC0_awvalid),
        .fpd_axi_noc0_bid(FPD_AXI_NOC0_bid),
        .fpd_axi_noc0_bready(FPD_AXI_NOC0_bready),
        .fpd_axi_noc0_bresp(FPD_AXI_NOC0_bresp),
        .fpd_axi_noc0_bvalid(FPD_AXI_NOC0_bvalid),
        .fpd_axi_noc0_clk(fpd_axi_noc0_clk),
        .fpd_axi_noc0_rdata(FPD_AXI_NOC0_rdata),
        .fpd_axi_noc0_rid(FPD_AXI_NOC0_rid),
        .fpd_axi_noc0_rlast(FPD_AXI_NOC0_rlast),
        .fpd_axi_noc0_rready(FPD_AXI_NOC0_rready),
        .fpd_axi_noc0_rresp(FPD_AXI_NOC0_rresp),
        .fpd_axi_noc0_rvalid(FPD_AXI_NOC0_rvalid),
        .fpd_axi_noc0_wdata(FPD_AXI_NOC0_wdata),
        .fpd_axi_noc0_wlast(FPD_AXI_NOC0_wlast),
        .fpd_axi_noc0_wready(FPD_AXI_NOC0_wready),
        .fpd_axi_noc0_wstrb(FPD_AXI_NOC0_wstrb),
        .fpd_axi_noc0_wuser(FPD_AXI_NOC0_wuser),
        .fpd_axi_noc0_wvalid(FPD_AXI_NOC0_wvalid),
        .fpd_axi_noc1_araddr(FPD_AXI_NOC1_araddr),
        .fpd_axi_noc1_arburst(FPD_AXI_NOC1_arburst),
        .fpd_axi_noc1_arcache(FPD_AXI_NOC1_arcache),
        .fpd_axi_noc1_arid(FPD_AXI_NOC1_arid),
        .fpd_axi_noc1_arlen(FPD_AXI_NOC1_arlen),
        .fpd_axi_noc1_arlock(FPD_AXI_NOC1_arlock),
        .fpd_axi_noc1_arprot(FPD_AXI_NOC1_arprot),
        .fpd_axi_noc1_arqos(FPD_AXI_NOC1_arqos),
        .fpd_axi_noc1_arready(FPD_AXI_NOC1_arready),
        .fpd_axi_noc1_arsize(FPD_AXI_NOC1_arsize),
        .fpd_axi_noc1_aruser(FPD_AXI_NOC1_aruser),
        .fpd_axi_noc1_arvalid(FPD_AXI_NOC1_arvalid),
        .fpd_axi_noc1_awaddr(FPD_AXI_NOC1_awaddr),
        .fpd_axi_noc1_awburst(FPD_AXI_NOC1_awburst),
        .fpd_axi_noc1_awcache(FPD_AXI_NOC1_awcache),
        .fpd_axi_noc1_awid(FPD_AXI_NOC1_awid),
        .fpd_axi_noc1_awlen(FPD_AXI_NOC1_awlen),
        .fpd_axi_noc1_awlock(FPD_AXI_NOC1_awlock),
        .fpd_axi_noc1_awprot(FPD_AXI_NOC1_awprot),
        .fpd_axi_noc1_awqos(FPD_AXI_NOC1_awqos),
        .fpd_axi_noc1_awready(FPD_AXI_NOC1_awready),
        .fpd_axi_noc1_awsize(FPD_AXI_NOC1_awsize),
        .fpd_axi_noc1_awuser(FPD_AXI_NOC1_awuser),
        .fpd_axi_noc1_awvalid(FPD_AXI_NOC1_awvalid),
        .fpd_axi_noc1_bid(FPD_AXI_NOC1_bid),
        .fpd_axi_noc1_bready(FPD_AXI_NOC1_bready),
        .fpd_axi_noc1_bresp(FPD_AXI_NOC1_bresp),
        .fpd_axi_noc1_bvalid(FPD_AXI_NOC1_bvalid),
        .fpd_axi_noc1_clk(fpd_axi_noc1_clk),
        .fpd_axi_noc1_rdata(FPD_AXI_NOC1_rdata),
        .fpd_axi_noc1_rid(FPD_AXI_NOC1_rid),
        .fpd_axi_noc1_rlast(FPD_AXI_NOC1_rlast),
        .fpd_axi_noc1_rready(FPD_AXI_NOC1_rready),
        .fpd_axi_noc1_rresp(FPD_AXI_NOC1_rresp),
        .fpd_axi_noc1_rvalid(FPD_AXI_NOC1_rvalid),
        .fpd_axi_noc1_wdata(FPD_AXI_NOC1_wdata),
        .fpd_axi_noc1_wlast(FPD_AXI_NOC1_wlast),
        .fpd_axi_noc1_wready(FPD_AXI_NOC1_wready),
        .fpd_axi_noc1_wstrb(FPD_AXI_NOC1_wstrb),
        .fpd_axi_noc1_wuser(FPD_AXI_NOC1_wuser),
        .fpd_axi_noc1_wvalid(FPD_AXI_NOC1_wvalid),
        .fpd_axi_noc2_araddr(FPD_AXI_NOC2_araddr),
        .fpd_axi_noc2_arburst(FPD_AXI_NOC2_arburst),
        .fpd_axi_noc2_arcache(FPD_AXI_NOC2_arcache),
        .fpd_axi_noc2_arid(FPD_AXI_NOC2_arid),
        .fpd_axi_noc2_arlen(FPD_AXI_NOC2_arlen),
        .fpd_axi_noc2_arlock(FPD_AXI_NOC2_arlock),
        .fpd_axi_noc2_arprot(FPD_AXI_NOC2_arprot),
        .fpd_axi_noc2_arqos(FPD_AXI_NOC2_arqos),
        .fpd_axi_noc2_arready(FPD_AXI_NOC2_arready),
        .fpd_axi_noc2_arsize(FPD_AXI_NOC2_arsize),
        .fpd_axi_noc2_aruser(FPD_AXI_NOC2_aruser),
        .fpd_axi_noc2_arvalid(FPD_AXI_NOC2_arvalid),
        .fpd_axi_noc2_awaddr(FPD_AXI_NOC2_awaddr),
        .fpd_axi_noc2_awburst(FPD_AXI_NOC2_awburst),
        .fpd_axi_noc2_awcache(FPD_AXI_NOC2_awcache),
        .fpd_axi_noc2_awid(FPD_AXI_NOC2_awid),
        .fpd_axi_noc2_awlen(FPD_AXI_NOC2_awlen),
        .fpd_axi_noc2_awlock(FPD_AXI_NOC2_awlock),
        .fpd_axi_noc2_awprot(FPD_AXI_NOC2_awprot),
        .fpd_axi_noc2_awqos(FPD_AXI_NOC2_awqos),
        .fpd_axi_noc2_awready(FPD_AXI_NOC2_awready),
        .fpd_axi_noc2_awsize(FPD_AXI_NOC2_awsize),
        .fpd_axi_noc2_awuser(FPD_AXI_NOC2_awuser),
        .fpd_axi_noc2_awvalid(FPD_AXI_NOC2_awvalid),
        .fpd_axi_noc2_bid(FPD_AXI_NOC2_bid),
        .fpd_axi_noc2_bready(FPD_AXI_NOC2_bready),
        .fpd_axi_noc2_bresp(FPD_AXI_NOC2_bresp),
        .fpd_axi_noc2_bvalid(FPD_AXI_NOC2_bvalid),
        .fpd_axi_noc2_clk(fpd_axi_noc2_clk),
        .fpd_axi_noc2_rdata(FPD_AXI_NOC2_rdata),
        .fpd_axi_noc2_rid(FPD_AXI_NOC2_rid),
        .fpd_axi_noc2_rlast(FPD_AXI_NOC2_rlast),
        .fpd_axi_noc2_rready(FPD_AXI_NOC2_rready),
        .fpd_axi_noc2_rresp(FPD_AXI_NOC2_rresp),
        .fpd_axi_noc2_rvalid(FPD_AXI_NOC2_rvalid),
        .fpd_axi_noc2_wdata(FPD_AXI_NOC2_wdata),
        .fpd_axi_noc2_wlast(FPD_AXI_NOC2_wlast),
        .fpd_axi_noc2_wready(FPD_AXI_NOC2_wready),
        .fpd_axi_noc2_wstrb(FPD_AXI_NOC2_wstrb),
        .fpd_axi_noc2_wuser(FPD_AXI_NOC2_wuser),
        .fpd_axi_noc2_wvalid(FPD_AXI_NOC2_wvalid),
        .fpd_axi_noc3_araddr(FPD_AXI_NOC3_araddr),
        .fpd_axi_noc3_arburst(FPD_AXI_NOC3_arburst),
        .fpd_axi_noc3_arcache(FPD_AXI_NOC3_arcache),
        .fpd_axi_noc3_arid(FPD_AXI_NOC3_arid),
        .fpd_axi_noc3_arlen(FPD_AXI_NOC3_arlen),
        .fpd_axi_noc3_arlock(FPD_AXI_NOC3_arlock),
        .fpd_axi_noc3_arprot(FPD_AXI_NOC3_arprot),
        .fpd_axi_noc3_arqos(FPD_AXI_NOC3_arqos),
        .fpd_axi_noc3_arready(FPD_AXI_NOC3_arready),
        .fpd_axi_noc3_arsize(FPD_AXI_NOC3_arsize),
        .fpd_axi_noc3_aruser(FPD_AXI_NOC3_aruser),
        .fpd_axi_noc3_arvalid(FPD_AXI_NOC3_arvalid),
        .fpd_axi_noc3_awaddr(FPD_AXI_NOC3_awaddr),
        .fpd_axi_noc3_awburst(FPD_AXI_NOC3_awburst),
        .fpd_axi_noc3_awcache(FPD_AXI_NOC3_awcache),
        .fpd_axi_noc3_awid(FPD_AXI_NOC3_awid),
        .fpd_axi_noc3_awlen(FPD_AXI_NOC3_awlen),
        .fpd_axi_noc3_awlock(FPD_AXI_NOC3_awlock),
        .fpd_axi_noc3_awprot(FPD_AXI_NOC3_awprot),
        .fpd_axi_noc3_awqos(FPD_AXI_NOC3_awqos),
        .fpd_axi_noc3_awready(FPD_AXI_NOC3_awready),
        .fpd_axi_noc3_awsize(FPD_AXI_NOC3_awsize),
        .fpd_axi_noc3_awuser(FPD_AXI_NOC3_awuser),
        .fpd_axi_noc3_awvalid(FPD_AXI_NOC3_awvalid),
        .fpd_axi_noc3_bid(FPD_AXI_NOC3_bid),
        .fpd_axi_noc3_bready(FPD_AXI_NOC3_bready),
        .fpd_axi_noc3_bresp(FPD_AXI_NOC3_bresp),
        .fpd_axi_noc3_bvalid(FPD_AXI_NOC3_bvalid),
        .fpd_axi_noc3_clk(fpd_axi_noc3_clk),
        .fpd_axi_noc3_rdata(FPD_AXI_NOC3_rdata),
        .fpd_axi_noc3_rid(FPD_AXI_NOC3_rid),
        .fpd_axi_noc3_rlast(FPD_AXI_NOC3_rlast),
        .fpd_axi_noc3_rready(FPD_AXI_NOC3_rready),
        .fpd_axi_noc3_rresp(FPD_AXI_NOC3_rresp),
        .fpd_axi_noc3_rvalid(FPD_AXI_NOC3_rvalid),
        .fpd_axi_noc3_wdata(FPD_AXI_NOC3_wdata),
        .fpd_axi_noc3_wlast(FPD_AXI_NOC3_wlast),
        .fpd_axi_noc3_wready(FPD_AXI_NOC3_wready),
        .fpd_axi_noc3_wstrb(FPD_AXI_NOC3_wstrb),
        .fpd_axi_noc3_wuser(FPD_AXI_NOC3_wuser),
        .fpd_axi_noc3_wvalid(FPD_AXI_NOC3_wvalid),
        .fpd_axi_noc4_araddr(FPD_AXI_NOC4_araddr),
        .fpd_axi_noc4_arburst(FPD_AXI_NOC4_arburst),
        .fpd_axi_noc4_arcache(FPD_AXI_NOC4_arcache),
        .fpd_axi_noc4_arid(FPD_AXI_NOC4_arid),
        .fpd_axi_noc4_arlen(FPD_AXI_NOC4_arlen),
        .fpd_axi_noc4_arlock(FPD_AXI_NOC4_arlock),
        .fpd_axi_noc4_arprot(FPD_AXI_NOC4_arprot),
        .fpd_axi_noc4_arqos(FPD_AXI_NOC4_arqos),
        .fpd_axi_noc4_arready(FPD_AXI_NOC4_arready),
        .fpd_axi_noc4_arsize(FPD_AXI_NOC4_arsize),
        .fpd_axi_noc4_aruser(FPD_AXI_NOC4_aruser),
        .fpd_axi_noc4_arvalid(FPD_AXI_NOC4_arvalid),
        .fpd_axi_noc4_awaddr(FPD_AXI_NOC4_awaddr),
        .fpd_axi_noc4_awburst(FPD_AXI_NOC4_awburst),
        .fpd_axi_noc4_awcache(FPD_AXI_NOC4_awcache),
        .fpd_axi_noc4_awid(FPD_AXI_NOC4_awid),
        .fpd_axi_noc4_awlen(FPD_AXI_NOC4_awlen),
        .fpd_axi_noc4_awlock(FPD_AXI_NOC4_awlock),
        .fpd_axi_noc4_awprot(FPD_AXI_NOC4_awprot),
        .fpd_axi_noc4_awqos(FPD_AXI_NOC4_awqos),
        .fpd_axi_noc4_awready(FPD_AXI_NOC4_awready),
        .fpd_axi_noc4_awsize(FPD_AXI_NOC4_awsize),
        .fpd_axi_noc4_awuser(FPD_AXI_NOC4_awuser),
        .fpd_axi_noc4_awvalid(FPD_AXI_NOC4_awvalid),
        .fpd_axi_noc4_bid(FPD_AXI_NOC4_bid),
        .fpd_axi_noc4_bready(FPD_AXI_NOC4_bready),
        .fpd_axi_noc4_bresp(FPD_AXI_NOC4_bresp),
        .fpd_axi_noc4_bvalid(FPD_AXI_NOC4_bvalid),
        .fpd_axi_noc4_clk(fpd_axi_noc4_clk),
        .fpd_axi_noc4_rdata(FPD_AXI_NOC4_rdata),
        .fpd_axi_noc4_rid(FPD_AXI_NOC4_rid),
        .fpd_axi_noc4_rlast(FPD_AXI_NOC4_rlast),
        .fpd_axi_noc4_rready(FPD_AXI_NOC4_rready),
        .fpd_axi_noc4_rresp(FPD_AXI_NOC4_rresp),
        .fpd_axi_noc4_rvalid(FPD_AXI_NOC4_rvalid),
        .fpd_axi_noc4_wdata(FPD_AXI_NOC4_wdata),
        .fpd_axi_noc4_wlast(FPD_AXI_NOC4_wlast),
        .fpd_axi_noc4_wready(FPD_AXI_NOC4_wready),
        .fpd_axi_noc4_wstrb(FPD_AXI_NOC4_wstrb),
        .fpd_axi_noc4_wuser(FPD_AXI_NOC4_wuser),
        .fpd_axi_noc4_wvalid(FPD_AXI_NOC4_wvalid),
        .fpd_axi_noc5_araddr(FPD_AXI_NOC5_araddr),
        .fpd_axi_noc5_arburst(FPD_AXI_NOC5_arburst),
        .fpd_axi_noc5_arcache(FPD_AXI_NOC5_arcache),
        .fpd_axi_noc5_arid(FPD_AXI_NOC5_arid),
        .fpd_axi_noc5_arlen(FPD_AXI_NOC5_arlen),
        .fpd_axi_noc5_arlock(FPD_AXI_NOC5_arlock),
        .fpd_axi_noc5_arprot(FPD_AXI_NOC5_arprot),
        .fpd_axi_noc5_arqos(FPD_AXI_NOC5_arqos),
        .fpd_axi_noc5_arready(FPD_AXI_NOC5_arready),
        .fpd_axi_noc5_arsize(FPD_AXI_NOC5_arsize),
        .fpd_axi_noc5_aruser(FPD_AXI_NOC5_aruser),
        .fpd_axi_noc5_arvalid(FPD_AXI_NOC5_arvalid),
        .fpd_axi_noc5_awaddr(FPD_AXI_NOC5_awaddr),
        .fpd_axi_noc5_awburst(FPD_AXI_NOC5_awburst),
        .fpd_axi_noc5_awcache(FPD_AXI_NOC5_awcache),
        .fpd_axi_noc5_awid(FPD_AXI_NOC5_awid),
        .fpd_axi_noc5_awlen(FPD_AXI_NOC5_awlen),
        .fpd_axi_noc5_awlock(FPD_AXI_NOC5_awlock),
        .fpd_axi_noc5_awprot(FPD_AXI_NOC5_awprot),
        .fpd_axi_noc5_awqos(FPD_AXI_NOC5_awqos),
        .fpd_axi_noc5_awready(FPD_AXI_NOC5_awready),
        .fpd_axi_noc5_awsize(FPD_AXI_NOC5_awsize),
        .fpd_axi_noc5_awuser(FPD_AXI_NOC5_awuser),
        .fpd_axi_noc5_awvalid(FPD_AXI_NOC5_awvalid),
        .fpd_axi_noc5_bid(FPD_AXI_NOC5_bid),
        .fpd_axi_noc5_bready(FPD_AXI_NOC5_bready),
        .fpd_axi_noc5_bresp(FPD_AXI_NOC5_bresp),
        .fpd_axi_noc5_bvalid(FPD_AXI_NOC5_bvalid),
        .fpd_axi_noc5_clk(fpd_axi_noc5_clk),
        .fpd_axi_noc5_rdata(FPD_AXI_NOC5_rdata),
        .fpd_axi_noc5_rid(FPD_AXI_NOC5_rid),
        .fpd_axi_noc5_rlast(FPD_AXI_NOC5_rlast),
        .fpd_axi_noc5_rready(FPD_AXI_NOC5_rready),
        .fpd_axi_noc5_rresp(FPD_AXI_NOC5_rresp),
        .fpd_axi_noc5_rvalid(FPD_AXI_NOC5_rvalid),
        .fpd_axi_noc5_wdata(FPD_AXI_NOC5_wdata),
        .fpd_axi_noc5_wlast(FPD_AXI_NOC5_wlast),
        .fpd_axi_noc5_wready(FPD_AXI_NOC5_wready),
        .fpd_axi_noc5_wstrb(FPD_AXI_NOC5_wstrb),
        .fpd_axi_noc5_wuser(FPD_AXI_NOC5_wuser),
        .fpd_axi_noc5_wvalid(FPD_AXI_NOC5_wvalid),
        .fpd_axi_noc6_araddr(FPD_AXI_NOC6_araddr),
        .fpd_axi_noc6_arburst(FPD_AXI_NOC6_arburst),
        .fpd_axi_noc6_arcache(FPD_AXI_NOC6_arcache),
        .fpd_axi_noc6_arid(FPD_AXI_NOC6_arid),
        .fpd_axi_noc6_arlen(FPD_AXI_NOC6_arlen),
        .fpd_axi_noc6_arlock(FPD_AXI_NOC6_arlock),
        .fpd_axi_noc6_arprot(FPD_AXI_NOC6_arprot),
        .fpd_axi_noc6_arqos(FPD_AXI_NOC6_arqos),
        .fpd_axi_noc6_arready(FPD_AXI_NOC6_arready),
        .fpd_axi_noc6_arsize(FPD_AXI_NOC6_arsize),
        .fpd_axi_noc6_aruser(FPD_AXI_NOC6_aruser),
        .fpd_axi_noc6_arvalid(FPD_AXI_NOC6_arvalid),
        .fpd_axi_noc6_awaddr(FPD_AXI_NOC6_awaddr),
        .fpd_axi_noc6_awburst(FPD_AXI_NOC6_awburst),
        .fpd_axi_noc6_awcache(FPD_AXI_NOC6_awcache),
        .fpd_axi_noc6_awid(FPD_AXI_NOC6_awid),
        .fpd_axi_noc6_awlen(FPD_AXI_NOC6_awlen),
        .fpd_axi_noc6_awlock(FPD_AXI_NOC6_awlock),
        .fpd_axi_noc6_awprot(FPD_AXI_NOC6_awprot),
        .fpd_axi_noc6_awqos(FPD_AXI_NOC6_awqos),
        .fpd_axi_noc6_awready(FPD_AXI_NOC6_awready),
        .fpd_axi_noc6_awsize(FPD_AXI_NOC6_awsize),
        .fpd_axi_noc6_awuser(FPD_AXI_NOC6_awuser),
        .fpd_axi_noc6_awvalid(FPD_AXI_NOC6_awvalid),
        .fpd_axi_noc6_bid(FPD_AXI_NOC6_bid),
        .fpd_axi_noc6_bready(FPD_AXI_NOC6_bready),
        .fpd_axi_noc6_bresp(FPD_AXI_NOC6_bresp),
        .fpd_axi_noc6_bvalid(FPD_AXI_NOC6_bvalid),
        .fpd_axi_noc6_clk(fpd_axi_noc6_clk),
        .fpd_axi_noc6_rdata(FPD_AXI_NOC6_rdata),
        .fpd_axi_noc6_rid(FPD_AXI_NOC6_rid),
        .fpd_axi_noc6_rlast(FPD_AXI_NOC6_rlast),
        .fpd_axi_noc6_rready(FPD_AXI_NOC6_rready),
        .fpd_axi_noc6_rresp(FPD_AXI_NOC6_rresp),
        .fpd_axi_noc6_rvalid(FPD_AXI_NOC6_rvalid),
        .fpd_axi_noc6_wdata(FPD_AXI_NOC6_wdata),
        .fpd_axi_noc6_wlast(FPD_AXI_NOC6_wlast),
        .fpd_axi_noc6_wready(FPD_AXI_NOC6_wready),
        .fpd_axi_noc6_wstrb(FPD_AXI_NOC6_wstrb),
        .fpd_axi_noc6_wuser(FPD_AXI_NOC6_wuser),
        .fpd_axi_noc6_wvalid(FPD_AXI_NOC6_wvalid),
        .fpd_axi_noc7_araddr(FPD_AXI_NOC7_araddr),
        .fpd_axi_noc7_arburst(FPD_AXI_NOC7_arburst),
        .fpd_axi_noc7_arcache(FPD_AXI_NOC7_arcache),
        .fpd_axi_noc7_arid(FPD_AXI_NOC7_arid),
        .fpd_axi_noc7_arlen(FPD_AXI_NOC7_arlen),
        .fpd_axi_noc7_arlock(FPD_AXI_NOC7_arlock),
        .fpd_axi_noc7_arprot(FPD_AXI_NOC7_arprot),
        .fpd_axi_noc7_arqos(FPD_AXI_NOC7_arqos),
        .fpd_axi_noc7_arready(FPD_AXI_NOC7_arready),
        .fpd_axi_noc7_arsize(FPD_AXI_NOC7_arsize),
        .fpd_axi_noc7_aruser(FPD_AXI_NOC7_aruser),
        .fpd_axi_noc7_arvalid(FPD_AXI_NOC7_arvalid),
        .fpd_axi_noc7_awaddr(FPD_AXI_NOC7_awaddr),
        .fpd_axi_noc7_awburst(FPD_AXI_NOC7_awburst),
        .fpd_axi_noc7_awcache(FPD_AXI_NOC7_awcache),
        .fpd_axi_noc7_awid(FPD_AXI_NOC7_awid),
        .fpd_axi_noc7_awlen(FPD_AXI_NOC7_awlen),
        .fpd_axi_noc7_awlock(FPD_AXI_NOC7_awlock),
        .fpd_axi_noc7_awprot(FPD_AXI_NOC7_awprot),
        .fpd_axi_noc7_awqos(FPD_AXI_NOC7_awqos),
        .fpd_axi_noc7_awready(FPD_AXI_NOC7_awready),
        .fpd_axi_noc7_awsize(FPD_AXI_NOC7_awsize),
        .fpd_axi_noc7_awuser(FPD_AXI_NOC7_awuser),
        .fpd_axi_noc7_awvalid(FPD_AXI_NOC7_awvalid),
        .fpd_axi_noc7_bid(FPD_AXI_NOC7_bid),
        .fpd_axi_noc7_bready(FPD_AXI_NOC7_bready),
        .fpd_axi_noc7_bresp(FPD_AXI_NOC7_bresp),
        .fpd_axi_noc7_bvalid(FPD_AXI_NOC7_bvalid),
        .fpd_axi_noc7_clk(fpd_axi_noc7_clk),
        .fpd_axi_noc7_rdata(FPD_AXI_NOC7_rdata),
        .fpd_axi_noc7_rid(FPD_AXI_NOC7_rid),
        .fpd_axi_noc7_rlast(FPD_AXI_NOC7_rlast),
        .fpd_axi_noc7_rready(FPD_AXI_NOC7_rready),
        .fpd_axi_noc7_rresp(FPD_AXI_NOC7_rresp),
        .fpd_axi_noc7_rvalid(FPD_AXI_NOC7_rvalid),
        .fpd_axi_noc7_wdata(FPD_AXI_NOC7_wdata),
        .fpd_axi_noc7_wlast(FPD_AXI_NOC7_wlast),
        .fpd_axi_noc7_wready(FPD_AXI_NOC7_wready),
        .fpd_axi_noc7_wstrb(FPD_AXI_NOC7_wstrb),
        .fpd_axi_noc7_wuser(FPD_AXI_NOC7_wuser),
        .fpd_axi_noc7_wvalid(FPD_AXI_NOC7_wvalid),
        .fpd_init_vccaux_lvlsh_b(ps11_0_IF_PS_MMI_fpd_init_vccaux_lvlsh_b),
        .fpd_mmi_por_n(ps11_0_IF_PS_MMI_fpd_mmi_por_n),
        .fpx_mmi_topsw_clk(ps11_0_fpx_mmi_topsw_clk),
        .gt_ps_hsdp_rxoutclk(ps11_0_IF_PS_MMI_gt_ps_hsdp_rxoutclk),
        .gt_ps_hsdp_txoutclk(ps11_0_IF_PS_MMI_gt_ps_hsdp_txoutclk),
        .hsdp_perst_n(ps11_0_IF_PS_MMI_hsdp_perst_n),
        .if_mmi_ps_dc_axi_araddr(mmi_0_DC_AXI_ARADDR),
        .if_mmi_ps_dc_axi_araddrchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_araddrchk),
        .if_mmi_ps_dc_axi_arburst(mmi_0_DC_AXI_ARBURST),
        .if_mmi_ps_dc_axi_arcache(mmi_0_DC_AXI_ARCACHE),
        .if_mmi_ps_dc_axi_arctlchk0(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arctlchk0),
        .if_mmi_ps_dc_axi_arctlchk1(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arctlchk1),
        .if_mmi_ps_dc_axi_arid(mmi_0_DC_AXI_ARID),
        .if_mmi_ps_dc_axi_aridchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_aridchk),
        .if_mmi_ps_dc_axi_arlen(mmi_0_DC_AXI_ARLEN),
        .if_mmi_ps_dc_axi_arlenchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arlenchk),
        .if_mmi_ps_dc_axi_arlock(mmi_0_DC_AXI_ARLOCK),
        .if_mmi_ps_dc_axi_arprot(mmi_0_DC_AXI_ARPROT),
        .if_mmi_ps_dc_axi_arqos(mmi_0_DC_AXI_ARQOS),
        .if_mmi_ps_dc_axi_arready(mmi_0_DC_AXI_ARREADY),
        .if_mmi_ps_dc_axi_arreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arreadychk),
        .if_mmi_ps_dc_axi_arsize(mmi_0_DC_AXI_ARSIZE),
        .if_mmi_ps_dc_axi_aruser(mmi_0_DC_AXI_ARUSER),
        .if_mmi_ps_dc_axi_aruserchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_aruserchk),
        .if_mmi_ps_dc_axi_arvalid(mmi_0_DC_AXI_ARVALID),
        .if_mmi_ps_dc_axi_arvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_arvalidchk),
        .if_mmi_ps_dc_axi_awaddr(mmi_0_DC_AXI_AWADDR),
        .if_mmi_ps_dc_axi_awaddrchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awaddrchk),
        .if_mmi_ps_dc_axi_awburst(mmi_0_DC_AXI_AWBURST),
        .if_mmi_ps_dc_axi_awcache(mmi_0_DC_AXI_AWCACHE),
        .if_mmi_ps_dc_axi_awctlchk0(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awctlchk0),
        .if_mmi_ps_dc_axi_awctlchk1(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awctlchk1),
        .if_mmi_ps_dc_axi_awid(mmi_0_DC_AXI_AWID),
        .if_mmi_ps_dc_axi_awidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awidchk),
        .if_mmi_ps_dc_axi_awlen(mmi_0_DC_AXI_AWLEN),
        .if_mmi_ps_dc_axi_awlenchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awlenchk),
        .if_mmi_ps_dc_axi_awlock(mmi_0_DC_AXI_AWLOCK),
        .if_mmi_ps_dc_axi_awprot(mmi_0_DC_AXI_AWPROT),
        .if_mmi_ps_dc_axi_awqos(mmi_0_DC_AXI_AWQOS),
        .if_mmi_ps_dc_axi_awready(mmi_0_DC_AXI_AWREADY),
        .if_mmi_ps_dc_axi_awreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awreadychk),
        .if_mmi_ps_dc_axi_awsize(mmi_0_DC_AXI_AWSIZE),
        .if_mmi_ps_dc_axi_awuser(mmi_0_DC_AXI_AWUSER),
        .if_mmi_ps_dc_axi_awuserchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awuserchk),
        .if_mmi_ps_dc_axi_awvalid(mmi_0_DC_AXI_AWVALID),
        .if_mmi_ps_dc_axi_awvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_awvalidchk),
        .if_mmi_ps_dc_axi_bid(mmi_0_DC_AXI_BID),
        .if_mmi_ps_dc_axi_bidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_bidchk),
        .if_mmi_ps_dc_axi_bready(mmi_0_DC_AXI_BREADY),
        .if_mmi_ps_dc_axi_breadychk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_breadychk),
        .if_mmi_ps_dc_axi_bresp(mmi_0_DC_AXI_BRESP),
        .if_mmi_ps_dc_axi_brespchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_brespchk),
        .if_mmi_ps_dc_axi_buser(mmi_0_DC_AXI_BUSER),
        .if_mmi_ps_dc_axi_buserchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_buserchk),
        .if_mmi_ps_dc_axi_bvalid(mmi_0_DC_AXI_BVALID),
        .if_mmi_ps_dc_axi_bvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_bvalidchk),
        .if_mmi_ps_dc_axi_rdata(mmi_0_DC_AXI_RDATA),
        .if_mmi_ps_dc_axi_rdatachk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rdatachk),
        .if_mmi_ps_dc_axi_rid(mmi_0_DC_AXI_RID),
        .if_mmi_ps_dc_axi_ridchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_ridchk),
        .if_mmi_ps_dc_axi_rlast(mmi_0_DC_AXI_RLAST),
        .if_mmi_ps_dc_axi_rlastchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rlastchk),
        .if_mmi_ps_dc_axi_rready(mmi_0_DC_AXI_RREADY),
        .if_mmi_ps_dc_axi_rreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rreadychk),
        .if_mmi_ps_dc_axi_rresp(mmi_0_DC_AXI_RRESP),
        .if_mmi_ps_dc_axi_rrespchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rrespchk),
        .if_mmi_ps_dc_axi_ruser(mmi_0_DC_AXI_RUSER),
        .if_mmi_ps_dc_axi_ruserchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_ruserchk),
        .if_mmi_ps_dc_axi_rvalid(mmi_0_DC_AXI_RVALID),
        .if_mmi_ps_dc_axi_rvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_rvalidchk),
        .if_mmi_ps_dc_axi_wdata(mmi_0_DC_AXI_WDATA),
        .if_mmi_ps_dc_axi_wdatachk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wdatachk),
        .if_mmi_ps_dc_axi_wlast(mmi_0_DC_AXI_WLAST),
        .if_mmi_ps_dc_axi_wlastchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wlastchk),
        .if_mmi_ps_dc_axi_wready(mmi_0_DC_AXI_WREADY),
        .if_mmi_ps_dc_axi_wreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wreadychk),
        .if_mmi_ps_dc_axi_wstrb(mmi_0_DC_AXI_WSTRB),
        .if_mmi_ps_dc_axi_wstrbchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wstrbchk),
        .if_mmi_ps_dc_axi_wuser(mmi_0_DC_AXI_WUSER),
        .if_mmi_ps_dc_axi_wuserchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wuserchk),
        .if_mmi_ps_dc_axi_wvalid(mmi_0_DC_AXI_WVALID),
        .if_mmi_ps_dc_axi_wvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_dc_axi_wvalidchk),
        .if_mmi_ps_gpu_acelite_araddr(mmi_0_GPU_ACELITE_ARADDR),
        .if_mmi_ps_gpu_acelite_araddrchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_araddrchk),
        .if_mmi_ps_gpu_acelite_arburst(mmi_0_GPU_ACELITE_ARBURST),
        .if_mmi_ps_gpu_acelite_arcache(mmi_0_GPU_ACELITE_ARCACHE),
        .if_mmi_ps_gpu_acelite_arctlchk0(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arctlchk0),
        .if_mmi_ps_gpu_acelite_arctlchk1(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arctlchk1),
        .if_mmi_ps_gpu_acelite_arctlchk2(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arctlchk2),
        .if_mmi_ps_gpu_acelite_ardomain(mmi_0_GPU_ACELITE_ARDOMAIN),
        .if_mmi_ps_gpu_acelite_arid(mmi_0_GPU_ACELITE_ARID),
        .if_mmi_ps_gpu_acelite_aridchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_aridchk),
        .if_mmi_ps_gpu_acelite_arlen(mmi_0_GPU_ACELITE_ARLEN),
        .if_mmi_ps_gpu_acelite_arlenchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arlenchk),
        .if_mmi_ps_gpu_acelite_arlock(mmi_0_GPU_ACELITE_ARLOCK),
        .if_mmi_ps_gpu_acelite_arprot(mmi_0_GPU_ACELITE_ARPROT),
        .if_mmi_ps_gpu_acelite_arqos(mmi_0_GPU_ACELITE_ARQOS),
        .if_mmi_ps_gpu_acelite_arready(mmi_0_GPU_ACELITE_ARREADY),
        .if_mmi_ps_gpu_acelite_arreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arreadychk),
        .if_mmi_ps_gpu_acelite_arsize(mmi_0_GPU_ACELITE_ARSIZE),
        .if_mmi_ps_gpu_acelite_arsnoop(mmi_0_GPU_ACELITE_ARSNOOP),
        .if_mmi_ps_gpu_acelite_aruser(mmi_0_GPU_ACELITE_ARUSER),
        .if_mmi_ps_gpu_acelite_aruserchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_aruserchk),
        .if_mmi_ps_gpu_acelite_arvalid(mmi_0_GPU_ACELITE_ARVALID),
        .if_mmi_ps_gpu_acelite_arvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_arvalidchk),
        .if_mmi_ps_gpu_acelite_awaddr(mmi_0_GPU_ACELITE_AWADDR),
        .if_mmi_ps_gpu_acelite_awaddrchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awaddrchk),
        .if_mmi_ps_gpu_acelite_awakeup(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awakeup),
        .if_mmi_ps_gpu_acelite_awakeupchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awakeupchk),
        .if_mmi_ps_gpu_acelite_awburst(mmi_0_GPU_ACELITE_AWBURST),
        .if_mmi_ps_gpu_acelite_awcache(mmi_0_GPU_ACELITE_AWCACHE),
        .if_mmi_ps_gpu_acelite_awctlchk0(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awctlchk0),
        .if_mmi_ps_gpu_acelite_awctlchk1(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awctlchk1),
        .if_mmi_ps_gpu_acelite_awctlchk2(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awctlchk2),
        .if_mmi_ps_gpu_acelite_awdomain(mmi_0_GPU_ACELITE_AWDOMAIN),
        .if_mmi_ps_gpu_acelite_awid(mmi_0_GPU_ACELITE_AWID),
        .if_mmi_ps_gpu_acelite_awidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awidchk),
        .if_mmi_ps_gpu_acelite_awlen(mmi_0_GPU_ACELITE_AWLEN),
        .if_mmi_ps_gpu_acelite_awlenchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awlenchk),
        .if_mmi_ps_gpu_acelite_awlock(mmi_0_GPU_ACELITE_AWLOCK),
        .if_mmi_ps_gpu_acelite_awprot(mmi_0_GPU_ACELITE_AWPROT),
        .if_mmi_ps_gpu_acelite_awqos(mmi_0_GPU_ACELITE_AWQOS),
        .if_mmi_ps_gpu_acelite_awready(mmi_0_GPU_ACELITE_AWREADY),
        .if_mmi_ps_gpu_acelite_awreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awreadychk),
        .if_mmi_ps_gpu_acelite_awsize(mmi_0_GPU_ACELITE_AWSIZE),
        .if_mmi_ps_gpu_acelite_awsnoop(mmi_0_GPU_ACELITE_AWSNOOP),
        .if_mmi_ps_gpu_acelite_awuser(mmi_0_GPU_ACELITE_AWUSER),
        .if_mmi_ps_gpu_acelite_awuserchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awuserchk),
        .if_mmi_ps_gpu_acelite_awvalid(mmi_0_GPU_ACELITE_AWVALID),
        .if_mmi_ps_gpu_acelite_awvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_awvalidchk),
        .if_mmi_ps_gpu_acelite_bid(mmi_0_GPU_ACELITE_BID),
        .if_mmi_ps_gpu_acelite_bidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_bidchk),
        .if_mmi_ps_gpu_acelite_bready(mmi_0_GPU_ACELITE_BREADY),
        .if_mmi_ps_gpu_acelite_breadychk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_breadychk),
        .if_mmi_ps_gpu_acelite_bresp(mmi_0_GPU_ACELITE_BRESP),
        .if_mmi_ps_gpu_acelite_brespchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_brespchk),
        .if_mmi_ps_gpu_acelite_bvalid(mmi_0_GPU_ACELITE_BVALID),
        .if_mmi_ps_gpu_acelite_bvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_bvalidchk),
        .if_mmi_ps_gpu_acelite_rdata(mmi_0_GPU_ACELITE_RDATA),
        .if_mmi_ps_gpu_acelite_rdatachk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rdatachk),
        .if_mmi_ps_gpu_acelite_rid(mmi_0_GPU_ACELITE_RID),
        .if_mmi_ps_gpu_acelite_ridchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_ridchk),
        .if_mmi_ps_gpu_acelite_rlast(mmi_0_GPU_ACELITE_RLAST),
        .if_mmi_ps_gpu_acelite_rlastchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rlastchk),
        .if_mmi_ps_gpu_acelite_rready(mmi_0_GPU_ACELITE_RREADY),
        .if_mmi_ps_gpu_acelite_rreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rreadychk),
        .if_mmi_ps_gpu_acelite_rresp(mmi_0_GPU_ACELITE_RRESP),
        .if_mmi_ps_gpu_acelite_rrespchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rrespchk),
        .if_mmi_ps_gpu_acelite_rvalid(mmi_0_GPU_ACELITE_RVALID),
        .if_mmi_ps_gpu_acelite_rvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_rvalidchk),
        .if_mmi_ps_gpu_acelite_wdata(mmi_0_GPU_ACELITE_WDATA),
        .if_mmi_ps_gpu_acelite_wdatachk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wdatachk),
        .if_mmi_ps_gpu_acelite_wlast(mmi_0_GPU_ACELITE_WLAST),
        .if_mmi_ps_gpu_acelite_wlastchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wlastchk),
        .if_mmi_ps_gpu_acelite_wready(mmi_0_GPU_ACELITE_WREADY),
        .if_mmi_ps_gpu_acelite_wreadychk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wreadychk),
        .if_mmi_ps_gpu_acelite_wstrb(mmi_0_GPU_ACELITE_WSTRB),
        .if_mmi_ps_gpu_acelite_wstrbchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wstrbchk),
        .if_mmi_ps_gpu_acelite_wvalid(mmi_0_GPU_ACELITE_WVALID),
        .if_mmi_ps_gpu_acelite_wvalidchk(ps11_0_IF_PS_MMI_if_mmi_ps_gpu_acelite_wvalidchk),
        .if_mmi_ps_isr_corr_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_corr_event),
        .if_mmi_ps_isr_dc_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_dc_cor_event),
        .if_mmi_ps_isr_dc_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_dc_misc_event),
        .if_mmi_ps_isr_dp_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_dp_misc_event),
        .if_mmi_ps_isr_gem_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_gem_cor_event),
        .if_mmi_ps_isr_gem_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_gem_misc_event),
        .if_mmi_ps_isr_gpu_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_gpu_cor_event),
        .if_mmi_ps_isr_gpu_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_gpu_misc_event),
        .if_mmi_ps_isr_hdcp_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_hdcp_misc_event),
        .if_mmi_ps_isr_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_misc_event),
        .if_mmi_ps_isr_pcie0_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie0_cor_event),
        .if_mmi_ps_isr_pcie0_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie0_misc_event),
        .if_mmi_ps_isr_pcie1_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie1_cor_event),
        .if_mmi_ps_isr_pcie1_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_pcie1_misc_event),
        .if_mmi_ps_isr_udh_cor_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_udh_cor_event),
        .if_mmi_ps_isr_udh_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_udh_misc_event),
        .if_mmi_ps_isr_uncorr_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_uncorr_event),
        .if_mmi_ps_isr_usbdrd_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_usbdrd_misc_event),
        .if_mmi_ps_isr_usbphy_misc_event(ps11_0_IF_PS_MMI_if_mmi_ps_isr_usbphy_misc_event),
        .if_mmi_ps_merged_axi_araddr(mmi_0_USB_GEM_AXI_ARADDR),
        .if_mmi_ps_merged_axi_arburst(mmi_0_USB_GEM_AXI_ARBURST),
        .if_mmi_ps_merged_axi_arcache(mmi_0_USB_GEM_AXI_ARCACHE),
        .if_mmi_ps_merged_axi_arid(mmi_0_USB_GEM_AXI_ARID),
        .if_mmi_ps_merged_axi_arlen(mmi_0_USB_GEM_AXI_ARLEN),
        .if_mmi_ps_merged_axi_arlock(mmi_0_USB_GEM_AXI_ARLOCK),
        .if_mmi_ps_merged_axi_arprot(mmi_0_USB_GEM_AXI_ARPROT),
        .if_mmi_ps_merged_axi_arqos(mmi_0_USB_GEM_AXI_ARQOS),
        .if_mmi_ps_merged_axi_arready(mmi_0_USB_GEM_AXI_ARREADY),
        .if_mmi_ps_merged_axi_arsize(mmi_0_USB_GEM_AXI_ARSIZE),
        .if_mmi_ps_merged_axi_aruser(mmi_0_USB_GEM_AXI_ARUSER),
        .if_mmi_ps_merged_axi_arvalid(mmi_0_USB_GEM_AXI_ARVALID),
        .if_mmi_ps_merged_axi_awaddr(mmi_0_USB_GEM_AXI_AWADDR),
        .if_mmi_ps_merged_axi_awburst(mmi_0_USB_GEM_AXI_AWBURST),
        .if_mmi_ps_merged_axi_awcache(mmi_0_USB_GEM_AXI_AWCACHE),
        .if_mmi_ps_merged_axi_awid(mmi_0_USB_GEM_AXI_AWID),
        .if_mmi_ps_merged_axi_awlen(mmi_0_USB_GEM_AXI_AWLEN),
        .if_mmi_ps_merged_axi_awlock(mmi_0_USB_GEM_AXI_AWLOCK),
        .if_mmi_ps_merged_axi_awprot(mmi_0_USB_GEM_AXI_AWPROT),
        .if_mmi_ps_merged_axi_awqos(mmi_0_USB_GEM_AXI_AWQOS),
        .if_mmi_ps_merged_axi_awready(mmi_0_USB_GEM_AXI_AWREADY),
        .if_mmi_ps_merged_axi_awsize(mmi_0_USB_GEM_AXI_AWSIZE),
        .if_mmi_ps_merged_axi_awuser(mmi_0_USB_GEM_AXI_AWUSER),
        .if_mmi_ps_merged_axi_awvalid(mmi_0_USB_GEM_AXI_AWVALID),
        .if_mmi_ps_merged_axi_bid(mmi_0_USB_GEM_AXI_BID),
        .if_mmi_ps_merged_axi_bready(mmi_0_USB_GEM_AXI_BREADY),
        .if_mmi_ps_merged_axi_bresp(mmi_0_USB_GEM_AXI_BRESP),
        .if_mmi_ps_merged_axi_buser(mmi_0_USB_GEM_AXI_BUSER),
        .if_mmi_ps_merged_axi_bvalid(mmi_0_USB_GEM_AXI_BVALID),
        .if_mmi_ps_merged_axi_rdata(mmi_0_USB_GEM_AXI_RDATA),
        .if_mmi_ps_merged_axi_rid(mmi_0_USB_GEM_AXI_RID),
        .if_mmi_ps_merged_axi_rlast(mmi_0_USB_GEM_AXI_RLAST),
        .if_mmi_ps_merged_axi_rready(mmi_0_USB_GEM_AXI_RREADY),
        .if_mmi_ps_merged_axi_rresp(mmi_0_USB_GEM_AXI_RRESP),
        .if_mmi_ps_merged_axi_ruser(mmi_0_USB_GEM_AXI_RUSER),
        .if_mmi_ps_merged_axi_rvalid(mmi_0_USB_GEM_AXI_RVALID),
        .if_mmi_ps_merged_axi_wdata(mmi_0_USB_GEM_AXI_WDATA),
        .if_mmi_ps_merged_axi_wlast(mmi_0_USB_GEM_AXI_WLAST),
        .if_mmi_ps_merged_axi_wready(mmi_0_USB_GEM_AXI_WREADY),
        .if_mmi_ps_merged_axi_wstrb(mmi_0_USB_GEM_AXI_WSTRB),
        .if_mmi_ps_merged_axi_wuser(mmi_0_USB_GEM_AXI_WUSER),
        .if_mmi_ps_merged_axi_wvalid(mmi_0_USB_GEM_AXI_WVALID),
        .if_mmi_ps_pcie_axi_araddr(mmi_0_PCIE_INBOUND_ARADDR),
        .if_mmi_ps_pcie_axi_arburst(mmi_0_PCIE_INBOUND_ARBURST),
        .if_mmi_ps_pcie_axi_arcache(mmi_0_PCIE_INBOUND_ARCACHE),
        .if_mmi_ps_pcie_axi_arid(mmi_0_PCIE_INBOUND_ARID),
        .if_mmi_ps_pcie_axi_arlen(mmi_0_PCIE_INBOUND_ARLEN),
        .if_mmi_ps_pcie_axi_arlock(mmi_0_PCIE_INBOUND_ARLOCK),
        .if_mmi_ps_pcie_axi_arprot(mmi_0_PCIE_INBOUND_ARPROT),
        .if_mmi_ps_pcie_axi_arqos(mmi_0_PCIE_INBOUND_ARQOS),
        .if_mmi_ps_pcie_axi_arready(mmi_0_PCIE_INBOUND_ARREADY),
        .if_mmi_ps_pcie_axi_arsize(mmi_0_PCIE_INBOUND_ARSIZE),
        .if_mmi_ps_pcie_axi_aruser(mmi_0_PCIE_INBOUND_ARUSER),
        .if_mmi_ps_pcie_axi_arvalid(mmi_0_PCIE_INBOUND_ARVALID),
        .if_mmi_ps_pcie_axi_awaddr(mmi_0_PCIE_INBOUND_AWADDR),
        .if_mmi_ps_pcie_axi_awburst(mmi_0_PCIE_INBOUND_AWBURST),
        .if_mmi_ps_pcie_axi_awcache(mmi_0_PCIE_INBOUND_AWCACHE),
        .if_mmi_ps_pcie_axi_awid(mmi_0_PCIE_INBOUND_AWID),
        .if_mmi_ps_pcie_axi_awlen(mmi_0_PCIE_INBOUND_AWLEN),
        .if_mmi_ps_pcie_axi_awlock(mmi_0_PCIE_INBOUND_AWLOCK),
        .if_mmi_ps_pcie_axi_awprot(mmi_0_PCIE_INBOUND_AWPROT),
        .if_mmi_ps_pcie_axi_awqos(mmi_0_PCIE_INBOUND_AWQOS),
        .if_mmi_ps_pcie_axi_awready(mmi_0_PCIE_INBOUND_AWREADY),
        .if_mmi_ps_pcie_axi_awsize(mmi_0_PCIE_INBOUND_AWSIZE),
        .if_mmi_ps_pcie_axi_awuser(mmi_0_PCIE_INBOUND_AWUSER),
        .if_mmi_ps_pcie_axi_awvalid(mmi_0_PCIE_INBOUND_AWVALID),
        .if_mmi_ps_pcie_axi_bid(mmi_0_PCIE_INBOUND_BID),
        .if_mmi_ps_pcie_axi_bready(mmi_0_PCIE_INBOUND_BREADY),
        .if_mmi_ps_pcie_axi_bresp(mmi_0_PCIE_INBOUND_BRESP),
        .if_mmi_ps_pcie_axi_buser(mmi_0_PCIE_INBOUND_BUSER),
        .if_mmi_ps_pcie_axi_bvalid(mmi_0_PCIE_INBOUND_BVALID),
        .if_mmi_ps_pcie_axi_rdata(mmi_0_PCIE_INBOUND_RDATA),
        .if_mmi_ps_pcie_axi_rid(mmi_0_PCIE_INBOUND_RID),
        .if_mmi_ps_pcie_axi_rlast(mmi_0_PCIE_INBOUND_RLAST),
        .if_mmi_ps_pcie_axi_rready(mmi_0_PCIE_INBOUND_RREADY),
        .if_mmi_ps_pcie_axi_rresp(mmi_0_PCIE_INBOUND_RRESP),
        .if_mmi_ps_pcie_axi_ruser(mmi_0_PCIE_INBOUND_RUSER),
        .if_mmi_ps_pcie_axi_rvalid(mmi_0_PCIE_INBOUND_RVALID),
        .if_mmi_ps_pcie_axi_wdata(mmi_0_PCIE_INBOUND_WDATA),
        .if_mmi_ps_pcie_axi_wlast(mmi_0_PCIE_INBOUND_WLAST),
        .if_mmi_ps_pcie_axi_wready(mmi_0_PCIE_INBOUND_WREADY),
        .if_mmi_ps_pcie_axi_wstrb(mmi_0_PCIE_INBOUND_WSTRB),
        .if_mmi_ps_pcie_axi_wuser(mmi_0_PCIE_INBOUND_WUSER),
        .if_mmi_ps_pcie_axi_wvalid(mmi_0_PCIE_INBOUND_WVALID),
        .if_pl_gtyp_fti64_dmonfiforeset(ps11_0_IF_PS_MMI_if_pl_gtyp_fti64_dmonfiforeset),
        .if_pl_gtyp_fti64_dmonitorout(ps11_0_IF_PS_MMI_if_pl_gtyp_fti64_dmonitorout),
        .if_ps_gtyp_hsdp_phyready(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_phyready),
        .if_ps_gtyp_hsdp_powerdown(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_powerdown),
        .if_ps_gtyp_hsdp_rxdata(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxdata),
        .if_ps_gtyp_hsdp_rxdatavalid(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxdatavalid),
        .if_ps_gtyp_hsdp_rxgearboxslip(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxgearboxslip),
        .if_ps_gtyp_hsdp_rxheader(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxheader),
        .if_ps_gtyp_hsdp_rxheadervalid(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxheadervalid),
        .if_ps_gtyp_hsdp_rxpcsreset(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxpcsreset),
        .if_ps_gtyp_hsdp_rxpolarity(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxpolarity),
        .if_ps_gtyp_hsdp_rxresetdone(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxresetdone),
        .if_ps_gtyp_hsdp_rxtermination(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_rxtermination),
        .if_ps_gtyp_hsdp_txdata(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txdata),
        .if_ps_gtyp_hsdp_txdeemph(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txdeemph),
        .if_ps_gtyp_hsdp_txheader(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txheader),
        .if_ps_gtyp_hsdp_txmaincursor(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txmaincursor),
        .if_ps_gtyp_hsdp_txmargin(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txmargin),
        .if_ps_gtyp_hsdp_txpostcursor(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txpostcursor),
        .if_ps_gtyp_hsdp_txprecursor(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txprecursor),
        .if_ps_gtyp_hsdp_txresetdone(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txresetdone),
        .if_ps_gtyp_hsdp_txsequence(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txsequence),
        .if_ps_gtyp_hsdp_txswing(ps11_0_IF_PS_MMI_if_ps_gtyp_hsdp_txswing),
        .if_ps_mmi_cfg_axi_araddr(ps11_0_CFG_AXI_ARADDR),
        .if_ps_mmi_cfg_axi_arburst(ps11_0_CFG_AXI_ARBURST),
        .if_ps_mmi_cfg_axi_arcache(ps11_0_CFG_AXI_ARCACHE),
        .if_ps_mmi_cfg_axi_arid(ps11_0_CFG_AXI_ARID),
        .if_ps_mmi_cfg_axi_arlen(ps11_0_CFG_AXI_ARLEN),
        .if_ps_mmi_cfg_axi_arprot(ps11_0_CFG_AXI_ARPROT),
        .if_ps_mmi_cfg_axi_arready(ps11_0_CFG_AXI_ARREADY),
        .if_ps_mmi_cfg_axi_arsize(ps11_0_CFG_AXI_ARSIZE),
        .if_ps_mmi_cfg_axi_aruser(ps11_0_CFG_AXI_ARUSER),
        .if_ps_mmi_cfg_axi_arvalid(ps11_0_CFG_AXI_ARVALID),
        .if_ps_mmi_cfg_axi_awaddr(ps11_0_CFG_AXI_AWADDR),
        .if_ps_mmi_cfg_axi_awburst(ps11_0_CFG_AXI_AWBURST),
        .if_ps_mmi_cfg_axi_awcache(ps11_0_CFG_AXI_AWCACHE),
        .if_ps_mmi_cfg_axi_awid(ps11_0_CFG_AXI_AWID),
        .if_ps_mmi_cfg_axi_awlen(ps11_0_CFG_AXI_AWLEN),
        .if_ps_mmi_cfg_axi_awprot(ps11_0_CFG_AXI_AWPROT),
        .if_ps_mmi_cfg_axi_awready(ps11_0_CFG_AXI_AWREADY),
        .if_ps_mmi_cfg_axi_awsize(ps11_0_CFG_AXI_AWSIZE),
        .if_ps_mmi_cfg_axi_awuser(ps11_0_CFG_AXI_AWUSER),
        .if_ps_mmi_cfg_axi_awvalid(ps11_0_CFG_AXI_AWVALID),
        .if_ps_mmi_cfg_axi_bid(ps11_0_CFG_AXI_BID),
        .if_ps_mmi_cfg_axi_bready(ps11_0_CFG_AXI_BREADY),
        .if_ps_mmi_cfg_axi_bresp(ps11_0_CFG_AXI_BRESP),
        .if_ps_mmi_cfg_axi_bvalid(ps11_0_CFG_AXI_BVALID),
        .if_ps_mmi_cfg_axi_rdata(ps11_0_CFG_AXI_RDATA),
        .if_ps_mmi_cfg_axi_rid(ps11_0_CFG_AXI_RID),
        .if_ps_mmi_cfg_axi_rlast(ps11_0_CFG_AXI_RLAST),
        .if_ps_mmi_cfg_axi_rready(ps11_0_CFG_AXI_RREADY),
        .if_ps_mmi_cfg_axi_rresp(ps11_0_CFG_AXI_RRESP),
        .if_ps_mmi_cfg_axi_ruser(ps11_0_CFG_AXI_RUSER),
        .if_ps_mmi_cfg_axi_rvalid(ps11_0_CFG_AXI_RVALID),
        .if_ps_mmi_cfg_axi_wdata(ps11_0_CFG_AXI_WDATA),
        .if_ps_mmi_cfg_axi_wlast(ps11_0_CFG_AXI_WLAST),
        .if_ps_mmi_cfg_axi_wready(ps11_0_CFG_AXI_WREADY),
        .if_ps_mmi_cfg_axi_wstrb(ps11_0_CFG_AXI_WSTRB),
        .if_ps_mmi_cfg_axi_wuser(ps11_0_CFG_AXI_WUSER),
        .if_ps_mmi_cfg_axi_wvalid(ps11_0_CFG_AXI_WVALID),
        .if_ps_mmi_pcie_axi_araddr(ps11_0_PCIE_OUTBOUND_ARADDR),
        .if_ps_mmi_pcie_axi_arburst(ps11_0_PCIE_OUTBOUND_ARBURST),
        .if_ps_mmi_pcie_axi_arcache(ps11_0_PCIE_OUTBOUND_ARCACHE),
        .if_ps_mmi_pcie_axi_arid(ps11_0_PCIE_OUTBOUND_ARID),
        .if_ps_mmi_pcie_axi_arlen(ps11_0_PCIE_OUTBOUND_ARLEN),
        .if_ps_mmi_pcie_axi_arlock(ps11_0_PCIE_OUTBOUND_ARLOCK),
        .if_ps_mmi_pcie_axi_arprot(ps11_0_PCIE_OUTBOUND_ARPROT),
        .if_ps_mmi_pcie_axi_arqos(ps11_0_PCIE_OUTBOUND_ARQOS),
        .if_ps_mmi_pcie_axi_arready(ps11_0_PCIE_OUTBOUND_ARREADY),
        .if_ps_mmi_pcie_axi_arsize(ps11_0_PCIE_OUTBOUND_ARSIZE),
        .if_ps_mmi_pcie_axi_aruser(ps11_0_PCIE_OUTBOUND_ARUSER),
        .if_ps_mmi_pcie_axi_arvalid(ps11_0_PCIE_OUTBOUND_ARVALID),
        .if_ps_mmi_pcie_axi_awaddr(ps11_0_PCIE_OUTBOUND_AWADDR),
        .if_ps_mmi_pcie_axi_awburst(ps11_0_PCIE_OUTBOUND_AWBURST),
        .if_ps_mmi_pcie_axi_awcache(ps11_0_PCIE_OUTBOUND_AWCACHE),
        .if_ps_mmi_pcie_axi_awid(ps11_0_PCIE_OUTBOUND_AWID),
        .if_ps_mmi_pcie_axi_awlen(ps11_0_PCIE_OUTBOUND_AWLEN),
        .if_ps_mmi_pcie_axi_awlock(ps11_0_PCIE_OUTBOUND_AWLOCK),
        .if_ps_mmi_pcie_axi_awprot(ps11_0_PCIE_OUTBOUND_AWPROT),
        .if_ps_mmi_pcie_axi_awqos(ps11_0_PCIE_OUTBOUND_AWQOS),
        .if_ps_mmi_pcie_axi_awready(ps11_0_PCIE_OUTBOUND_AWREADY),
        .if_ps_mmi_pcie_axi_awsize(ps11_0_PCIE_OUTBOUND_AWSIZE),
        .if_ps_mmi_pcie_axi_awuser(ps11_0_PCIE_OUTBOUND_AWUSER),
        .if_ps_mmi_pcie_axi_awvalid(ps11_0_PCIE_OUTBOUND_AWVALID),
        .if_ps_mmi_pcie_axi_bid(ps11_0_PCIE_OUTBOUND_BID),
        .if_ps_mmi_pcie_axi_bready(ps11_0_PCIE_OUTBOUND_BREADY),
        .if_ps_mmi_pcie_axi_bresp(ps11_0_PCIE_OUTBOUND_BRESP),
        .if_ps_mmi_pcie_axi_buser(ps11_0_PCIE_OUTBOUND_BUSER),
        .if_ps_mmi_pcie_axi_bvalid(ps11_0_PCIE_OUTBOUND_BVALID),
        .if_ps_mmi_pcie_axi_rdata(ps11_0_PCIE_OUTBOUND_RDATA),
        .if_ps_mmi_pcie_axi_rid(ps11_0_PCIE_OUTBOUND_RID),
        .if_ps_mmi_pcie_axi_rlast(ps11_0_PCIE_OUTBOUND_RLAST),
        .if_ps_mmi_pcie_axi_rready(ps11_0_PCIE_OUTBOUND_RREADY),
        .if_ps_mmi_pcie_axi_rresp(ps11_0_PCIE_OUTBOUND_RRESP),
        .if_ps_mmi_pcie_axi_ruser(ps11_0_PCIE_OUTBOUND_RUSER),
        .if_ps_mmi_pcie_axi_rvalid(ps11_0_PCIE_OUTBOUND_RVALID),
        .if_ps_mmi_pcie_axi_wdata(ps11_0_PCIE_OUTBOUND_WDATA),
        .if_ps_mmi_pcie_axi_wlast(ps11_0_PCIE_OUTBOUND_WLAST),
        .if_ps_mmi_pcie_axi_wready(ps11_0_PCIE_OUTBOUND_WREADY),
        .if_ps_mmi_pcie_axi_wstrb(ps11_0_PCIE_OUTBOUND_WSTRB),
        .if_ps_mmi_pcie_axi_wuser(ps11_0_PCIE_OUTBOUND_WUSER),
        .if_ps_mmi_pcie_axi_wvalid(ps11_0_PCIE_OUTBOUND_WVALID),
        .if_ps_mmi_pcsr_pcr_fabricen(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_fabricen),
        .if_ps_mmi_pcsr_pcr_holdstate(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_holdstate),
        .if_ps_mmi_pcsr_pcr_initstate(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_initstate),
        .if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr),
        .if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone),
        .if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass),
        .if_ps_mmi_pcsr_pcr_mmi_other_scanclr(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_other_scanclr),
        .if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone),
        .if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass(ps11_0_IF_PS_MMI_if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass),
        .lpd_axi_noc0_araddr(LPD_AXI_NOC0_araddr),
        .lpd_axi_noc0_arburst(LPD_AXI_NOC0_arburst),
        .lpd_axi_noc0_arcache(LPD_AXI_NOC0_arcache),
        .lpd_axi_noc0_arid(LPD_AXI_NOC0_arid),
        .lpd_axi_noc0_arlen(LPD_AXI_NOC0_arlen),
        .lpd_axi_noc0_arlock(LPD_AXI_NOC0_arlock),
        .lpd_axi_noc0_arprot(LPD_AXI_NOC0_arprot),
        .lpd_axi_noc0_arqos(LPD_AXI_NOC0_arqos),
        .lpd_axi_noc0_arready(LPD_AXI_NOC0_arready),
        .lpd_axi_noc0_arsize(LPD_AXI_NOC0_arsize),
        .lpd_axi_noc0_aruser(LPD_AXI_NOC0_aruser),
        .lpd_axi_noc0_arvalid(LPD_AXI_NOC0_arvalid),
        .lpd_axi_noc0_awaddr(LPD_AXI_NOC0_awaddr),
        .lpd_axi_noc0_awburst(LPD_AXI_NOC0_awburst),
        .lpd_axi_noc0_awcache(LPD_AXI_NOC0_awcache),
        .lpd_axi_noc0_awid(LPD_AXI_NOC0_awid),
        .lpd_axi_noc0_awlen(LPD_AXI_NOC0_awlen),
        .lpd_axi_noc0_awlock(LPD_AXI_NOC0_awlock),
        .lpd_axi_noc0_awprot(LPD_AXI_NOC0_awprot),
        .lpd_axi_noc0_awqos(LPD_AXI_NOC0_awqos),
        .lpd_axi_noc0_awready(LPD_AXI_NOC0_awready),
        .lpd_axi_noc0_awsize(LPD_AXI_NOC0_awsize),
        .lpd_axi_noc0_awuser(LPD_AXI_NOC0_awuser),
        .lpd_axi_noc0_awvalid(LPD_AXI_NOC0_awvalid),
        .lpd_axi_noc0_bid(LPD_AXI_NOC0_bid),
        .lpd_axi_noc0_bready(LPD_AXI_NOC0_bready),
        .lpd_axi_noc0_bresp(LPD_AXI_NOC0_bresp),
        .lpd_axi_noc0_bvalid(LPD_AXI_NOC0_bvalid),
        .lpd_axi_noc0_clk(lpd_axi_noc0_clk),
        .lpd_axi_noc0_rdata(LPD_AXI_NOC0_rdata),
        .lpd_axi_noc0_rid(LPD_AXI_NOC0_rid),
        .lpd_axi_noc0_rlast(LPD_AXI_NOC0_rlast),
        .lpd_axi_noc0_rready(LPD_AXI_NOC0_rready),
        .lpd_axi_noc0_rresp(LPD_AXI_NOC0_rresp),
        .lpd_axi_noc0_rvalid(LPD_AXI_NOC0_rvalid),
        .lpd_axi_noc0_wdata(LPD_AXI_NOC0_wdata),
        .lpd_axi_noc0_wlast(LPD_AXI_NOC0_wlast),
        .lpd_axi_noc0_wready(LPD_AXI_NOC0_wready),
        .lpd_axi_noc0_wstrb(LPD_AXI_NOC0_wstrb),
        .lpd_axi_noc0_wvalid(LPD_AXI_NOC0_wvalid),
        .lpd_mmi_switch_timeout_cnt(ps11_0_IF_PS_MMI_lpd_mmi_switch_timeout_cnt),
        .mmi_ps_mdc(ps11_0_IF_PS_MMI_mmi_ps_mdc),
        .mmi_ps_mdio_en(ps11_0_IF_PS_MMI_mmi_ps_mdio_en),
        .mmi_ps_mdio_out(ps11_0_IF_PS_MMI_mmi_ps_mdio_out),
        .mmi_rclk_0(ps11_0_IF_PS_MMI_mmi_rclk_0),
        .pcie0_perst_n(ps11_0_IF_PS_MMI_pcie0_perst_n),
        .pcie1_perst_n(ps11_0_IF_PS_MMI_pcie1_perst_n),
        .pl0_ref_clk(pl0_ref_clk),
        .pl0_resetn(pl0_resetn),
        .pl_ps_mmi_irq0(ps11_0_pl_ps_mmi_irq0),
        .pl_ps_mmi_irq1(ps11_0_pl_ps_mmi_irq1),
        .pmc_axi_noc0_araddr(PMC_AXI_NOC0_araddr),
        .pmc_axi_noc0_arburst(PMC_AXI_NOC0_arburst),
        .pmc_axi_noc0_arcache(PMC_AXI_NOC0_arcache),
        .pmc_axi_noc0_arid(PMC_AXI_NOC0_arid),
        .pmc_axi_noc0_arlen(PMC_AXI_NOC0_arlen),
        .pmc_axi_noc0_arlock(PMC_AXI_NOC0_arlock),
        .pmc_axi_noc0_arprot(PMC_AXI_NOC0_arprot),
        .pmc_axi_noc0_arqos(PMC_AXI_NOC0_arqos),
        .pmc_axi_noc0_arready(PMC_AXI_NOC0_arready),
        .pmc_axi_noc0_arregion(PMC_AXI_NOC0_arregion),
        .pmc_axi_noc0_arsize(PMC_AXI_NOC0_arsize),
        .pmc_axi_noc0_aruser(PMC_AXI_NOC0_aruser),
        .pmc_axi_noc0_arvalid(PMC_AXI_NOC0_arvalid),
        .pmc_axi_noc0_awaddr(PMC_AXI_NOC0_awaddr),
        .pmc_axi_noc0_awburst(PMC_AXI_NOC0_awburst),
        .pmc_axi_noc0_awcache(PMC_AXI_NOC0_awcache),
        .pmc_axi_noc0_awid(PMC_AXI_NOC0_awid),
        .pmc_axi_noc0_awlen(PMC_AXI_NOC0_awlen),
        .pmc_axi_noc0_awlock(PMC_AXI_NOC0_awlock),
        .pmc_axi_noc0_awprot(PMC_AXI_NOC0_awprot),
        .pmc_axi_noc0_awqos(PMC_AXI_NOC0_awqos),
        .pmc_axi_noc0_awready(PMC_AXI_NOC0_awready),
        .pmc_axi_noc0_awregion(PMC_AXI_NOC0_awregion),
        .pmc_axi_noc0_awsize(PMC_AXI_NOC0_awsize),
        .pmc_axi_noc0_awuser(PMC_AXI_NOC0_awuser),
        .pmc_axi_noc0_awvalid(PMC_AXI_NOC0_awvalid),
        .pmc_axi_noc0_bid(PMC_AXI_NOC0_bid),
        .pmc_axi_noc0_bready(PMC_AXI_NOC0_bready),
        .pmc_axi_noc0_bresp(PMC_AXI_NOC0_bresp),
        .pmc_axi_noc0_buser(PMC_AXI_NOC0_buser),
        .pmc_axi_noc0_bvalid(PMC_AXI_NOC0_bvalid),
        .pmc_axi_noc0_clk(pmc_axi_noc0_clk),
        .pmc_axi_noc0_rdata(PMC_AXI_NOC0_rdata),
        .pmc_axi_noc0_rid(PMC_AXI_NOC0_rid),
        .pmc_axi_noc0_rlast(PMC_AXI_NOC0_rlast),
        .pmc_axi_noc0_rready(PMC_AXI_NOC0_rready),
        .pmc_axi_noc0_rresp(PMC_AXI_NOC0_rresp),
        .pmc_axi_noc0_ruser(PMC_AXI_NOC0_ruser),
        .pmc_axi_noc0_rvalid(PMC_AXI_NOC0_rvalid),
        .pmc_axi_noc0_wdata(PMC_AXI_NOC0_wdata),
        .pmc_axi_noc0_wid(PMC_AXI_NOC0_wid),
        .pmc_axi_noc0_wlast(PMC_AXI_NOC0_wlast),
        .pmc_axi_noc0_wready(PMC_AXI_NOC0_wready),
        .pmc_axi_noc0_wstrb(PMC_AXI_NOC0_wstrb),
        .pmc_axi_noc0_wuser(PMC_AXI_NOC0_wuser),
        .pmc_axi_noc0_wvalid(PMC_AXI_NOC0_wvalid),
        .ps_axi_cfg_clk(ps11_0_ps_axi_cfg_clk),
        .ps_gem_tsu_rstn(ps11_0_IF_PS_MMI_ps_gem_tsu_rstn),
        .ps_gt_hsdp_pipeclk(ps11_0_IF_PS_MMI_ps_gt_hsdp_pipeclk),
        .ps_gt_hsdp_rxusrclk(ps11_0_IF_PS_MMI_ps_gt_hsdp_rxusrclk),
        .ps_mmi_dbg_raw_rst_n(ps11_0_IF_PS_MMI_ps_mmi_dbg_raw_rst_n),
        .ps_mmi_dc_t10mode_clk(ps11_0_IF_PS_MMI_ps_mmi_dc_t10mode_clk),
        .ps_mmi_dc_t10mode_i2s_clk(ps11_0_IF_PS_MMI_ps_mmi_dc_t10mode_i2s_clk),
        .ps_mmi_ext_tsu_timer(ps11_0_IF_PS_MMI_ps_mmi_ext_tsu_timer),
        .ps_mmi_mdio_in(ps11_0_IF_PS_MMI_ps_mmi_mdio_in),
        .ps_mmi_mio_dp_sink_hpd_i(ps11_0_IF_PS_MMI_ps_mmi_mio_dp_sink_hpd_i),
        .ps_mmi_ref_clk(ps11_0_ps_mmi_ref_clk),
        .ps_mmi_stc_100mhz_clk(ps11_0_ps_mmi_stc_100mhz_clk),
        .ps_mmi_stc_cnt_load(ps11_0_IF_PS_MMI_ps_mmi_stc_cnt_load),
        .ps_mmi_sysmon_clk(ps11_0_ps_mmi_sysmon_clk),
        .ps_tsu_clk(ps11_0_ps_tsu_clk),
        .pspl_mmi_aux_ref_clk(ps11_0_pspl_mmi_aux_ref_clk),
        .pspl_mmi_gem_tsu_inc_ctrl(ps11_0_IF_PS_MMI_pspl_mmi_gem_tsu_inc_ctrl),
        .pspl_mmi_gt_fti_dmonitor_clk(ps11_0_pspl_mmi_gt_fti_dmonitor_clk));
endmodule
