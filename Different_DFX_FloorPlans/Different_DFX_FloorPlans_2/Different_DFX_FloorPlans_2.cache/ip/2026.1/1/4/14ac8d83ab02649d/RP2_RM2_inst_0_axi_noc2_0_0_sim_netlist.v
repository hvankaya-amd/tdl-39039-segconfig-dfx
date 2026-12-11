// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Nov  3 05:24:39 2026
// Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ RP2_RM2_inst_0_axi_noc2_0_0_sim_netlist.v
// Design      : RP2_RM2_inst_0_axi_noc2_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc2ve3858-ssva2112-2MP-e-S
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "RP2_RM2_inst_0_axi_noc2_0_0,bd_32f6,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "bd_32f6,Vivado 2026.1" *) 
(* NotValidForBitStream *)
(* \DesignAttr:segmented_configuration  *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (S00_AXI_awaddr,
    S00_AXI_awlen,
    S00_AXI_awsize,
    S00_AXI_awburst,
    S00_AXI_awlock,
    S00_AXI_awcache,
    S00_AXI_awprot,
    S00_AXI_awregion,
    S00_AXI_awqos,
    S00_AXI_awvalid,
    S00_AXI_awready,
    S00_AXI_wdata,
    S00_AXI_wstrb,
    S00_AXI_wlast,
    S00_AXI_wvalid,
    S00_AXI_wready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_bready,
    S00_AXI_araddr,
    S00_AXI_arlen,
    S00_AXI_arsize,
    S00_AXI_arburst,
    S00_AXI_arlock,
    S00_AXI_arcache,
    S00_AXI_arprot,
    S00_AXI_arregion,
    S00_AXI_arqos,
    S00_AXI_arvalid,
    S00_AXI_arready,
    S00_AXI_rdata,
    S00_AXI_rresp,
    S00_AXI_rlast,
    S00_AXI_rvalid,
    S00_AXI_rready,
    M00_INI_internoc,
    aclk0,
    S00_AXI_arid,
    S00_AXI_awid,
    S00_AXI_awuser,
    S00_AXI_bid,
    S00_AXI_rid);
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, DATA_WIDTH 32, PROTOCOL AXI4, FREQ_HZ 333329987, ID_WIDTH 1, ADDR_WIDTH 64, AWUSER_WIDTH 8, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, CONNECTIONS M00_INI {read_bw {500} write_bw {500} }, WRITE_BUFFER_SIZE 80, MY_CATEGORY noc, CATEGORY pl" *) input [63:0]S00_AXI_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWLEN" *) input [7:0]S00_AXI_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWSIZE" *) input [2:0]S00_AXI_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWBURST" *) input [1:0]S00_AXI_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWLOCK" *) input [0:0]S00_AXI_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWCACHE" *) input [3:0]S00_AXI_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]S00_AXI_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREGION" *) input [3:0]S00_AXI_awregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWQOS" *) input [3:0]S00_AXI_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input [0:0]S00_AXI_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output [0:0]S00_AXI_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]S00_AXI_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]S00_AXI_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WLAST" *) input [0:0]S00_AXI_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input [0:0]S00_AXI_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output [0:0]S00_AXI_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]S00_AXI_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output [0:0]S00_AXI_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input [0:0]S00_AXI_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [63:0]S00_AXI_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARLEN" *) input [7:0]S00_AXI_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARSIZE" *) input [2:0]S00_AXI_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARBURST" *) input [1:0]S00_AXI_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARLOCK" *) input [0:0]S00_AXI_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARCACHE" *) input [3:0]S00_AXI_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]S00_AXI_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREGION" *) input [3:0]S00_AXI_arregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARQOS" *) input [3:0]S00_AXI_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input [0:0]S00_AXI_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output [0:0]S00_AXI_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]S00_AXI_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]S00_AXI_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RLAST" *) output [0:0]S00_AXI_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output [0:0]S00_AXI_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) input [0:0]S00_AXI_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:inimm:1.0 M00_INI INTERNOC" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_INI, ADDR_WIDTH 64, INI_STRATEGY driver, COMPUTED_STRATEGY driver, WRITE_BUFFER_SIZE 80, NOC_ID -1, MY_CATEGORY pl" *) output [0:0]M00_INI_internoc;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.aclk0 CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.aclk0, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, ASSOCIATED_BUSIF S00_AXI, INSERT_VIP 0" *) input aclk0;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARID" *) input [0:0]S00_AXI_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWID" *) input [0:0]S00_AXI_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWUSER" *) input [7:0]S00_AXI_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BID" *) output [0:0]S00_AXI_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RID" *) output [0:0]S00_AXI_rid;

  wire [0:0]M00_INI_internoc;
  wire [63:0]S00_AXI_araddr;
  wire [1:0]S00_AXI_arburst;
  wire [3:0]S00_AXI_arcache;
  wire [0:0]S00_AXI_arid;
  wire [7:0]S00_AXI_arlen;
  wire [0:0]S00_AXI_arlock;
  wire [2:0]S00_AXI_arprot;
  wire [3:0]S00_AXI_arqos;
  wire [0:0]S00_AXI_arready;
  wire [3:0]S00_AXI_arregion;
  wire [2:0]S00_AXI_arsize;
  wire [0:0]S00_AXI_arvalid;
  wire [63:0]S00_AXI_awaddr;
  wire [1:0]S00_AXI_awburst;
  wire [3:0]S00_AXI_awcache;
  wire [0:0]S00_AXI_awid;
  wire [7:0]S00_AXI_awlen;
  wire [0:0]S00_AXI_awlock;
  wire [2:0]S00_AXI_awprot;
  wire [3:0]S00_AXI_awqos;
  wire [0:0]S00_AXI_awready;
  wire [3:0]S00_AXI_awregion;
  wire [2:0]S00_AXI_awsize;
  wire [7:0]S00_AXI_awuser;
  wire [0:0]S00_AXI_awvalid;
  wire [0:0]S00_AXI_bid;
  wire [0:0]S00_AXI_bready;
  wire [1:0]S00_AXI_bresp;
  wire [0:0]S00_AXI_bvalid;
  wire [31:0]S00_AXI_rdata;
  wire [0:0]S00_AXI_rid;
  wire [0:0]S00_AXI_rlast;
  wire [0:0]S00_AXI_rready;
  wire [1:0]S00_AXI_rresp;
  wire [0:0]S00_AXI_rvalid;
  wire [31:0]S00_AXI_wdata;
  wire [0:0]S00_AXI_wlast;
  wire [0:0]S00_AXI_wready;
  wire [3:0]S00_AXI_wstrb;
  wire [0:0]S00_AXI_wvalid;
  wire aclk0;

  (* HW_HANDOFF = "RP2_RM2_inst_0_axi_noc2_0_0.hwdef" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6 inst
       (.M00_INI_internoc(M00_INI_internoc),
        .S00_AXI_araddr(S00_AXI_araddr),
        .S00_AXI_arburst(S00_AXI_arburst),
        .S00_AXI_arcache(S00_AXI_arcache),
        .S00_AXI_arid(S00_AXI_arid),
        .S00_AXI_arlen(S00_AXI_arlen),
        .S00_AXI_arlock(S00_AXI_arlock),
        .S00_AXI_arprot(S00_AXI_arprot),
        .S00_AXI_arqos(S00_AXI_arqos),
        .S00_AXI_arready(S00_AXI_arready),
        .S00_AXI_arregion(S00_AXI_arregion),
        .S00_AXI_arsize(S00_AXI_arsize),
        .S00_AXI_arvalid(S00_AXI_arvalid),
        .S00_AXI_awaddr(S00_AXI_awaddr),
        .S00_AXI_awburst(S00_AXI_awburst),
        .S00_AXI_awcache(S00_AXI_awcache),
        .S00_AXI_awid(S00_AXI_awid),
        .S00_AXI_awlen(S00_AXI_awlen),
        .S00_AXI_awlock(S00_AXI_awlock),
        .S00_AXI_awprot(S00_AXI_awprot),
        .S00_AXI_awqos(S00_AXI_awqos),
        .S00_AXI_awready(S00_AXI_awready),
        .S00_AXI_awregion(S00_AXI_awregion),
        .S00_AXI_awsize(S00_AXI_awsize),
        .S00_AXI_awuser(S00_AXI_awuser),
        .S00_AXI_awvalid(S00_AXI_awvalid),
        .S00_AXI_bid(S00_AXI_bid),
        .S00_AXI_bready(S00_AXI_bready),
        .S00_AXI_bresp(S00_AXI_bresp),
        .S00_AXI_bvalid(S00_AXI_bvalid),
        .S00_AXI_rdata(S00_AXI_rdata),
        .S00_AXI_rid(S00_AXI_rid),
        .S00_AXI_rlast(S00_AXI_rlast),
        .S00_AXI_rready(S00_AXI_rready),
        .S00_AXI_rresp(S00_AXI_rresp),
        .S00_AXI_rvalid(S00_AXI_rvalid),
        .S00_AXI_wdata(S00_AXI_wdata),
        .S00_AXI_wlast(S00_AXI_wlast),
        .S00_AXI_wready(S00_AXI_wready),
        .S00_AXI_wstrb(S00_AXI_wstrb),
        .S00_AXI_wvalid(S00_AXI_wvalid),
        .aclk0(aclk0));
endmodule

(* HW_HANDOFF = "RP2_RM2_inst_0_axi_noc2_0_0.hwdef" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6
   (M00_INI_internoc,
    S00_AXI_araddr,
    S00_AXI_arburst,
    S00_AXI_arcache,
    S00_AXI_arid,
    S00_AXI_arlen,
    S00_AXI_arlock,
    S00_AXI_arprot,
    S00_AXI_arqos,
    S00_AXI_arready,
    S00_AXI_arregion,
    S00_AXI_arsize,
    S00_AXI_arvalid,
    S00_AXI_awaddr,
    S00_AXI_awburst,
    S00_AXI_awcache,
    S00_AXI_awid,
    S00_AXI_awlen,
    S00_AXI_awlock,
    S00_AXI_awprot,
    S00_AXI_awqos,
    S00_AXI_awready,
    S00_AXI_awregion,
    S00_AXI_awsize,
    S00_AXI_awuser,
    S00_AXI_awvalid,
    S00_AXI_bid,
    S00_AXI_bready,
    S00_AXI_bresp,
    S00_AXI_bvalid,
    S00_AXI_rdata,
    S00_AXI_rid,
    S00_AXI_rlast,
    S00_AXI_rready,
    S00_AXI_rresp,
    S00_AXI_rvalid,
    S00_AXI_wdata,
    S00_AXI_wlast,
    S00_AXI_wready,
    S00_AXI_wstrb,
    S00_AXI_wvalid,
    aclk0);
  (* X_INTERFACE_INFO = "xilinx.com:interface:inimm:1.0 M00_INI INTERNOC" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_INI, ADDR_WIDTH 64, COMPUTED_STRATEGY driver, INI_STRATEGY driver, MY_CATEGORY pl, NOC_ID -1, WRITE_BUFFER_SIZE 80" *) output [0:0]M00_INI_internoc;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, ADDR_WIDTH 64, ARUSER_WIDTH 0, AWUSER_WIDTH 8, BUSER_WIDTH 0, CATEGORY pl, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, CONNECTIONS M00_INI {read_bw {500} write_bw {500} }, DATA_WIDTH 32, FREQ_HZ 333329987, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 1, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 1, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY noc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, SUPPORTS_NARROW_BURST 1, WRITE_BUFFER_SIZE 80, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT" *) input [63:0]S00_AXI_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARBURST" *) input [1:0]S00_AXI_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARCACHE" *) input [3:0]S00_AXI_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARID" *) input [0:0]S00_AXI_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARLEN" *) input [7:0]S00_AXI_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARLOCK" *) input [0:0]S00_AXI_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]S00_AXI_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARQOS" *) input [3:0]S00_AXI_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output [0:0]S00_AXI_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREGION" *) input [3:0]S00_AXI_arregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARSIZE" *) input [2:0]S00_AXI_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input [0:0]S00_AXI_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) input [63:0]S00_AXI_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWBURST" *) input [1:0]S00_AXI_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWCACHE" *) input [3:0]S00_AXI_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWID" *) input [0:0]S00_AXI_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWLEN" *) input [7:0]S00_AXI_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWLOCK" *) input [0:0]S00_AXI_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]S00_AXI_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWQOS" *) input [3:0]S00_AXI_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output [0:0]S00_AXI_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREGION" *) input [3:0]S00_AXI_awregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWSIZE" *) input [2:0]S00_AXI_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWUSER" *) input [7:0]S00_AXI_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input [0:0]S00_AXI_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BID" *) output [0:0]S00_AXI_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input [0:0]S00_AXI_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]S00_AXI_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output [0:0]S00_AXI_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]S00_AXI_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RID" *) output [0:0]S00_AXI_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RLAST" *) output [0:0]S00_AXI_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) input [0:0]S00_AXI_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]S00_AXI_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output [0:0]S00_AXI_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]S00_AXI_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WLAST" *) input [0:0]S00_AXI_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output [0:0]S00_AXI_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]S00_AXI_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input [0:0]S00_AXI_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK0, ASSOCIATED_BUSIF S00_AXI, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk0;

  wire \<const0> ;
  wire [63:0]S00_AXI_araddr;
  wire [1:0]S00_AXI_arburst;
  wire [3:0]S00_AXI_arcache;
  wire [0:0]S00_AXI_arid;
  wire [7:0]S00_AXI_arlen;
  wire [0:0]S00_AXI_arlock;
  wire [2:0]S00_AXI_arprot;
  wire [3:0]S00_AXI_arqos;
  wire [0:0]S00_AXI_arready;
  wire [3:0]S00_AXI_arregion;
  wire [2:0]S00_AXI_arsize;
  wire [0:0]S00_AXI_arvalid;
  wire [63:0]S00_AXI_awaddr;
  wire [1:0]S00_AXI_awburst;
  wire [3:0]S00_AXI_awcache;
  wire [0:0]S00_AXI_awid;
  wire [7:0]S00_AXI_awlen;
  wire [0:0]S00_AXI_awlock;
  wire [2:0]S00_AXI_awprot;
  wire [3:0]S00_AXI_awqos;
  wire [0:0]S00_AXI_awready;
  wire [3:0]S00_AXI_awregion;
  wire [2:0]S00_AXI_awsize;
  wire [7:0]S00_AXI_awuser;
  wire [0:0]S00_AXI_awvalid;
  wire [0:0]S00_AXI_bid;
  wire [0:0]S00_AXI_bready;
  wire [1:0]S00_AXI_bresp;
  wire [0:0]S00_AXI_bvalid;
  wire [31:0]S00_AXI_rdata;
  wire [0:0]S00_AXI_rid;
  wire [0:0]S00_AXI_rlast;
  wire [0:0]S00_AXI_rready;
  wire [1:0]S00_AXI_rresp;
  wire [0:0]S00_AXI_rvalid;
  wire [31:0]S00_AXI_wdata;
  wire [0:0]S00_AXI_wlast;
  wire [0:0]S00_AXI_wready;
  wire [3:0]S00_AXI_wstrb;
  wire [0:0]S00_AXI_wvalid;
  wire aclk0;
  wire NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED;
  wire NLW_S00_AXI_nmu_NMU_UNCONNECTED;
  wire [7:0]NLW_S00_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED;
  wire [181:0]NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED;
  wire [7:0]NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED;

  assign M00_INI_internoc[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* CHECK_LICENSE_TYPE = "noc2_nmu_0,noc_nmu_v1_0_0,{}" *) 
  (* DONT_TOUCH *) 
  (* DowngradeIPIdentifiedWarnings = "yes" *) 
  (* X_CORE_INFO = "noc2_nmu_v1_0_4_0,Vivado 2018.1.0" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0 S00_AXI_nmu
       (.IF_NOC_AXI_ARADDR(S00_AXI_araddr),
        .IF_NOC_AXI_ARBURST(S00_AXI_arburst),
        .IF_NOC_AXI_ARCACHE(S00_AXI_arcache),
        .IF_NOC_AXI_ARID(S00_AXI_arid),
        .IF_NOC_AXI_ARLEN(S00_AXI_arlen),
        .IF_NOC_AXI_ARLOCK(S00_AXI_arlock),
        .IF_NOC_AXI_ARPROT(S00_AXI_arprot),
        .IF_NOC_AXI_ARQOS(S00_AXI_arqos),
        .IF_NOC_AXI_ARREADY(S00_AXI_arready),
        .IF_NOC_AXI_ARREGION(S00_AXI_arregion),
        .IF_NOC_AXI_ARSIZE(S00_AXI_arsize),
        .IF_NOC_AXI_ARVALID(S00_AXI_arvalid),
        .IF_NOC_AXI_AWADDR(S00_AXI_awaddr),
        .IF_NOC_AXI_AWBURST(S00_AXI_awburst),
        .IF_NOC_AXI_AWCACHE(S00_AXI_awcache),
        .IF_NOC_AXI_AWID(S00_AXI_awid),
        .IF_NOC_AXI_AWLEN(S00_AXI_awlen),
        .IF_NOC_AXI_AWLOCK(S00_AXI_awlock),
        .IF_NOC_AXI_AWPROT(S00_AXI_awprot),
        .IF_NOC_AXI_AWQOS(S00_AXI_awqos),
        .IF_NOC_AXI_AWREADY(S00_AXI_awready),
        .IF_NOC_AXI_AWREGION(S00_AXI_awregion),
        .IF_NOC_AXI_AWSIZE(S00_AXI_awsize),
        .IF_NOC_AXI_AWUSER(S00_AXI_awuser),
        .IF_NOC_AXI_AWVALID(S00_AXI_awvalid),
        .IF_NOC_AXI_BID(S00_AXI_bid),
        .IF_NOC_AXI_BREADY(S00_AXI_bready),
        .IF_NOC_AXI_BRESP(S00_AXI_bresp),
        .IF_NOC_AXI_BVALID(S00_AXI_bvalid),
        .IF_NOC_AXI_RDATA(S00_AXI_rdata),
        .IF_NOC_AXI_RID(S00_AXI_rid),
        .IF_NOC_AXI_RLAST(S00_AXI_rlast),
        .IF_NOC_AXI_RREADY(S00_AXI_rready),
        .IF_NOC_AXI_RRESP(S00_AXI_rresp),
        .IF_NOC_AXI_RVALID(S00_AXI_rvalid),
        .IF_NOC_AXI_WDATA(S00_AXI_wdata),
        .IF_NOC_AXI_WLAST(S00_AXI_wlast),
        .IF_NOC_AXI_WREADY(S00_AXI_wready),
        .IF_NOC_AXI_WSTRB(S00_AXI_wstrb),
        .IF_NOC_AXI_WVALID(S00_AXI_wvalid),
        .IF_NOC_NPP_IN_NOC_CREDIT_RDY(1'b0),
        .IF_NOC_NPP_IN_NOC_CREDIT_RETURN(NLW_S00_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED[7:0]),
        .IF_NOC_NPP_IN_NOC_FLIT({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .IF_NOC_NPP_IN_NOC_VALID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .IF_NOC_NPP_OUT_NOC_CREDIT_RDY(NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED),
        .IF_NOC_NPP_OUT_NOC_CREDIT_RETURN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .IF_NOC_NPP_OUT_NOC_FLIT(NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED[181:0]),
        .IF_NOC_NPP_OUT_NOC_VALID(NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED[7:0]),
        .NMU(NLW_S00_AXI_nmu_NMU_UNCONNECTED),
        .NMU_RD_DEST_MODE(1'b0),
        .NMU_WR_DEST_MODE(1'b0),
        .aclk(aclk0));
endmodule

(* CHECK_LICENSE_TYPE = "noc2_nmu_0,noc_nmu_v1_0_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "noc2_nmu_v1_0_4_0,Vivado 2018.1.0" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0
   (IF_NOC_AXI_WVALID,
    IF_NOC_AXI_WREADY,
    IF_NOC_AXI_WLAST,
    IF_NOC_AXI_AWID,
    IF_NOC_AXI_WDATA,
    IF_NOC_AXI_WSTRB,
    IF_NOC_AXI_ARREADY,
    IF_NOC_AXI_AWREADY,
    IF_NOC_AXI_BID,
    IF_NOC_AXI_BRESP,
    IF_NOC_AXI_BVALID,
    IF_NOC_AXI_RDATA,
    IF_NOC_AXI_RID,
    IF_NOC_AXI_RLAST,
    IF_NOC_AXI_RRESP,
    IF_NOC_AXI_RVALID,
    IF_NOC_AXI_ARADDR,
    IF_NOC_AXI_ARBURST,
    IF_NOC_AXI_ARCACHE,
    IF_NOC_AXI_ARID,
    IF_NOC_AXI_ARLEN,
    IF_NOC_AXI_ARLOCK,
    IF_NOC_AXI_ARPROT,
    IF_NOC_AXI_ARQOS,
    IF_NOC_AXI_ARREGION,
    IF_NOC_AXI_ARSIZE,
    IF_NOC_AXI_ARVALID,
    IF_NOC_AXI_AWADDR,
    IF_NOC_AXI_AWBURST,
    IF_NOC_AXI_AWCACHE,
    IF_NOC_AXI_AWLEN,
    IF_NOC_AXI_AWLOCK,
    IF_NOC_AXI_AWPROT,
    IF_NOC_AXI_AWQOS,
    IF_NOC_AXI_AWREGION,
    IF_NOC_AXI_AWSIZE,
    IF_NOC_AXI_AWUSER,
    IF_NOC_AXI_AWVALID,
    IF_NOC_AXI_BREADY,
    IF_NOC_AXI_RREADY,
    NMU_RD_DEST_MODE,
    NMU_WR_DEST_MODE,
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN,
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
    IF_NOC_NPP_OUT_NOC_FLIT,
    IF_NOC_NPP_OUT_NOC_VALID,
    aclk,
    IF_NOC_NPP_IN_NOC_CREDIT_RDY,
    IF_NOC_NPP_IN_NOC_FLIT,
    IF_NOC_NPP_IN_NOC_VALID,
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN,
    NMU);
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 WVALID" *) input IF_NOC_AXI_WVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 WREADY" *) output IF_NOC_AXI_WREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 WLAST" *) input [0:0]IF_NOC_AXI_WLAST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWID" *) input [0:0]IF_NOC_AXI_AWID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 WDATA" *) input [31:0]IF_NOC_AXI_WDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 WSTRB" *) input [3:0]IF_NOC_AXI_WSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARREADY" *) output IF_NOC_AXI_ARREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWREADY" *) output IF_NOC_AXI_AWREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 BID" *) output [0:0]IF_NOC_AXI_BID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 BRESP" *) output [1:0]IF_NOC_AXI_BRESP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 BVALID" *) output IF_NOC_AXI_BVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 RDATA" *) output [31:0]IF_NOC_AXI_RDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 RID" *) output [0:0]IF_NOC_AXI_RID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 RLAST" *) output [0:0]IF_NOC_AXI_RLAST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 RRESP" *) output [1:0]IF_NOC_AXI_RRESP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 RVALID" *) output IF_NOC_AXI_RVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARADDR" *) input [63:0]IF_NOC_AXI_ARADDR;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARBURST" *) input [1:0]IF_NOC_AXI_ARBURST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARCACHE" *) input [3:0]IF_NOC_AXI_ARCACHE;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARID" *) input [0:0]IF_NOC_AXI_ARID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARLEN" *) input [7:0]IF_NOC_AXI_ARLEN;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARLOCK" *) input [0:0]IF_NOC_AXI_ARLOCK;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARPROT" *) input [2:0]IF_NOC_AXI_ARPROT;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARQOS" *) input [3:0]IF_NOC_AXI_ARQOS;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARREGION" *) input [3:0]IF_NOC_AXI_ARREGION;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARSIZE" *) input [2:0]IF_NOC_AXI_ARSIZE;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARVALID" *) input IF_NOC_AXI_ARVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWADDR" *) input [63:0]IF_NOC_AXI_AWADDR;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWBURST" *) input [1:0]IF_NOC_AXI_AWBURST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWCACHE" *) input [3:0]IF_NOC_AXI_AWCACHE;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWLEN" *) input [7:0]IF_NOC_AXI_AWLEN;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWLOCK" *) input [0:0]IF_NOC_AXI_AWLOCK;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWPROT" *) input [2:0]IF_NOC_AXI_AWPROT;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWQOS" *) input [3:0]IF_NOC_AXI_AWQOS;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWREGION" *) input [3:0]IF_NOC_AXI_AWREGION;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWSIZE" *) input [2:0]IF_NOC_AXI_AWSIZE;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWUSER" *) input [7:0]IF_NOC_AXI_AWUSER;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 AWVALID" *) input IF_NOC_AXI_AWVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 BREADY" *) input IF_NOC_AXI_BREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 RREADY" *) input IF_NOC_AXI_RREADY;
  input NMU_RD_DEST_MODE;
  input NMU_WR_DEST_MODE;
  (* X_INTERFACE_INFO = "xilinx.com:interface:npp:1.0 SNPP CREDIT_RETURN" *) output [7:0]IF_NOC_NPP_IN_NOC_CREDIT_RETURN;
  (* X_INTERFACE_INFO = "xilinx.com:interface:npp:1.0 MNPP CREDIT_RDY" *) output IF_NOC_NPP_OUT_NOC_CREDIT_RDY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:npp:1.0 MNPP FLIT" *) output [181:0]IF_NOC_NPP_OUT_NOC_FLIT;
  (* X_INTERFACE_INFO = "xilinx.com:interface:npp:1.0 MNPP VALID" *) output [7:0]IF_NOC_NPP_OUT_NOC_VALID;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk aclk" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF SAXI4:SAXI_STREAM, FREQ_HZ 100000000, PHASE 0.000" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:npp:1.0 SNPP CREDIT_RDY" *) input IF_NOC_NPP_IN_NOC_CREDIT_RDY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:npp:1.0 SNPP FLIT" *) input [181:0]IF_NOC_NPP_IN_NOC_FLIT;
  (* X_INTERFACE_INFO = "xilinx.com:interface:npp:1.0 SNPP VALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME SNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false" *) input [7:0]IF_NOC_NPP_IN_NOC_VALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:npp:1.0 MNPP CREDIT_RETURN" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME MNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false" *) input [7:0]IF_NOC_NPP_OUT_NOC_CREDIT_RETURN;
  (* dont_touch = "true" *) output NMU;

  wire [63:0]IF_NOC_AXI_ARADDR;
  wire [1:0]IF_NOC_AXI_ARBURST;
  wire [3:0]IF_NOC_AXI_ARCACHE;
  wire [0:0]IF_NOC_AXI_ARID;
  wire [7:0]IF_NOC_AXI_ARLEN;
  wire [0:0]IF_NOC_AXI_ARLOCK;
  wire [2:0]IF_NOC_AXI_ARPROT;
  wire [3:0]IF_NOC_AXI_ARQOS;
  wire IF_NOC_AXI_ARREADY;
  wire [3:0]IF_NOC_AXI_ARREGION;
  wire [2:0]IF_NOC_AXI_ARSIZE;
  wire IF_NOC_AXI_ARVALID;
  wire [63:0]IF_NOC_AXI_AWADDR;
  wire [1:0]IF_NOC_AXI_AWBURST;
  wire [3:0]IF_NOC_AXI_AWCACHE;
  wire [0:0]IF_NOC_AXI_AWID;
  wire [7:0]IF_NOC_AXI_AWLEN;
  wire [0:0]IF_NOC_AXI_AWLOCK;
  wire [2:0]IF_NOC_AXI_AWPROT;
  wire [3:0]IF_NOC_AXI_AWQOS;
  wire IF_NOC_AXI_AWREADY;
  wire [3:0]IF_NOC_AXI_AWREGION;
  wire [2:0]IF_NOC_AXI_AWSIZE;
  wire [7:0]IF_NOC_AXI_AWUSER;
  wire IF_NOC_AXI_AWVALID;
  wire [0:0]IF_NOC_AXI_BID;
  wire IF_NOC_AXI_BREADY;
  wire [1:0]IF_NOC_AXI_BRESP;
  wire IF_NOC_AXI_BVALID;
  wire [31:0]IF_NOC_AXI_RDATA;
  wire [0:0]IF_NOC_AXI_RID;
  wire [0:0]IF_NOC_AXI_RLAST;
  wire IF_NOC_AXI_RREADY;
  wire [1:0]IF_NOC_AXI_RRESP;
  wire IF_NOC_AXI_RVALID;
  wire [31:0]IF_NOC_AXI_WDATA;
  wire [0:0]IF_NOC_AXI_WLAST;
  wire IF_NOC_AXI_WREADY;
  wire [3:0]IF_NOC_AXI_WSTRB;
  wire IF_NOC_AXI_WVALID;
  wire IF_NOC_NPP_IN_NOC_CREDIT_RDY;
  wire [7:0]IF_NOC_NPP_IN_NOC_CREDIT_RETURN;
  wire [181:0]IF_NOC_NPP_IN_NOC_FLIT;
  wire [7:0]IF_NOC_NPP_IN_NOC_VALID;
  wire IF_NOC_NPP_OUT_NOC_CREDIT_RDY;
  wire [7:0]IF_NOC_NPP_OUT_NOC_CREDIT_RETURN;
  wire [181:0]IF_NOC_NPP_OUT_NOC_FLIT;
  wire [7:0]IF_NOC_NPP_OUT_NOC_VALID;
  (* DONT_TOUCH *) wire NMU;
  wire NMU_RD_DEST_MODE;
  wire NMU_WR_DEST_MODE;
  wire aclk;

  (* REG_ADDR_DST0 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST1 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST10 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST11 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST12 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST13 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST14 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST15 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST16 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST17 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST18 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST19 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST2 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST20 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST21 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST22 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST23 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST24 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST25 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST26 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST27 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST28 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST29 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST3 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST30 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST31 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST4 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST5 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST6 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST7 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST8 = "18'b000000000000000000" *) 
  (* REG_ADDR_DST9 = "18'b000000000000000000" *) 
  (* REG_ADDR_ENABLE = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR0 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR1 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR10 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR11 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR12 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR13 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR14 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR15 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR16 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR17 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR18 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR19 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR2 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR20 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR21 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR22 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR23 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR24 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR25 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR26 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR27 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR28 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR29 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR3 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR30 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR31 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR4 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR5 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR6 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR7 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR8 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MADDR9 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK0 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK1 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK10 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK11 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK12 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK13 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK14 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK15 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK16 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK17 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK18 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK19 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK2 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK20 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK21 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK22 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK23 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK24 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK25 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK26 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK27 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK28 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK29 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK3 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK30 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK31 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK4 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK5 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK6 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK7 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK8 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_MASK9 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_REMAP = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR0 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR1 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR10 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR11 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR12 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR13 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR14 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR15 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR16 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR17 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR18 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR19 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR2 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR20 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR21 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR22 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR23 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR24 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR25 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR26 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR27 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR28 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR29 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR3 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR30 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR31 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR4 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR5 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR6 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR7 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR8 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADDR_RPADDR9 = "32'b00000000000000000000000000000000" *) 
  (* REG_ADR_MAP_CPM = "15'b000000000000000" *) 
  (* REG_ADR_MAP_FPD_AFI_FS_0 = "15'b000000000000000" *) 
  (* REG_ADR_MAP_FPD_AFI_FS_1 = "15'b000000000000000" *) 
  (* REG_ADR_MAP_FPD_GIC = "15'b000000000000000" *) 
  (* REG_ADR_MAP_HNIC = "15'b000000000000000" *) 
  (* REG_ADR_MAP_LPD_AFI_FS = "15'b000000000000000" *) 
  (* REG_ADR_MAP_ME_ARRAY_0 = "15'b000000000000000" *) 
  (* REG_ADR_MAP_ME_ARRAY_1 = "15'b000000000000000" *) 
  (* REG_ADR_MAP_ME_ARRAY_2 = "15'b000000000000000" *) 
  (* REG_ADR_MAP_ME_ARRAY_3 = "15'b000000000000000" *) 
  (* REG_ADR_MAP_OCM = "15'b000000000000000" *) 
  (* REG_ADR_MAP_PCIE = "15'b000000000000000" *) 
  (* REG_ADR_MAP_PMC = "15'b000000000000000" *) 
  (* REG_ADR_MAP_PMC_ALIAS_0 = "15'b000000000000000" *) 
  (* REG_ADR_MAP_PMC_ALIAS_1 = "15'b000000000000000" *) 
  (* REG_ADR_MAP_PMC_ALIAS_2 = "15'b000000000000000" *) 
  (* REG_ADR_MAP_PMC_ALIAS_3 = "15'b000000000000000" *) 
  (* REG_ADR_MAP_XPDS = "15'b000000000000000" *) 
  (* REG_ADR_MAP_XSPI = "15'b000000000000000" *) 
  (* REG_AFWS_EN = "1'b0" *) 
  (* REG_AFWS_INTR_EN = "1'b0" *) 
  (* REG_AFWS_TIMEOUT_ERR_EN = "4'b0000" *) 
  (* REG_AXI_NON_MOD_DISABLE = "1'b0" *) 
  (* REG_AXI_PAR_CHK = "2'b00" *) 
  (* REG_CHOPSIZE = "4'b1010" *) 
  (* REG_DDR_ADR_MAP0_0 = "32'b00000000000000000000000000000000" *) 
  (* REG_DDR_ADR_MAP0_1 = "6'b000001" *) 
  (* REG_DDR_ADR_MAP1_0 = "32'b00000000000000000000000000000000" *) 
  (* REG_DDR_ADR_MAP1_1 = "6'b000001" *) 
  (* REG_DDR_ADR_MAP2_0 = "32'b00000000000000000000000000000000" *) 
  (* REG_DDR_ADR_MAP2_1 = "6'b000001" *) 
  (* REG_DDR_ADR_MAP3_0 = "32'b00000000000000000000000000000000" *) 
  (* REG_DDR_ADR_MAP3_1 = "6'b000001" *) 
  (* REG_DDR_ADR_MAP4_0 = "32'b00000000000000000000000000000000" *) 
  (* REG_DDR_ADR_MAP4_1 = "6'b000001" *) 
  (* REG_DDR_ADR_MAP5_0 = "32'b00000000000000000000000000000000" *) 
  (* REG_DDR_ADR_MAP5_1 = "6'b000001" *) 
  (* REG_DDR_ADR_MAP6_0 = "32'b00000000000000000000000000000000" *) 
  (* REG_DDR_ADR_MAP6_1 = "6'b000001" *) 
  (* REG_DDR_ADR_MAP7_0 = "32'b00000000000000000000000000000000" *) 
  (* REG_DDR_ADR_MAP7_1 = "6'b000001" *) 
  (* REG_DDR_DST_MAP0 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP1 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP10 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP11 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP12 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP13 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP14 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP15 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP2 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP3 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP4 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP5 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP6 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP7 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP8 = "12'b000000000000" *) 
  (* REG_DDR_DST_MAP9 = "12'b000000000000" *) 
  (* REG_DWIDTH = "3'b100" *) 
  (* REG_ECC_CHK_EN = "1'b1" *) 
  (* REG_HBM_MAP_T0_CH0 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH1 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH10 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH11 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH12 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH13 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH14 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH15 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH2 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH3 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH4 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH5 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH6 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH7 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH8 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T0_CH9 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH0 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH1 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH10 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH11 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH12 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH13 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH14 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH15 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH2 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH3 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH4 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH5 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH6 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH7 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH8 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T1_CH9 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH0 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH1 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH10 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH11 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH12 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH13 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH14 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH15 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH2 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH3 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH4 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH5 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH6 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH7 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH8 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T2_CH9 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH0 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH1 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH10 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH11 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH12 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH13 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH14 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH15 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH2 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH3 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH4 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH5 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH6 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH7 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH8 = "15'b000000000000000" *) 
  (* REG_HBM_MAP_T3_CH9 = "15'b000000000000000" *) 
  (* REG_MODE_SELECT = "16'b0000000000000000" *) 
  (* REG_NMU_BYPASS_EN = "1'b0" *) 
  (* REG_OUTSTANDING_RD_TXN = "7'b1000000" *) 
  (* REG_OUTSTANDING_WR_TXN = "7'b1000000" *) 
  (* REG_PRIORITY = "2'b00" *) 
  (* REG_RD_AXPROT_SEL = "6'b000000" *) 
  (* REG_RD_RATE_CREDIT_DROP = "10'b0000000101" *) 
  (* REG_RD_RATE_CREDIT_LIMIT = "14'b00000100000000" *) 
  (* REG_RD_VCA_TOKEN0 = "8'b00010000" *) 
  (* REG_RESP_SRC_ID_MASK = "12'b000000000000" *) 
  (* REG_RPOISON_TO_SLVERR = "1'b0" *) 
  (* REG_RROB_RAM_SETTING = "9'b000010010" *) 
  (* REG_SMID_SEL = "20'b00000000000000000000" *) 
  (* REG_SRC = "12'b000000000000" *) 
  (* REG_TBASE_AXI_TIMEOUT = "4'b0001" *) 
  (* REG_TBASE_MODE_RLIMIT_RD = "3'b010" *) 
  (* REG_TBASE_MODE_RLIMIT_WR = "3'b010" *) 
  (* REG_TBASE_TRK_TIMEOUT = "4'b0001" *) 
  (* REG_USER_DST0 = "15'b000000000000000" *) 
  (* REG_USER_DST1 = "15'b000000000000000" *) 
  (* REG_USER_DST10 = "15'b000000000000000" *) 
  (* REG_USER_DST11 = "15'b000000000000000" *) 
  (* REG_USER_DST12 = "15'b000000000000000" *) 
  (* REG_USER_DST13 = "15'b000000000000000" *) 
  (* REG_USER_DST14 = "15'b000000000000000" *) 
  (* REG_USER_DST15 = "15'b000000000000000" *) 
  (* REG_USER_DST2 = "15'b000000000000000" *) 
  (* REG_USER_DST3 = "15'b000000000000000" *) 
  (* REG_USER_DST4 = "15'b000000000000000" *) 
  (* REG_USER_DST5 = "15'b000000000000000" *) 
  (* REG_USER_DST6 = "15'b000000000000000" *) 
  (* REG_USER_DST7 = "15'b000000000000000" *) 
  (* REG_USER_DST8 = "15'b000000000000000" *) 
  (* REG_USER_DST9 = "15'b000000000000000" *) 
  (* REG_USER_REMAP_CTRL = "1'b0" *) 
  (* REG_VC_MAP = "12'b011010001000" *) 
  (* REG_WBUF_LAUNCH_SIZE = "6'b010000" *) 
  (* REG_WBUF_RAM_SETTING = "9'b000010010" *) 
  (* REG_WR_AXPROT_SEL = "6'b000000" *) 
  (* REG_WR_RATE_CREDIT_DROP = "10'b0000000101" *) 
  (* REG_WR_RATE_CREDIT_LIMIT = "14'b00000100000000" *) 
  (* REG_WR_VCA_TOKEN0 = "8'b00010000" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top bd_32f6_S00_AXI_nmu_0_top_INST
       (.IF_NOC_AXI_ARADDR(IF_NOC_AXI_ARADDR),
        .IF_NOC_AXI_ARBURST(IF_NOC_AXI_ARBURST),
        .IF_NOC_AXI_ARCACHE(IF_NOC_AXI_ARCACHE),
        .IF_NOC_AXI_ARID(IF_NOC_AXI_ARID),
        .IF_NOC_AXI_ARLEN(IF_NOC_AXI_ARLEN),
        .IF_NOC_AXI_ARLOCK(IF_NOC_AXI_ARLOCK),
        .IF_NOC_AXI_ARPROT(IF_NOC_AXI_ARPROT),
        .IF_NOC_AXI_ARQOS(IF_NOC_AXI_ARQOS),
        .IF_NOC_AXI_ARREADY(IF_NOC_AXI_ARREADY),
        .IF_NOC_AXI_ARREGION(IF_NOC_AXI_ARREGION),
        .IF_NOC_AXI_ARSIZE(IF_NOC_AXI_ARSIZE),
        .IF_NOC_AXI_ARVALID(IF_NOC_AXI_ARVALID),
        .IF_NOC_AXI_AWADDR(IF_NOC_AXI_AWADDR),
        .IF_NOC_AXI_AWBURST(IF_NOC_AXI_AWBURST),
        .IF_NOC_AXI_AWCACHE(IF_NOC_AXI_AWCACHE),
        .IF_NOC_AXI_AWID(IF_NOC_AXI_AWID),
        .IF_NOC_AXI_AWLEN(IF_NOC_AXI_AWLEN),
        .IF_NOC_AXI_AWLOCK(IF_NOC_AXI_AWLOCK),
        .IF_NOC_AXI_AWPROT(IF_NOC_AXI_AWPROT),
        .IF_NOC_AXI_AWQOS(IF_NOC_AXI_AWQOS),
        .IF_NOC_AXI_AWREADY(IF_NOC_AXI_AWREADY),
        .IF_NOC_AXI_AWREGION(IF_NOC_AXI_AWREGION),
        .IF_NOC_AXI_AWSIZE(IF_NOC_AXI_AWSIZE),
        .IF_NOC_AXI_AWUSER(IF_NOC_AXI_AWUSER),
        .IF_NOC_AXI_AWVALID(IF_NOC_AXI_AWVALID),
        .IF_NOC_AXI_BID(IF_NOC_AXI_BID),
        .IF_NOC_AXI_BREADY(IF_NOC_AXI_BREADY),
        .IF_NOC_AXI_BRESP(IF_NOC_AXI_BRESP),
        .IF_NOC_AXI_BVALID(IF_NOC_AXI_BVALID),
        .IF_NOC_AXI_RDATA(IF_NOC_AXI_RDATA),
        .IF_NOC_AXI_RID(IF_NOC_AXI_RID),
        .IF_NOC_AXI_RLAST(IF_NOC_AXI_RLAST),
        .IF_NOC_AXI_RREADY(IF_NOC_AXI_RREADY),
        .IF_NOC_AXI_RRESP(IF_NOC_AXI_RRESP),
        .IF_NOC_AXI_RVALID(IF_NOC_AXI_RVALID),
        .IF_NOC_AXI_WDATA(IF_NOC_AXI_WDATA),
        .IF_NOC_AXI_WLAST(IF_NOC_AXI_WLAST),
        .IF_NOC_AXI_WREADY(IF_NOC_AXI_WREADY),
        .IF_NOC_AXI_WSTRB(IF_NOC_AXI_WSTRB),
        .IF_NOC_AXI_WVALID(IF_NOC_AXI_WVALID),
        .IF_NOC_NPP_IN_NOC_CREDIT_RDY(IF_NOC_NPP_IN_NOC_CREDIT_RDY),
        .IF_NOC_NPP_IN_NOC_CREDIT_RETURN(IF_NOC_NPP_IN_NOC_CREDIT_RETURN),
        .IF_NOC_NPP_IN_NOC_FLIT(IF_NOC_NPP_IN_NOC_FLIT),
        .IF_NOC_NPP_IN_NOC_VALID(IF_NOC_NPP_IN_NOC_VALID),
        .IF_NOC_NPP_OUT_NOC_CREDIT_RDY(IF_NOC_NPP_OUT_NOC_CREDIT_RDY),
        .IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(IF_NOC_NPP_OUT_NOC_CREDIT_RETURN),
        .IF_NOC_NPP_OUT_NOC_FLIT(IF_NOC_NPP_OUT_NOC_FLIT),
        .IF_NOC_NPP_OUT_NOC_VALID(IF_NOC_NPP_OUT_NOC_VALID),
        .NMU(NMU),
        .NMU_RD_DEST_MODE(NMU_RD_DEST_MODE),
        .NMU_WR_DEST_MODE(NMU_WR_DEST_MODE),
        .aclk(aclk));
endmodule

(* REG_ADDR_DST0 = "18'b000000000000000000" *) (* REG_ADDR_DST1 = "18'b000000000000000000" *) (* REG_ADDR_DST10 = "18'b000000000000000000" *) 
(* REG_ADDR_DST11 = "18'b000000000000000000" *) (* REG_ADDR_DST12 = "18'b000000000000000000" *) (* REG_ADDR_DST13 = "18'b000000000000000000" *) 
(* REG_ADDR_DST14 = "18'b000000000000000000" *) (* REG_ADDR_DST15 = "18'b000000000000000000" *) (* REG_ADDR_DST16 = "18'b000000000000000000" *) 
(* REG_ADDR_DST17 = "18'b000000000000000000" *) (* REG_ADDR_DST18 = "18'b000000000000000000" *) (* REG_ADDR_DST19 = "18'b000000000000000000" *) 
(* REG_ADDR_DST2 = "18'b000000000000000000" *) (* REG_ADDR_DST20 = "18'b000000000000000000" *) (* REG_ADDR_DST21 = "18'b000000000000000000" *) 
(* REG_ADDR_DST22 = "18'b000000000000000000" *) (* REG_ADDR_DST23 = "18'b000000000000000000" *) (* REG_ADDR_DST24 = "18'b000000000000000000" *) 
(* REG_ADDR_DST25 = "18'b000000000000000000" *) (* REG_ADDR_DST26 = "18'b000000000000000000" *) (* REG_ADDR_DST27 = "18'b000000000000000000" *) 
(* REG_ADDR_DST28 = "18'b000000000000000000" *) (* REG_ADDR_DST29 = "18'b000000000000000000" *) (* REG_ADDR_DST3 = "18'b000000000000000000" *) 
(* REG_ADDR_DST30 = "18'b000000000000000000" *) (* REG_ADDR_DST31 = "18'b000000000000000000" *) (* REG_ADDR_DST4 = "18'b000000000000000000" *) 
(* REG_ADDR_DST5 = "18'b000000000000000000" *) (* REG_ADDR_DST6 = "18'b000000000000000000" *) (* REG_ADDR_DST7 = "18'b000000000000000000" *) 
(* REG_ADDR_DST8 = "18'b000000000000000000" *) (* REG_ADDR_DST9 = "18'b000000000000000000" *) (* REG_ADDR_ENABLE = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR0 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR1 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR10 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR11 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR12 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR13 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR14 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR15 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR16 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR17 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR18 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR19 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR2 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR20 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR21 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR22 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR23 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR24 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR25 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR26 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR27 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR28 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR29 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR3 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR30 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR31 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR4 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR5 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR6 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR7 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MADDR8 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MADDR9 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK0 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK1 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK10 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK11 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK12 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK13 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK14 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK15 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK16 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK17 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK18 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK19 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK2 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK20 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK21 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK22 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK23 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK24 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK25 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK26 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK27 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK28 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK29 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK3 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK30 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK31 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK4 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK5 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK6 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK7 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_MASK8 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_MASK9 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_REMAP = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR0 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR1 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR10 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR11 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR12 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR13 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR14 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR15 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR16 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR17 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR18 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR19 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR2 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR20 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR21 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR22 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR23 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR24 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR25 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR26 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR27 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR28 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR29 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR3 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR30 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR31 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR4 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR5 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR6 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR7 = "32'b00000000000000000000000000000000" *) (* REG_ADDR_RPADDR8 = "32'b00000000000000000000000000000000" *) 
(* REG_ADDR_RPADDR9 = "32'b00000000000000000000000000000000" *) (* REG_ADR_MAP_CPM = "15'b000000000000000" *) (* REG_ADR_MAP_FPD_AFI_FS_0 = "15'b000000000000000" *) 
(* REG_ADR_MAP_FPD_AFI_FS_1 = "15'b000000000000000" *) (* REG_ADR_MAP_FPD_GIC = "15'b000000000000000" *) (* REG_ADR_MAP_HNIC = "15'b000000000000000" *) 
(* REG_ADR_MAP_LPD_AFI_FS = "15'b000000000000000" *) (* REG_ADR_MAP_ME_ARRAY_0 = "15'b000000000000000" *) (* REG_ADR_MAP_ME_ARRAY_1 = "15'b000000000000000" *) 
(* REG_ADR_MAP_ME_ARRAY_2 = "15'b000000000000000" *) (* REG_ADR_MAP_ME_ARRAY_3 = "15'b000000000000000" *) (* REG_ADR_MAP_OCM = "15'b000000000000000" *) 
(* REG_ADR_MAP_PCIE = "15'b000000000000000" *) (* REG_ADR_MAP_PMC = "15'b000000000000000" *) (* REG_ADR_MAP_PMC_ALIAS_0 = "15'b000000000000000" *) 
(* REG_ADR_MAP_PMC_ALIAS_1 = "15'b000000000000000" *) (* REG_ADR_MAP_PMC_ALIAS_2 = "15'b000000000000000" *) (* REG_ADR_MAP_PMC_ALIAS_3 = "15'b000000000000000" *) 
(* REG_ADR_MAP_XPDS = "15'b000000000000000" *) (* REG_ADR_MAP_XSPI = "15'b000000000000000" *) (* REG_AFWS_EN = "1'b0" *) 
(* REG_AFWS_INTR_EN = "1'b0" *) (* REG_AFWS_TIMEOUT_ERR_EN = "4'b0000" *) (* REG_AXI_NON_MOD_DISABLE = "1'b0" *) 
(* REG_AXI_PAR_CHK = "2'b00" *) (* REG_CHOPSIZE = "4'b1010" *) (* REG_DDR_ADR_MAP0_0 = "32'b00000000000000000000000000000000" *) 
(* REG_DDR_ADR_MAP0_1 = "6'b000001" *) (* REG_DDR_ADR_MAP1_0 = "32'b00000000000000000000000000000000" *) (* REG_DDR_ADR_MAP1_1 = "6'b000001" *) 
(* REG_DDR_ADR_MAP2_0 = "32'b00000000000000000000000000000000" *) (* REG_DDR_ADR_MAP2_1 = "6'b000001" *) (* REG_DDR_ADR_MAP3_0 = "32'b00000000000000000000000000000000" *) 
(* REG_DDR_ADR_MAP3_1 = "6'b000001" *) (* REG_DDR_ADR_MAP4_0 = "32'b00000000000000000000000000000000" *) (* REG_DDR_ADR_MAP4_1 = "6'b000001" *) 
(* REG_DDR_ADR_MAP5_0 = "32'b00000000000000000000000000000000" *) (* REG_DDR_ADR_MAP5_1 = "6'b000001" *) (* REG_DDR_ADR_MAP6_0 = "32'b00000000000000000000000000000000" *) 
(* REG_DDR_ADR_MAP6_1 = "6'b000001" *) (* REG_DDR_ADR_MAP7_0 = "32'b00000000000000000000000000000000" *) (* REG_DDR_ADR_MAP7_1 = "6'b000001" *) 
(* REG_DDR_DST_MAP0 = "12'b000000000000" *) (* REG_DDR_DST_MAP1 = "12'b000000000000" *) (* REG_DDR_DST_MAP10 = "12'b000000000000" *) 
(* REG_DDR_DST_MAP11 = "12'b000000000000" *) (* REG_DDR_DST_MAP12 = "12'b000000000000" *) (* REG_DDR_DST_MAP13 = "12'b000000000000" *) 
(* REG_DDR_DST_MAP14 = "12'b000000000000" *) (* REG_DDR_DST_MAP15 = "12'b000000000000" *) (* REG_DDR_DST_MAP2 = "12'b000000000000" *) 
(* REG_DDR_DST_MAP3 = "12'b000000000000" *) (* REG_DDR_DST_MAP4 = "12'b000000000000" *) (* REG_DDR_DST_MAP5 = "12'b000000000000" *) 
(* REG_DDR_DST_MAP6 = "12'b000000000000" *) (* REG_DDR_DST_MAP7 = "12'b000000000000" *) (* REG_DDR_DST_MAP8 = "12'b000000000000" *) 
(* REG_DDR_DST_MAP9 = "12'b000000000000" *) (* REG_DWIDTH = "3'b100" *) (* REG_ECC_CHK_EN = "1'b1" *) 
(* REG_HBM_MAP_T0_CH0 = "15'b000000000000000" *) (* REG_HBM_MAP_T0_CH1 = "15'b000000000000000" *) (* REG_HBM_MAP_T0_CH10 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T0_CH11 = "15'b000000000000000" *) (* REG_HBM_MAP_T0_CH12 = "15'b000000000000000" *) (* REG_HBM_MAP_T0_CH13 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T0_CH14 = "15'b000000000000000" *) (* REG_HBM_MAP_T0_CH15 = "15'b000000000000000" *) (* REG_HBM_MAP_T0_CH2 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T0_CH3 = "15'b000000000000000" *) (* REG_HBM_MAP_T0_CH4 = "15'b000000000000000" *) (* REG_HBM_MAP_T0_CH5 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T0_CH6 = "15'b000000000000000" *) (* REG_HBM_MAP_T0_CH7 = "15'b000000000000000" *) (* REG_HBM_MAP_T0_CH8 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T0_CH9 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH0 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH1 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T1_CH10 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH11 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH12 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T1_CH13 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH14 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH15 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T1_CH2 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH3 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH4 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T1_CH5 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH6 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH7 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T1_CH8 = "15'b000000000000000" *) (* REG_HBM_MAP_T1_CH9 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH0 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T2_CH1 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH10 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH11 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T2_CH12 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH13 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH14 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T2_CH15 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH2 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH3 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T2_CH4 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH5 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH6 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T2_CH7 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH8 = "15'b000000000000000" *) (* REG_HBM_MAP_T2_CH9 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T3_CH0 = "15'b000000000000000" *) (* REG_HBM_MAP_T3_CH1 = "15'b000000000000000" *) (* REG_HBM_MAP_T3_CH10 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T3_CH11 = "15'b000000000000000" *) (* REG_HBM_MAP_T3_CH12 = "15'b000000000000000" *) (* REG_HBM_MAP_T3_CH13 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T3_CH14 = "15'b000000000000000" *) (* REG_HBM_MAP_T3_CH15 = "15'b000000000000000" *) (* REG_HBM_MAP_T3_CH2 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T3_CH3 = "15'b000000000000000" *) (* REG_HBM_MAP_T3_CH4 = "15'b000000000000000" *) (* REG_HBM_MAP_T3_CH5 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T3_CH6 = "15'b000000000000000" *) (* REG_HBM_MAP_T3_CH7 = "15'b000000000000000" *) (* REG_HBM_MAP_T3_CH8 = "15'b000000000000000" *) 
(* REG_HBM_MAP_T3_CH9 = "15'b000000000000000" *) (* REG_MODE_SELECT = "16'b0000000000000000" *) (* REG_NMU_BYPASS_EN = "1'b0" *) 
(* REG_OUTSTANDING_RD_TXN = "7'b1000000" *) (* REG_OUTSTANDING_WR_TXN = "7'b1000000" *) (* REG_PRIORITY = "2'b00" *) 
(* REG_RD_AXPROT_SEL = "6'b000000" *) (* REG_RD_RATE_CREDIT_DROP = "10'b0000000101" *) (* REG_RD_RATE_CREDIT_LIMIT = "14'b00000100000000" *) 
(* REG_RD_VCA_TOKEN0 = "8'b00010000" *) (* REG_RESP_SRC_ID_MASK = "12'b000000000000" *) (* REG_RPOISON_TO_SLVERR = "1'b0" *) 
(* REG_RROB_RAM_SETTING = "9'b000010010" *) (* REG_SMID_SEL = "20'b00000000000000000000" *) (* REG_SRC = "12'b000000000000" *) 
(* REG_TBASE_AXI_TIMEOUT = "4'b0001" *) (* REG_TBASE_MODE_RLIMIT_RD = "3'b010" *) (* REG_TBASE_MODE_RLIMIT_WR = "3'b010" *) 
(* REG_TBASE_TRK_TIMEOUT = "4'b0001" *) (* REG_USER_DST0 = "15'b000000000000000" *) (* REG_USER_DST1 = "15'b000000000000000" *) 
(* REG_USER_DST10 = "15'b000000000000000" *) (* REG_USER_DST11 = "15'b000000000000000" *) (* REG_USER_DST12 = "15'b000000000000000" *) 
(* REG_USER_DST13 = "15'b000000000000000" *) (* REG_USER_DST14 = "15'b000000000000000" *) (* REG_USER_DST15 = "15'b000000000000000" *) 
(* REG_USER_DST2 = "15'b000000000000000" *) (* REG_USER_DST3 = "15'b000000000000000" *) (* REG_USER_DST4 = "15'b000000000000000" *) 
(* REG_USER_DST5 = "15'b000000000000000" *) (* REG_USER_DST6 = "15'b000000000000000" *) (* REG_USER_DST7 = "15'b000000000000000" *) 
(* REG_USER_DST8 = "15'b000000000000000" *) (* REG_USER_DST9 = "15'b000000000000000" *) (* REG_USER_REMAP_CTRL = "1'b0" *) 
(* REG_VC_MAP = "12'b011010001000" *) (* REG_WBUF_LAUNCH_SIZE = "6'b010000" *) (* REG_WBUF_RAM_SETTING = "9'b000010010" *) 
(* REG_WR_AXPROT_SEL = "6'b000000" *) (* REG_WR_RATE_CREDIT_DROP = "10'b0000000101" *) (* REG_WR_RATE_CREDIT_LIMIT = "14'b00000100000000" *) 
(* REG_WR_VCA_TOKEN0 = "8'b00010000" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top
   (IF_NOC_AXI_WVALID,
    IF_NOC_AXI_WREADY,
    IF_NOC_AXI_WLAST,
    IF_NOC_AXI_AWID,
    IF_NOC_AXI_WDATA,
    IF_NOC_AXI_WSTRB,
    IF_NOC_AXI_ARREADY,
    IF_NOC_AXI_AWREADY,
    IF_NOC_AXI_BID,
    IF_NOC_AXI_BRESP,
    IF_NOC_AXI_BVALID,
    IF_NOC_AXI_RDATA,
    IF_NOC_AXI_RID,
    IF_NOC_AXI_RLAST,
    IF_NOC_AXI_RRESP,
    IF_NOC_AXI_RVALID,
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN,
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
    IF_NOC_NPP_OUT_NOC_FLIT,
    IF_NOC_NPP_OUT_NOC_VALID,
    aclk,
    IF_NOC_AXI_ARADDR,
    IF_NOC_AXI_ARBURST,
    IF_NOC_AXI_ARCACHE,
    IF_NOC_AXI_ARID,
    IF_NOC_AXI_ARLEN,
    IF_NOC_AXI_ARLOCK,
    IF_NOC_AXI_ARPROT,
    IF_NOC_AXI_ARQOS,
    IF_NOC_AXI_ARREGION,
    IF_NOC_AXI_ARSIZE,
    NMU_RD_DEST_MODE,
    NMU_WR_DEST_MODE,
    IF_NOC_AXI_ARVALID,
    IF_NOC_AXI_AWADDR,
    IF_NOC_AXI_AWBURST,
    IF_NOC_AXI_AWCACHE,
    IF_NOC_AXI_AWLEN,
    IF_NOC_AXI_AWLOCK,
    IF_NOC_AXI_AWPROT,
    IF_NOC_AXI_AWQOS,
    IF_NOC_AXI_AWREGION,
    IF_NOC_AXI_AWSIZE,
    IF_NOC_AXI_AWUSER,
    IF_NOC_AXI_AWVALID,
    IF_NOC_AXI_BREADY,
    IF_NOC_AXI_RREADY,
    IF_NOC_NPP_IN_NOC_CREDIT_RDY,
    IF_NOC_NPP_IN_NOC_FLIT,
    IF_NOC_NPP_IN_NOC_VALID,
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN,
    NMU);
  input IF_NOC_AXI_WVALID;
  output IF_NOC_AXI_WREADY;
  input [0:0]IF_NOC_AXI_WLAST;
  input [0:0]IF_NOC_AXI_AWID;
  input [31:0]IF_NOC_AXI_WDATA;
  input [3:0]IF_NOC_AXI_WSTRB;
  output IF_NOC_AXI_ARREADY;
  output IF_NOC_AXI_AWREADY;
  output [0:0]IF_NOC_AXI_BID;
  output [1:0]IF_NOC_AXI_BRESP;
  output IF_NOC_AXI_BVALID;
  output [31:0]IF_NOC_AXI_RDATA;
  output [0:0]IF_NOC_AXI_RID;
  output [0:0]IF_NOC_AXI_RLAST;
  output [1:0]IF_NOC_AXI_RRESP;
  output IF_NOC_AXI_RVALID;
  output [7:0]IF_NOC_NPP_IN_NOC_CREDIT_RETURN;
  output IF_NOC_NPP_OUT_NOC_CREDIT_RDY;
  output [181:0]IF_NOC_NPP_OUT_NOC_FLIT;
  output [7:0]IF_NOC_NPP_OUT_NOC_VALID;
  input aclk;
  input [63:0]IF_NOC_AXI_ARADDR;
  input [1:0]IF_NOC_AXI_ARBURST;
  input [3:0]IF_NOC_AXI_ARCACHE;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 SAXI4 ARID" *) input [0:0]IF_NOC_AXI_ARID;
  input [7:0]IF_NOC_AXI_ARLEN;
  input [0:0]IF_NOC_AXI_ARLOCK;
  input [2:0]IF_NOC_AXI_ARPROT;
  input [3:0]IF_NOC_AXI_ARQOS;
  input [3:0]IF_NOC_AXI_ARREGION;
  input [2:0]IF_NOC_AXI_ARSIZE;
  input NMU_RD_DEST_MODE;
  input NMU_WR_DEST_MODE;
  input IF_NOC_AXI_ARVALID;
  input [63:0]IF_NOC_AXI_AWADDR;
  input [1:0]IF_NOC_AXI_AWBURST;
  input [3:0]IF_NOC_AXI_AWCACHE;
  input [7:0]IF_NOC_AXI_AWLEN;
  input [0:0]IF_NOC_AXI_AWLOCK;
  input [2:0]IF_NOC_AXI_AWPROT;
  input [3:0]IF_NOC_AXI_AWQOS;
  input [3:0]IF_NOC_AXI_AWREGION;
  input [2:0]IF_NOC_AXI_AWSIZE;
  input [7:0]IF_NOC_AXI_AWUSER;
  input IF_NOC_AXI_AWVALID;
  input IF_NOC_AXI_BREADY;
  input IF_NOC_AXI_RREADY;
  input IF_NOC_NPP_IN_NOC_CREDIT_RDY;
  input [181:0]IF_NOC_NPP_IN_NOC_FLIT;
  input [7:0]IF_NOC_NPP_IN_NOC_VALID;
  input [7:0]IF_NOC_NPP_OUT_NOC_CREDIT_RETURN;
  output NMU;

  wire [63:0]IF_NOC_AXI_ARADDR;
  wire [1:0]IF_NOC_AXI_ARBURST;
  wire [3:0]IF_NOC_AXI_ARCACHE;
  wire [0:0]IF_NOC_AXI_ARID;
  wire [7:0]IF_NOC_AXI_ARLEN;
  wire [0:0]IF_NOC_AXI_ARLOCK;
  wire [2:0]IF_NOC_AXI_ARPROT;
  wire [3:0]IF_NOC_AXI_ARQOS;
  wire IF_NOC_AXI_ARREADY;
  wire [3:0]IF_NOC_AXI_ARREGION;
  wire [2:0]IF_NOC_AXI_ARSIZE;
  wire IF_NOC_AXI_ARVALID;
  wire [63:0]IF_NOC_AXI_AWADDR;
  wire [1:0]IF_NOC_AXI_AWBURST;
  wire [3:0]IF_NOC_AXI_AWCACHE;
  wire [0:0]IF_NOC_AXI_AWID;
  wire [7:0]IF_NOC_AXI_AWLEN;
  wire [0:0]IF_NOC_AXI_AWLOCK;
  wire [2:0]IF_NOC_AXI_AWPROT;
  wire [3:0]IF_NOC_AXI_AWQOS;
  wire IF_NOC_AXI_AWREADY;
  wire [3:0]IF_NOC_AXI_AWREGION;
  wire [2:0]IF_NOC_AXI_AWSIZE;
  wire [7:0]IF_NOC_AXI_AWUSER;
  wire IF_NOC_AXI_AWVALID;
  wire [0:0]IF_NOC_AXI_BID;
  wire IF_NOC_AXI_BREADY;
  wire [1:0]IF_NOC_AXI_BRESP;
  wire IF_NOC_AXI_BVALID;
  wire [31:0]IF_NOC_AXI_RDATA;
  wire [0:0]IF_NOC_AXI_RID;
  wire [0:0]IF_NOC_AXI_RLAST;
  wire IF_NOC_AXI_RREADY;
  wire [1:0]IF_NOC_AXI_RRESP;
  wire IF_NOC_AXI_RVALID;
  wire [31:0]IF_NOC_AXI_WDATA;
  wire [0:0]IF_NOC_AXI_WLAST;
  wire IF_NOC_AXI_WREADY;
  wire [3:0]IF_NOC_AXI_WSTRB;
  wire IF_NOC_AXI_WVALID;
  wire IF_NOC_NPP_IN_NOC_CREDIT_RDY;
  wire [7:0]IF_NOC_NPP_IN_NOC_CREDIT_RETURN;
  wire [181:0]IF_NOC_NPP_IN_NOC_FLIT;
  wire [7:0]IF_NOC_NPP_IN_NOC_VALID;
  wire IF_NOC_NPP_OUT_NOC_CREDIT_RDY;
  wire [7:0]IF_NOC_NPP_OUT_NOC_CREDIT_RETURN;
  wire [181:0]IF_NOC_NPP_OUT_NOC_FLIT;
  wire [7:0]IF_NOC_NPP_OUT_NOC_VALID;
  wire NMU;
  wire NMU_RD_DEST_MODE;
  wire NMU_WR_DEST_MODE;
  wire aclk;
  wire NLW_NOC2_NMU512_INST_IF_NOC_AXI_RPOISON_UNCONNECTED;
  wire NLW_NOC2_NMU512_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED;
  wire NLW_NOC2_NMU512_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED;
  wire NLW_NOC2_NMU512_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED;
  wire NLW_NOC2_NMU512_INST_NMU_FIREWALL_RD_ERR_UNCONNECTED;
  wire NLW_NOC2_NMU512_INST_NMU_FIREWALL_WR_ERR_UNCONNECTED;
  wire [15:1]NLW_NOC2_NMU512_INST_IF_NOC_AXI_ARID_UNCONNECTED;
  wire [15:1]NLW_NOC2_NMU512_INST_IF_NOC_AXI_AWID_UNCONNECTED;
  wire [15:8]NLW_NOC2_NMU512_INST_IF_NOC_AXI_AWUSER_UNCONNECTED;
  wire [15:1]NLW_NOC2_NMU512_INST_IF_NOC_AXI_BID_UNCONNECTED;
  wire [15:0]NLW_NOC2_NMU512_INST_IF_NOC_AXI_BUSER_UNCONNECTED;
  wire [511:32]NLW_NOC2_NMU512_INST_IF_NOC_AXI_RDATA_UNCONNECTED;
  wire [63:0]NLW_NOC2_NMU512_INST_IF_NOC_AXI_RDATA_PAR_UNCONNECTED;
  wire [15:1]NLW_NOC2_NMU512_INST_IF_NOC_AXI_RID_UNCONNECTED;
  wire [15:0]NLW_NOC2_NMU512_INST_IF_NOC_AXI_RUSER_UNCONNECTED;
  wire [9:0]NLW_NOC2_NMU512_INST_IF_NOC_AXI_TDEST_UNCONNECTED;
  wire [511:32]NLW_NOC2_NMU512_INST_IF_NOC_AXI_WDATA_UNCONNECTED;
  wire [63:4]NLW_NOC2_NMU512_INST_IF_NOC_AXI_WSTRB_UNCONNECTED;

  (* BOX_TYPE = "PRIMITIVE" *) 
  (* DONT_TOUCH *) 
  NOC2_NMU512 #(
    .REG_ADDR_DST0(18'h00000),
    .REG_ADDR_DST1(18'h00000),
    .REG_ADDR_DST10(18'h00000),
    .REG_ADDR_DST11(18'h00000),
    .REG_ADDR_DST12(18'h00000),
    .REG_ADDR_DST13(18'h00000),
    .REG_ADDR_DST14(18'h00000),
    .REG_ADDR_DST15(18'h00000),
    .REG_ADDR_DST16(18'h00000),
    .REG_ADDR_DST17(18'h00000),
    .REG_ADDR_DST18(18'h00000),
    .REG_ADDR_DST19(18'h00000),
    .REG_ADDR_DST2(18'h00000),
    .REG_ADDR_DST20(18'h00000),
    .REG_ADDR_DST21(18'h00000),
    .REG_ADDR_DST22(18'h00000),
    .REG_ADDR_DST23(18'h00000),
    .REG_ADDR_DST24(18'h00000),
    .REG_ADDR_DST25(18'h00000),
    .REG_ADDR_DST26(18'h00000),
    .REG_ADDR_DST27(18'h00000),
    .REG_ADDR_DST28(18'h00000),
    .REG_ADDR_DST29(18'h00000),
    .REG_ADDR_DST3(18'h00000),
    .REG_ADDR_DST30(18'h00000),
    .REG_ADDR_DST31(18'h00000),
    .REG_ADDR_DST4(18'h00000),
    .REG_ADDR_DST5(18'h00000),
    .REG_ADDR_DST6(18'h00000),
    .REG_ADDR_DST7(18'h00000),
    .REG_ADDR_DST8(18'h00000),
    .REG_ADDR_DST9(18'h00000),
    .REG_ADDR_ENABLE(32'h00000000),
    .REG_ADDR_MADDR0(32'h00000000),
    .REG_ADDR_MADDR1(32'h00000000),
    .REG_ADDR_MADDR10(32'h00000000),
    .REG_ADDR_MADDR11(32'h00000000),
    .REG_ADDR_MADDR12(32'h00000000),
    .REG_ADDR_MADDR13(32'h00000000),
    .REG_ADDR_MADDR14(32'h00000000),
    .REG_ADDR_MADDR15(32'h00000000),
    .REG_ADDR_MADDR16(32'h00000000),
    .REG_ADDR_MADDR17(32'h00000000),
    .REG_ADDR_MADDR18(32'h00000000),
    .REG_ADDR_MADDR19(32'h00000000),
    .REG_ADDR_MADDR2(32'h00000000),
    .REG_ADDR_MADDR20(32'h00000000),
    .REG_ADDR_MADDR21(32'h00000000),
    .REG_ADDR_MADDR22(32'h00000000),
    .REG_ADDR_MADDR23(32'h00000000),
    .REG_ADDR_MADDR24(32'h00000000),
    .REG_ADDR_MADDR25(32'h00000000),
    .REG_ADDR_MADDR26(32'h00000000),
    .REG_ADDR_MADDR27(32'h00000000),
    .REG_ADDR_MADDR28(32'h00000000),
    .REG_ADDR_MADDR29(32'h00000000),
    .REG_ADDR_MADDR3(32'h00000000),
    .REG_ADDR_MADDR30(32'h00000000),
    .REG_ADDR_MADDR31(32'h00000000),
    .REG_ADDR_MADDR4(32'h00000000),
    .REG_ADDR_MADDR5(32'h00000000),
    .REG_ADDR_MADDR6(32'h00000000),
    .REG_ADDR_MADDR7(32'h00000000),
    .REG_ADDR_MADDR8(32'h00000000),
    .REG_ADDR_MADDR9(32'h00000000),
    .REG_ADDR_MASK0(32'h00000000),
    .REG_ADDR_MASK1(32'h00000000),
    .REG_ADDR_MASK10(32'h00000000),
    .REG_ADDR_MASK11(32'h00000000),
    .REG_ADDR_MASK12(32'h00000000),
    .REG_ADDR_MASK13(32'h00000000),
    .REG_ADDR_MASK14(32'h00000000),
    .REG_ADDR_MASK15(32'h00000000),
    .REG_ADDR_MASK16(32'h00000000),
    .REG_ADDR_MASK17(32'h00000000),
    .REG_ADDR_MASK18(32'h00000000),
    .REG_ADDR_MASK19(32'h00000000),
    .REG_ADDR_MASK2(32'h00000000),
    .REG_ADDR_MASK20(32'h00000000),
    .REG_ADDR_MASK21(32'h00000000),
    .REG_ADDR_MASK22(32'h00000000),
    .REG_ADDR_MASK23(32'h00000000),
    .REG_ADDR_MASK24(32'h00000000),
    .REG_ADDR_MASK25(32'h00000000),
    .REG_ADDR_MASK26(32'h00000000),
    .REG_ADDR_MASK27(32'h00000000),
    .REG_ADDR_MASK28(32'h00000000),
    .REG_ADDR_MASK29(32'h00000000),
    .REG_ADDR_MASK3(32'h00000000),
    .REG_ADDR_MASK30(32'h00000000),
    .REG_ADDR_MASK31(32'h00000000),
    .REG_ADDR_MASK4(32'h00000000),
    .REG_ADDR_MASK5(32'h00000000),
    .REG_ADDR_MASK6(32'h00000000),
    .REG_ADDR_MASK7(32'h00000000),
    .REG_ADDR_MASK8(32'h00000000),
    .REG_ADDR_MASK9(32'h00000000),
    .REG_ADDR_REMAP(32'h00000000),
    .REG_ADDR_RPADDR0(32'h00000000),
    .REG_ADDR_RPADDR1(32'h00000000),
    .REG_ADDR_RPADDR10(32'h00000000),
    .REG_ADDR_RPADDR11(32'h00000000),
    .REG_ADDR_RPADDR12(32'h00000000),
    .REG_ADDR_RPADDR13(32'h00000000),
    .REG_ADDR_RPADDR14(32'h00000000),
    .REG_ADDR_RPADDR15(32'h00000000),
    .REG_ADDR_RPADDR16(32'h00000000),
    .REG_ADDR_RPADDR17(32'h00000000),
    .REG_ADDR_RPADDR18(32'h00000000),
    .REG_ADDR_RPADDR19(32'h00000000),
    .REG_ADDR_RPADDR2(32'h00000000),
    .REG_ADDR_RPADDR20(32'h00000000),
    .REG_ADDR_RPADDR21(32'h00000000),
    .REG_ADDR_RPADDR22(32'h00000000),
    .REG_ADDR_RPADDR23(32'h00000000),
    .REG_ADDR_RPADDR24(32'h00000000),
    .REG_ADDR_RPADDR25(32'h00000000),
    .REG_ADDR_RPADDR26(32'h00000000),
    .REG_ADDR_RPADDR27(32'h00000000),
    .REG_ADDR_RPADDR28(32'h00000000),
    .REG_ADDR_RPADDR29(32'h00000000),
    .REG_ADDR_RPADDR3(32'h00000000),
    .REG_ADDR_RPADDR30(32'h00000000),
    .REG_ADDR_RPADDR31(32'h00000000),
    .REG_ADDR_RPADDR4(32'h00000000),
    .REG_ADDR_RPADDR5(32'h00000000),
    .REG_ADDR_RPADDR6(32'h00000000),
    .REG_ADDR_RPADDR7(32'h00000000),
    .REG_ADDR_RPADDR8(32'h00000000),
    .REG_ADDR_RPADDR9(32'h00000000),
    .REG_ADR_MAP_CPM(15'h0000),
    .REG_ADR_MAP_FPD_AFI_FS_0(15'h0000),
    .REG_ADR_MAP_FPD_AFI_FS_1(15'h0000),
    .REG_ADR_MAP_FPD_GIC(15'h0000),
    .REG_ADR_MAP_HNIC(15'h0000),
    .REG_ADR_MAP_LPD_AFI_FS(15'h0000),
    .REG_ADR_MAP_ME_ARRAY_0(15'h0000),
    .REG_ADR_MAP_ME_ARRAY_1(15'h0000),
    .REG_ADR_MAP_ME_ARRAY_2(15'h0000),
    .REG_ADR_MAP_ME_ARRAY_3(15'h0000),
    .REG_ADR_MAP_OCM(15'h0000),
    .REG_ADR_MAP_PCIE(15'h0000),
    .REG_ADR_MAP_PMC(15'h0000),
    .REG_ADR_MAP_PMC_ALIAS_0(15'h0000),
    .REG_ADR_MAP_PMC_ALIAS_1(15'h0000),
    .REG_ADR_MAP_PMC_ALIAS_2(15'h0000),
    .REG_ADR_MAP_PMC_ALIAS_3(15'h0000),
    .REG_ADR_MAP_XPDS(15'h0000),
    .REG_ADR_MAP_XSPI(15'h0000),
    .REG_AFWS_EN(1'h0),
    .REG_AFWS_INTR_EN(1'h0),
    .REG_AFWS_TIMEOUT_ERR_EN(4'h0),
    .REG_AXI_NON_MOD_DISABLE(1'h0),
    .REG_AXI_PAR_CHK(2'h0),
    .REG_CHOPSIZE(4'hA),
    .REG_DDR_ADR_MAP0_0(32'h00000000),
    .REG_DDR_ADR_MAP0_1(6'h01),
    .REG_DDR_ADR_MAP1_0(32'h00000000),
    .REG_DDR_ADR_MAP1_1(6'h01),
    .REG_DDR_ADR_MAP2_0(32'h00000000),
    .REG_DDR_ADR_MAP2_1(6'h01),
    .REG_DDR_ADR_MAP3_0(32'h00000000),
    .REG_DDR_ADR_MAP3_1(6'h01),
    .REG_DDR_ADR_MAP4_0(32'h00000000),
    .REG_DDR_ADR_MAP4_1(6'h01),
    .REG_DDR_ADR_MAP5_0(32'h00000000),
    .REG_DDR_ADR_MAP5_1(6'h01),
    .REG_DDR_ADR_MAP6_0(32'h00000000),
    .REG_DDR_ADR_MAP6_1(6'h01),
    .REG_DDR_ADR_MAP7_0(32'h00000000),
    .REG_DDR_ADR_MAP7_1(6'h01),
    .REG_DDR_DST_MAP0(12'h000),
    .REG_DDR_DST_MAP1(12'h000),
    .REG_DDR_DST_MAP10(12'h000),
    .REG_DDR_DST_MAP11(12'h000),
    .REG_DDR_DST_MAP12(12'h000),
    .REG_DDR_DST_MAP13(12'h000),
    .REG_DDR_DST_MAP14(12'h000),
    .REG_DDR_DST_MAP15(12'h000),
    .REG_DDR_DST_MAP2(12'h000),
    .REG_DDR_DST_MAP3(12'h000),
    .REG_DDR_DST_MAP4(12'h000),
    .REG_DDR_DST_MAP5(12'h000),
    .REG_DDR_DST_MAP6(12'h000),
    .REG_DDR_DST_MAP7(12'h000),
    .REG_DDR_DST_MAP8(12'h000),
    .REG_DDR_DST_MAP9(12'h000),
    .REG_DWIDTH(3'h4),
    .REG_ECC_CHK_EN(1'h1),
    .REG_HBM_MAP_T0_CH0(15'h0000),
    .REG_HBM_MAP_T0_CH1(15'h0000),
    .REG_HBM_MAP_T0_CH10(15'h0000),
    .REG_HBM_MAP_T0_CH11(15'h0000),
    .REG_HBM_MAP_T0_CH12(15'h0000),
    .REG_HBM_MAP_T0_CH13(15'h0000),
    .REG_HBM_MAP_T0_CH14(15'h0000),
    .REG_HBM_MAP_T0_CH15(15'h0000),
    .REG_HBM_MAP_T0_CH2(15'h0000),
    .REG_HBM_MAP_T0_CH3(15'h0000),
    .REG_HBM_MAP_T0_CH4(15'h0000),
    .REG_HBM_MAP_T0_CH5(15'h0000),
    .REG_HBM_MAP_T0_CH6(15'h0000),
    .REG_HBM_MAP_T0_CH7(15'h0000),
    .REG_HBM_MAP_T0_CH8(15'h0000),
    .REG_HBM_MAP_T0_CH9(15'h0000),
    .REG_HBM_MAP_T1_CH0(15'h0000),
    .REG_HBM_MAP_T1_CH1(15'h0000),
    .REG_HBM_MAP_T1_CH10(15'h0000),
    .REG_HBM_MAP_T1_CH11(15'h0000),
    .REG_HBM_MAP_T1_CH12(15'h0000),
    .REG_HBM_MAP_T1_CH13(15'h0000),
    .REG_HBM_MAP_T1_CH14(15'h0000),
    .REG_HBM_MAP_T1_CH15(15'h0000),
    .REG_HBM_MAP_T1_CH2(15'h0000),
    .REG_HBM_MAP_T1_CH3(15'h0000),
    .REG_HBM_MAP_T1_CH4(15'h0000),
    .REG_HBM_MAP_T1_CH5(15'h0000),
    .REG_HBM_MAP_T1_CH6(15'h0000),
    .REG_HBM_MAP_T1_CH7(15'h0000),
    .REG_HBM_MAP_T1_CH8(15'h0000),
    .REG_HBM_MAP_T1_CH9(15'h0000),
    .REG_HBM_MAP_T2_CH0(15'h0000),
    .REG_HBM_MAP_T2_CH1(15'h0000),
    .REG_HBM_MAP_T2_CH10(15'h0000),
    .REG_HBM_MAP_T2_CH11(15'h0000),
    .REG_HBM_MAP_T2_CH12(15'h0000),
    .REG_HBM_MAP_T2_CH13(15'h0000),
    .REG_HBM_MAP_T2_CH14(15'h0000),
    .REG_HBM_MAP_T2_CH15(15'h0000),
    .REG_HBM_MAP_T2_CH2(15'h0000),
    .REG_HBM_MAP_T2_CH3(15'h0000),
    .REG_HBM_MAP_T2_CH4(15'h0000),
    .REG_HBM_MAP_T2_CH5(15'h0000),
    .REG_HBM_MAP_T2_CH6(15'h0000),
    .REG_HBM_MAP_T2_CH7(15'h0000),
    .REG_HBM_MAP_T2_CH8(15'h0000),
    .REG_HBM_MAP_T2_CH9(15'h0000),
    .REG_HBM_MAP_T3_CH0(15'h0000),
    .REG_HBM_MAP_T3_CH1(15'h0000),
    .REG_HBM_MAP_T3_CH10(15'h0000),
    .REG_HBM_MAP_T3_CH11(15'h0000),
    .REG_HBM_MAP_T3_CH12(15'h0000),
    .REG_HBM_MAP_T3_CH13(15'h0000),
    .REG_HBM_MAP_T3_CH14(15'h0000),
    .REG_HBM_MAP_T3_CH15(15'h0000),
    .REG_HBM_MAP_T3_CH2(15'h0000),
    .REG_HBM_MAP_T3_CH3(15'h0000),
    .REG_HBM_MAP_T3_CH4(15'h0000),
    .REG_HBM_MAP_T3_CH5(15'h0000),
    .REG_HBM_MAP_T3_CH6(15'h0000),
    .REG_HBM_MAP_T3_CH7(15'h0000),
    .REG_HBM_MAP_T3_CH8(15'h0000),
    .REG_HBM_MAP_T3_CH9(15'h0000),
    .REG_MODE_SELECT(16'h0000),
    .REG_NMU_BYPASS_EN(1'h0),
    .REG_OUTSTANDING_RD_TXN(7'h40),
    .REG_OUTSTANDING_WR_TXN(7'h40),
    .REG_PRIORITY(2'h0),
    .REG_RD_AXPROT_SEL(6'h00),
    .REG_RD_RATE_CREDIT_DROP(10'h005),
    .REG_RD_RATE_CREDIT_LIMIT(14'h0100),
    .REG_RD_VCA_TOKEN0(8'h10),
    .REG_RESP_SRC_ID_MASK(12'h000),
    .REG_RPOISON_TO_SLVERR(1'h0),
    .REG_RROB_RAM_SETTING(9'h012),
    .REG_SMID_SEL(20'h00000),
    .REG_SRC(12'h000),
    .REG_TBASE_AXI_TIMEOUT(4'h1),
    .REG_TBASE_MODE_RLIMIT_RD(3'h2),
    .REG_TBASE_MODE_RLIMIT_WR(3'h2),
    .REG_TBASE_TRK_TIMEOUT(4'h1),
    .REG_USER_DST0(15'h0000),
    .REG_USER_DST1(15'h0000),
    .REG_USER_DST10(15'h0000),
    .REG_USER_DST11(15'h0000),
    .REG_USER_DST12(15'h0000),
    .REG_USER_DST13(15'h0000),
    .REG_USER_DST14(15'h0000),
    .REG_USER_DST15(15'h0000),
    .REG_USER_DST2(15'h0000),
    .REG_USER_DST3(15'h0000),
    .REG_USER_DST4(15'h0000),
    .REG_USER_DST5(15'h0000),
    .REG_USER_DST6(15'h0000),
    .REG_USER_DST7(15'h0000),
    .REG_USER_DST8(15'h0000),
    .REG_USER_DST9(15'h0000),
    .REG_USER_REMAP_CTRL(1'h0),
    .REG_VC_MAP(12'h688),
    .REG_WBUF_LAUNCH_SIZE(6'h10),
    .REG_WBUF_RAM_SETTING(9'h012),
    .REG_WR_AXPROT_SEL(6'h00),
    .REG_WR_RATE_CREDIT_DROP(10'h005),
    .REG_WR_RATE_CREDIT_LIMIT(14'h0100),
    .REG_WR_VCA_TOKEN0(8'h10)) 
    NOC2_NMU512_INST
       (.CLK(aclk),
        .IF_NOC_AXI_ARADDR(IF_NOC_AXI_ARADDR),
        .IF_NOC_AXI_ARADDR_PAR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .IF_NOC_AXI_ARBURST(IF_NOC_AXI_ARBURST),
        .IF_NOC_AXI_ARCACHE(IF_NOC_AXI_ARCACHE),
        .IF_NOC_AXI_ARID({NLW_NOC2_NMU512_INST_IF_NOC_AXI_ARID_UNCONNECTED[15:1],IF_NOC_AXI_ARID}),
        .IF_NOC_AXI_ARLEN(IF_NOC_AXI_ARLEN),
        .IF_NOC_AXI_ARLOCK(IF_NOC_AXI_ARLOCK),
        .IF_NOC_AXI_ARPROT(IF_NOC_AXI_ARPROT),
        .IF_NOC_AXI_ARQOS(IF_NOC_AXI_ARQOS),
        .IF_NOC_AXI_ARREADY(IF_NOC_AXI_ARREADY),
        .IF_NOC_AXI_ARREGION(IF_NOC_AXI_ARREGION),
        .IF_NOC_AXI_ARSIZE(IF_NOC_AXI_ARSIZE),
        .IF_NOC_AXI_ARUSER({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .IF_NOC_AXI_ARVALID(IF_NOC_AXI_ARVALID),
        .IF_NOC_AXI_AWADDR(IF_NOC_AXI_AWADDR),
        .IF_NOC_AXI_AWADDR_PAR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .IF_NOC_AXI_AWBURST(IF_NOC_AXI_AWBURST),
        .IF_NOC_AXI_AWCACHE(IF_NOC_AXI_AWCACHE),
        .IF_NOC_AXI_AWID({NLW_NOC2_NMU512_INST_IF_NOC_AXI_AWID_UNCONNECTED[15:1],IF_NOC_AXI_AWID}),
        .IF_NOC_AXI_AWLEN(IF_NOC_AXI_AWLEN),
        .IF_NOC_AXI_AWLOCK(IF_NOC_AXI_AWLOCK),
        .IF_NOC_AXI_AWPROT(IF_NOC_AXI_AWPROT),
        .IF_NOC_AXI_AWQOS(IF_NOC_AXI_AWQOS),
        .IF_NOC_AXI_AWREADY(IF_NOC_AXI_AWREADY),
        .IF_NOC_AXI_AWREGION(IF_NOC_AXI_AWREGION),
        .IF_NOC_AXI_AWSIZE(IF_NOC_AXI_AWSIZE),
        .IF_NOC_AXI_AWUSER({NLW_NOC2_NMU512_INST_IF_NOC_AXI_AWUSER_UNCONNECTED[15:8],IF_NOC_AXI_AWUSER}),
        .IF_NOC_AXI_AWVALID(IF_NOC_AXI_AWVALID),
        .IF_NOC_AXI_BID({NLW_NOC2_NMU512_INST_IF_NOC_AXI_BID_UNCONNECTED[15:1],IF_NOC_AXI_BID}),
        .IF_NOC_AXI_BREADY(IF_NOC_AXI_BREADY),
        .IF_NOC_AXI_BRESP(IF_NOC_AXI_BRESP),
        .IF_NOC_AXI_BUSER(NLW_NOC2_NMU512_INST_IF_NOC_AXI_BUSER_UNCONNECTED[15:0]),
        .IF_NOC_AXI_BVALID(IF_NOC_AXI_BVALID),
        .IF_NOC_AXI_RDATA({NLW_NOC2_NMU512_INST_IF_NOC_AXI_RDATA_UNCONNECTED[511:32],IF_NOC_AXI_RDATA}),
        .IF_NOC_AXI_RDATA_PAR(NLW_NOC2_NMU512_INST_IF_NOC_AXI_RDATA_PAR_UNCONNECTED[63:0]),
        .IF_NOC_AXI_RID({NLW_NOC2_NMU512_INST_IF_NOC_AXI_RID_UNCONNECTED[15:1],IF_NOC_AXI_RID}),
        .IF_NOC_AXI_RLAST(IF_NOC_AXI_RLAST),
        .IF_NOC_AXI_RPOISON(NLW_NOC2_NMU512_INST_IF_NOC_AXI_RPOISON_UNCONNECTED),
        .IF_NOC_AXI_RREADY(IF_NOC_AXI_RREADY),
        .IF_NOC_AXI_RRESP(IF_NOC_AXI_RRESP),
        .IF_NOC_AXI_RUSER(NLW_NOC2_NMU512_INST_IF_NOC_AXI_RUSER_UNCONNECTED[15:0]),
        .IF_NOC_AXI_RVALID(IF_NOC_AXI_RVALID),
        .IF_NOC_AXI_TDEST(NLW_NOC2_NMU512_INST_IF_NOC_AXI_TDEST_UNCONNECTED[9:0]),
        .IF_NOC_AXI_WDATA({NLW_NOC2_NMU512_INST_IF_NOC_AXI_WDATA_UNCONNECTED[511:32],IF_NOC_AXI_WDATA}),
        .IF_NOC_AXI_WDATA_PAR({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .IF_NOC_AXI_WID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .IF_NOC_AXI_WLAST(IF_NOC_AXI_WLAST),
        .IF_NOC_AXI_WPOISON(1'b0),
        .IF_NOC_AXI_WREADY(IF_NOC_AXI_WREADY),
        .IF_NOC_AXI_WSTRB({NLW_NOC2_NMU512_INST_IF_NOC_AXI_WSTRB_UNCONNECTED[63:4],IF_NOC_AXI_WSTRB}),
        .IF_NOC_AXI_WUSER({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .IF_NOC_AXI_WVALID(IF_NOC_AXI_WVALID),
        .IF_NOC_NPP_IN_NOC_CREDIT_RDY(IF_NOC_NPP_IN_NOC_CREDIT_RDY),
        .IF_NOC_NPP_IN_NOC_CREDIT_RETURN(IF_NOC_NPP_IN_NOC_CREDIT_RETURN),
        .IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN(NLW_NOC2_NMU512_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED),
        .IF_NOC_NPP_IN_NOC_FLIT(IF_NOC_NPP_IN_NOC_FLIT),
        .IF_NOC_NPP_IN_NOC_FLIT_EN(1'b1),
        .IF_NOC_NPP_IN_NOC_VALID(IF_NOC_NPP_IN_NOC_VALID),
        .IF_NOC_NPP_IN_NOC_VALID_EN(1'b1),
        .IF_NOC_NPP_OUT_NOC_CREDIT_RDY(IF_NOC_NPP_OUT_NOC_CREDIT_RDY),
        .IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(IF_NOC_NPP_OUT_NOC_CREDIT_RETURN),
        .IF_NOC_NPP_OUT_NOC_CREDIT_RETURN_EN(1'b1),
        .IF_NOC_NPP_OUT_NOC_FLIT(IF_NOC_NPP_OUT_NOC_FLIT),
        .IF_NOC_NPP_OUT_NOC_FLIT_EN(NLW_NOC2_NMU512_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED),
        .IF_NOC_NPP_OUT_NOC_VALID(IF_NOC_NPP_OUT_NOC_VALID),
        .IF_NOC_NPP_OUT_NOC_VALID_EN(NLW_NOC2_NMU512_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED),
        .NMU(NMU),
        .NMU_FIREWALL_RD_ERR(NLW_NOC2_NMU512_INST_NMU_FIREWALL_RD_ERR_UNCONNECTED),
        .NMU_FIREWALL_WR_ERR(NLW_NOC2_NMU512_INST_NMU_FIREWALL_WR_ERR_UNCONNECTED),
        .NMU_RD_DEST_MODE(NMU_RD_DEST_MODE),
        .NMU_RD_USR_DST({1'b0,1'b0,1'b0,1'b0}),
        .NMU_USR_INTERRUPT_IN({1'b0,1'b0,1'b0,1'b0}),
        .NMU_WR_DEST_MODE(NMU_WR_DEST_MODE),
        .NMU_WR_USR_DST({1'b0,1'b0,1'b0,1'b0}));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
