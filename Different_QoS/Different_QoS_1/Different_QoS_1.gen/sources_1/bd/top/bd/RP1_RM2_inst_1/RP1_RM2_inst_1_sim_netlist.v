// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Dec  8 21:55:46 2026
// Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim
//               /group/bcapps/hvankaya/TDL-39039/Different_QoS/Different_QoS_1/Different_QoS_1.gen/sources_1/bd/top/bd/RP1_RM2_inst_1/RP1_RM2_inst_1_sim_netlist.v
// Design      : RP1_RM2_inst_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc2ve3858-ssva2112-2MP-e-S
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* HW_HANDOFF = "RP1_RM2_inst_1.hwdef" *) 
(* NotValidForBitStream *)
(* \DesignAttr:segmented_configuration  *) 
module RP1_RM2_inst_1
   (Q_0,
    S00_INI_0_internoc,
    aclk0_0,
    s_axi_aresetn_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.Q_0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.Q_0, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} DATA_WIDTH 16}" *) output [15:0]Q_0;
  (* X_INTERFACE_INFO = "xilinx.com:interface:inimm:1.0 S00_INI_0 INTERNOC" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_INI_0, ADDR_WIDTH 64, COMPUTED_STRATEGY load, INI_STRATEGY load" *) input [0:0]S00_INI_0_internoc;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK0_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK0_0, ASSOCIATED_RESET s_axi_aresetn_0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk0_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S_AXI_ARESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input s_axi_aresetn_0;

  wire \<const0> ;
  wire [0:0]S00_INI_0_internoc;
  wire aclk0_0;
  wire [15:0]axi_bram_ctrl_0_BRAM_PORTA_ADDR;
  wire axi_bram_ctrl_0_BRAM_PORTA_CLK;
  wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DIN;
  wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DOUT;
  wire axi_bram_ctrl_0_BRAM_PORTA_EN;
  wire axi_bram_ctrl_0_BRAM_PORTA_RST;
  wire [3:0]axi_bram_ctrl_0_BRAM_PORTA_WE;
  wire [15:0]axi_noc2_0_M00_AXI_ARADDR;
  wire [1:0]axi_noc2_0_M00_AXI_ARBURST;
  wire [3:0]axi_noc2_0_M00_AXI_ARCACHE;
  wire [1:0]axi_noc2_0_M00_AXI_ARID;
  wire [7:0]axi_noc2_0_M00_AXI_ARLEN;
  wire [0:0]axi_noc2_0_M00_AXI_ARLOCK;
  wire [2:0]axi_noc2_0_M00_AXI_ARPROT;
  wire axi_noc2_0_M00_AXI_ARREADY;
  wire [2:0]axi_noc2_0_M00_AXI_ARSIZE;
  wire [0:0]axi_noc2_0_M00_AXI_ARVALID;
  wire [15:0]axi_noc2_0_M00_AXI_AWADDR;
  wire [1:0]axi_noc2_0_M00_AXI_AWBURST;
  wire [3:0]axi_noc2_0_M00_AXI_AWCACHE;
  wire [1:0]axi_noc2_0_M00_AXI_AWID;
  wire [7:0]axi_noc2_0_M00_AXI_AWLEN;
  wire [0:0]axi_noc2_0_M00_AXI_AWLOCK;
  wire [2:0]axi_noc2_0_M00_AXI_AWPROT;
  wire axi_noc2_0_M00_AXI_AWREADY;
  wire [2:0]axi_noc2_0_M00_AXI_AWSIZE;
  wire [0:0]axi_noc2_0_M00_AXI_AWVALID;
  wire [1:0]axi_noc2_0_M00_AXI_BID;
  wire [0:0]axi_noc2_0_M00_AXI_BREADY;
  wire [1:0]axi_noc2_0_M00_AXI_BRESP;
  wire axi_noc2_0_M00_AXI_BVALID;
  wire [31:0]axi_noc2_0_M00_AXI_RDATA;
  wire [1:0]axi_noc2_0_M00_AXI_RID;
  wire axi_noc2_0_M00_AXI_RLAST;
  wire [0:0]axi_noc2_0_M00_AXI_RREADY;
  wire [1:0]axi_noc2_0_M00_AXI_RRESP;
  wire axi_noc2_0_M00_AXI_RVALID;
  wire [31:0]axi_noc2_0_M00_AXI_WDATA;
  wire [0:0]axi_noc2_0_M00_AXI_WLAST;
  wire axi_noc2_0_M00_AXI_WREADY;
  wire [3:0]axi_noc2_0_M00_AXI_WSTRB;
  wire [0:0]axi_noc2_0_M00_AXI_WVALID;
  wire s_axi_aresetn_0;
  wire [63:16]NLW_axi_noc2_0_M00_AXI_araddr_UNCONNECTED;
  wire [3:0]NLW_axi_noc2_0_M00_AXI_arqos_UNCONNECTED;
  wire [3:0]NLW_axi_noc2_0_M00_AXI_arregion_UNCONNECTED;
  wire [17:0]NLW_axi_noc2_0_M00_AXI_aruser_UNCONNECTED;
  wire [63:16]NLW_axi_noc2_0_M00_AXI_awaddr_UNCONNECTED;
  wire [3:0]NLW_axi_noc2_0_M00_AXI_awqos_UNCONNECTED;
  wire [3:0]NLW_axi_noc2_0_M00_AXI_awregion_UNCONNECTED;
  wire [17:0]NLW_axi_noc2_0_M00_AXI_awuser_UNCONNECTED;

  assign Q_0[15] = \<const0> ;
  assign Q_0[14] = \<const0> ;
  assign Q_0[13] = \<const0> ;
  assign Q_0[12] = \<const0> ;
  assign Q_0[11] = \<const0> ;
  assign Q_0[10] = \<const0> ;
  assign Q_0[9] = \<const0> ;
  assign Q_0[8] = \<const0> ;
  assign Q_0[7] = \<const0> ;
  assign Q_0[6] = \<const0> ;
  assign Q_0[5] = \<const0> ;
  assign Q_0[4] = \<const0> ;
  assign Q_0[3] = \<const0> ;
  assign Q_0[2] = \<const0> ;
  assign Q_0[1] = \<const0> ;
  assign Q_0[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* CHECK_LICENSE_TYPE = "RP1_RM2_inst_1_axi_bram_ctrl_0_0,axi_bram_ctrl,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "axi_bram_ctrl,Vivado 2026.1" *) 
  RP1_RM2_inst_1_axi_bram_ctrl_0_0 axi_bram_ctrl_0
       (.bram_addr_a(axi_bram_ctrl_0_BRAM_PORTA_ADDR),
        .bram_clk_a(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .bram_en_a(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .bram_rddata_a(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .bram_rst_a(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .bram_we_a(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .bram_wrdata_a(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .s_axi_aclk(aclk0_0),
        .s_axi_araddr(axi_noc2_0_M00_AXI_ARADDR),
        .s_axi_arburst(axi_noc2_0_M00_AXI_ARBURST),
        .s_axi_arcache(axi_noc2_0_M00_AXI_ARCACHE),
        .s_axi_aresetn(s_axi_aresetn_0),
        .s_axi_arid(axi_noc2_0_M00_AXI_ARID),
        .s_axi_arlen(axi_noc2_0_M00_AXI_ARLEN),
        .s_axi_arlock(axi_noc2_0_M00_AXI_ARLOCK),
        .s_axi_arprot(axi_noc2_0_M00_AXI_ARPROT),
        .s_axi_arready(axi_noc2_0_M00_AXI_ARREADY),
        .s_axi_arsize(axi_noc2_0_M00_AXI_ARSIZE),
        .s_axi_arvalid(axi_noc2_0_M00_AXI_ARVALID),
        .s_axi_awaddr(axi_noc2_0_M00_AXI_AWADDR),
        .s_axi_awburst(axi_noc2_0_M00_AXI_AWBURST),
        .s_axi_awcache(axi_noc2_0_M00_AXI_AWCACHE),
        .s_axi_awid(axi_noc2_0_M00_AXI_AWID),
        .s_axi_awlen(axi_noc2_0_M00_AXI_AWLEN),
        .s_axi_awlock(axi_noc2_0_M00_AXI_AWLOCK),
        .s_axi_awprot(axi_noc2_0_M00_AXI_AWPROT),
        .s_axi_awready(axi_noc2_0_M00_AXI_AWREADY),
        .s_axi_awsize(axi_noc2_0_M00_AXI_AWSIZE),
        .s_axi_awvalid(axi_noc2_0_M00_AXI_AWVALID),
        .s_axi_bid(axi_noc2_0_M00_AXI_BID),
        .s_axi_bready(axi_noc2_0_M00_AXI_BREADY),
        .s_axi_bresp(axi_noc2_0_M00_AXI_BRESP),
        .s_axi_bvalid(axi_noc2_0_M00_AXI_BVALID),
        .s_axi_rdata(axi_noc2_0_M00_AXI_RDATA),
        .s_axi_rid(axi_noc2_0_M00_AXI_RID),
        .s_axi_rlast(axi_noc2_0_M00_AXI_RLAST),
        .s_axi_rready(axi_noc2_0_M00_AXI_RREADY),
        .s_axi_rresp(axi_noc2_0_M00_AXI_RRESP),
        .s_axi_rvalid(axi_noc2_0_M00_AXI_RVALID),
        .s_axi_wdata(axi_noc2_0_M00_AXI_WDATA),
        .s_axi_wlast(axi_noc2_0_M00_AXI_WLAST),
        .s_axi_wready(axi_noc2_0_M00_AXI_WREADY),
        .s_axi_wstrb(axi_noc2_0_M00_AXI_WSTRB),
        .s_axi_wvalid(axi_noc2_0_M00_AXI_WVALID));
  (* CHECK_LICENSE_TYPE = "RP1_RM2_inst_1_axi_noc2_0_0,bd_b809,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "bd_b809,Vivado 2026.1" *) 
  RP1_RM2_inst_1_axi_noc2_0_0 axi_noc2_0
       (.M00_AXI_araddr({NLW_axi_noc2_0_M00_AXI_araddr_UNCONNECTED[63:16],axi_noc2_0_M00_AXI_ARADDR}),
        .M00_AXI_arburst(axi_noc2_0_M00_AXI_ARBURST),
        .M00_AXI_arcache(axi_noc2_0_M00_AXI_ARCACHE),
        .M00_AXI_arid(axi_noc2_0_M00_AXI_ARID),
        .M00_AXI_arlen(axi_noc2_0_M00_AXI_ARLEN),
        .M00_AXI_arlock(axi_noc2_0_M00_AXI_ARLOCK),
        .M00_AXI_arprot(axi_noc2_0_M00_AXI_ARPROT),
        .M00_AXI_arqos(NLW_axi_noc2_0_M00_AXI_arqos_UNCONNECTED[3:0]),
        .M00_AXI_arready(axi_noc2_0_M00_AXI_ARREADY),
        .M00_AXI_arregion(NLW_axi_noc2_0_M00_AXI_arregion_UNCONNECTED[3:0]),
        .M00_AXI_arsize(axi_noc2_0_M00_AXI_ARSIZE),
        .M00_AXI_aruser(NLW_axi_noc2_0_M00_AXI_aruser_UNCONNECTED[17:0]),
        .M00_AXI_arvalid(axi_noc2_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr({NLW_axi_noc2_0_M00_AXI_awaddr_UNCONNECTED[63:16],axi_noc2_0_M00_AXI_AWADDR}),
        .M00_AXI_awburst(axi_noc2_0_M00_AXI_AWBURST),
        .M00_AXI_awcache(axi_noc2_0_M00_AXI_AWCACHE),
        .M00_AXI_awid(axi_noc2_0_M00_AXI_AWID),
        .M00_AXI_awlen(axi_noc2_0_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_noc2_0_M00_AXI_AWLOCK),
        .M00_AXI_awprot(axi_noc2_0_M00_AXI_AWPROT),
        .M00_AXI_awqos(NLW_axi_noc2_0_M00_AXI_awqos_UNCONNECTED[3:0]),
        .M00_AXI_awready(axi_noc2_0_M00_AXI_AWREADY),
        .M00_AXI_awregion(NLW_axi_noc2_0_M00_AXI_awregion_UNCONNECTED[3:0]),
        .M00_AXI_awsize(axi_noc2_0_M00_AXI_AWSIZE),
        .M00_AXI_awuser(NLW_axi_noc2_0_M00_AXI_awuser_UNCONNECTED[17:0]),
        .M00_AXI_awvalid(axi_noc2_0_M00_AXI_AWVALID),
        .M00_AXI_bid(axi_noc2_0_M00_AXI_BID),
        .M00_AXI_bready(axi_noc2_0_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_noc2_0_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_noc2_0_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_noc2_0_M00_AXI_RDATA),
        .M00_AXI_rid(axi_noc2_0_M00_AXI_RID),
        .M00_AXI_rlast(axi_noc2_0_M00_AXI_RLAST),
        .M00_AXI_rready(axi_noc2_0_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_noc2_0_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_noc2_0_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_noc2_0_M00_AXI_WDATA),
        .M00_AXI_wlast(axi_noc2_0_M00_AXI_WLAST),
        .M00_AXI_wready(axi_noc2_0_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_noc2_0_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_noc2_0_M00_AXI_WVALID),
        .S00_INI_internoc(S00_INI_0_internoc),
        .aclk0(aclk0_0));
  (* CHECK_LICENSE_TYPE = "RP1_RM2_inst_1_emb_mem_gen_0_0,emb_mem_gen_v1_0_12,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "emb_mem_gen_v1_0_12,Vivado 2026.1" *) 
  RP1_RM2_inst_1_emb_mem_gen_0_0 emb_mem_gen_0
       (.addra(axi_bram_ctrl_0_BRAM_PORTA_ADDR),
        .clka(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .dina(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .douta(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .ena(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .regcea(1'b1),
        .rsta(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .wea(axi_bram_ctrl_0_BRAM_PORTA_WE));
endmodule

(* CHECK_LICENSE_TYPE = "RP1_RM2_inst_1_axi_bram_ctrl_0_0,axi_bram_ctrl,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "axi_bram_ctrl,Vivado 2026.1" *) 
module RP1_RM2_inst_1_axi_bram_ctrl_0_0
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awid,
    s_axi_awaddr,
    s_axi_awlen,
    s_axi_awsize,
    s_axi_awburst,
    s_axi_awlock,
    s_axi_awcache,
    s_axi_awprot,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wlast,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bid,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_arid,
    s_axi_araddr,
    s_axi_arlen,
    s_axi_arsize,
    s_axi_arburst,
    s_axi_arlock,
    s_axi_arcache,
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rid,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rlast,
    s_axi_rvalid,
    s_axi_rready,
    bram_rst_a,
    bram_clk_a,
    bram_en_a,
    bram_we_a,
    bram_addr_a,
    bram_wrdata_a,
    bram_rddata_a);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLKIF CLK" *) (* X_INTERFACE_MODE = "slave CLKIF" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLKIF, ASSOCIATED_BUSIF S_AXI:S_AXI_CTRL, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, INSERT_VIP 0" *) 
  (* syn_isclock = "1" *) input s_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RSTIF RST" *) (* X_INTERFACE_MODE = "slave RSTIF" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RSTIF, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWID" *) (* X_INTERFACE_MODE = "slave S_AXI" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4, FREQ_HZ 333329987, ID_WIDTH 2, ADDR_WIDTH 16, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 32, NUM_WRITE_OUTSTANDING 32, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [1:0]s_axi_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWADDR" *) input [15:0]s_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWLEN" *) input [7:0]s_axi_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWSIZE" *) input [2:0]s_axi_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWBURST" *) input [1:0]s_axi_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWLOCK" *) input s_axi_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWCACHE" *) input [3:0]s_axi_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWPROT" *) input [2:0]s_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input s_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output s_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input [31:0]s_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input [3:0]s_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WLAST" *) input s_axi_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input s_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output s_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BID" *) output [1:0]s_axi_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output [1:0]s_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output s_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input s_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARID" *) input [1:0]s_axi_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *) input [15:0]s_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARLEN" *) input [7:0]s_axi_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARSIZE" *) input [2:0]s_axi_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARBURST" *) input [1:0]s_axi_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARLOCK" *) input s_axi_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARCACHE" *) input [3:0]s_axi_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARPROT" *) input [2:0]s_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RID" *) output [1:0]s_axi_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RLAST" *) output s_axi_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input s_axi_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) (* X_INTERFACE_MODE = "master BRAM_PORTA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME BRAM_PORTA, MASTER_TYPE BRAM_CTRL, MEM_SIZE 65536, MEM_WIDTH 32, MEM_ECC NONE, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) output bram_rst_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* syn_isclock = "1" *) output bram_clk_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) output bram_en_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) output [3:0]bram_we_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) output [15:0]bram_addr_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) output [31:0]bram_wrdata_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) input [31:0]bram_rddata_a;


endmodule

(* CHECK_LICENSE_TYPE = "RP1_RM2_inst_1_axi_noc2_0_0,bd_b809,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "bd_b809,Vivado 2026.1" *) 
module RP1_RM2_inst_1_axi_noc2_0_0
   (S00_INI_internoc,
    M00_AXI_awaddr,
    M00_AXI_awlen,
    M00_AXI_awsize,
    M00_AXI_awburst,
    M00_AXI_awlock,
    M00_AXI_awcache,
    M00_AXI_awprot,
    M00_AXI_awregion,
    M00_AXI_awqos,
    M00_AXI_awvalid,
    M00_AXI_awready,
    M00_AXI_wdata,
    M00_AXI_wstrb,
    M00_AXI_wlast,
    M00_AXI_wvalid,
    M00_AXI_wready,
    M00_AXI_bresp,
    M00_AXI_bvalid,
    M00_AXI_bready,
    M00_AXI_araddr,
    M00_AXI_arlen,
    M00_AXI_arsize,
    M00_AXI_arburst,
    M00_AXI_arlock,
    M00_AXI_arcache,
    M00_AXI_arprot,
    M00_AXI_arregion,
    M00_AXI_arqos,
    M00_AXI_arvalid,
    M00_AXI_arready,
    M00_AXI_rdata,
    M00_AXI_rresp,
    M00_AXI_rlast,
    M00_AXI_rvalid,
    M00_AXI_rready,
    aclk0,
    M00_AXI_arid,
    M00_AXI_aruser,
    M00_AXI_awid,
    M00_AXI_awuser,
    M00_AXI_bid,
    M00_AXI_rid);
  (* X_INTERFACE_INFO = "xilinx.com:interface:inimm:1.0 S00_INI INTERNOC" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_INI, ADDR_WIDTH 64, INI_STRATEGY load, COMPUTED_STRATEGY load, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, CONNECTIONS M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4} }, WRITE_BUFFER_SIZE 80, MY_CATEGORY pl" *) input [0:0]S00_INI_internoc;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWADDR" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_AXI, DATA_WIDTH 32, PROTOCOL AXI4, FREQ_HZ 333329987, ID_WIDTH 2, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 32, NUM_WRITE_OUTSTANDING 32, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, WRITE_BUFFER_SIZE 80, NOC_ID -1, APERTURES {0x800_0000_0000 64K}, MY_CATEGORY noc, CATEGORY pl" *) output [63:0]M00_AXI_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWLEN" *) output [7:0]M00_AXI_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWSIZE" *) output [2:0]M00_AXI_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWBURST" *) output [1:0]M00_AXI_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWLOCK" *) output [0:0]M00_AXI_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWCACHE" *) output [3:0]M00_AXI_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWPROT" *) output [2:0]M00_AXI_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWREGION" *) output [3:0]M00_AXI_awregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWQOS" *) output [3:0]M00_AXI_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWVALID" *) output [0:0]M00_AXI_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWREADY" *) input [0:0]M00_AXI_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI WDATA" *) output [31:0]M00_AXI_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI WSTRB" *) output [3:0]M00_AXI_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI WLAST" *) output [0:0]M00_AXI_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI WVALID" *) output [0:0]M00_AXI_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI WREADY" *) input [0:0]M00_AXI_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI BRESP" *) input [1:0]M00_AXI_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI BVALID" *) input [0:0]M00_AXI_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI BREADY" *) output [0:0]M00_AXI_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARADDR" *) output [63:0]M00_AXI_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARLEN" *) output [7:0]M00_AXI_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARSIZE" *) output [2:0]M00_AXI_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARBURST" *) output [1:0]M00_AXI_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARLOCK" *) output [0:0]M00_AXI_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARCACHE" *) output [3:0]M00_AXI_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARPROT" *) output [2:0]M00_AXI_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARREGION" *) output [3:0]M00_AXI_arregion;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARQOS" *) output [3:0]M00_AXI_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARVALID" *) output [0:0]M00_AXI_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARREADY" *) input [0:0]M00_AXI_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RDATA" *) input [31:0]M00_AXI_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RRESP" *) input [1:0]M00_AXI_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RLAST" *) input [0:0]M00_AXI_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RVALID" *) input [0:0]M00_AXI_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RREADY" *) output [0:0]M00_AXI_rready;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.aclk0 CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.aclk0, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, ASSOCIATED_BUSIF M00_AXI, INSERT_VIP 0" *) 
  (* syn_isclock = "1" *) input aclk0;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARID" *) output [1:0]M00_AXI_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARUSER" *) output [17:0]M00_AXI_aruser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWID" *) output [1:0]M00_AXI_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWUSER" *) output [17:0]M00_AXI_awuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI BID" *) input [1:0]M00_AXI_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RID" *) input [1:0]M00_AXI_rid;


endmodule

(* CHECK_LICENSE_TYPE = "RP1_RM2_inst_1_emb_mem_gen_0_0,emb_mem_gen_v1_0_12,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "emb_mem_gen_v1_0_12,Vivado 2026.1" *) 
module RP1_RM2_inst_1_emb_mem_gen_0_0
   (clka,
    rsta,
    ena,
    regcea,
    wea,
    addra,
    dina,
    douta);
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK, xilinx.com:signal:clock:1.0 clka CLK" *) (* X_INTERFACE_MODE = "slave BRAM_PORTA, slave clka" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 65536, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1, XIL_INTERFACENAME clka, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) 
  (* syn_isclock = "1" *) input clka;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  input regcea;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [15:0]addra;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;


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
