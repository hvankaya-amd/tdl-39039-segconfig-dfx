//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Tue Dec  8 21:44:05 2026
//Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target RP1_RM2_inst_1.bd
//Design      : RP1_RM2_inst_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "RP1_RM2_inst_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=RP1_RM2_inst_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "RP1_RM2_inst_1.hwdef" *) 
module RP1_RM2_inst_1
   (Q_0,
    S00_INI_0_internoc,
    aclk0_0,
    s_axi_aresetn_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.Q_0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.Q_0, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} DATA_WIDTH 16}" *) output [15:0]Q_0;
  (* X_INTERFACE_INFO = "xilinx.com:interface:inimm:1.0 S00_INI_0 INTERNOC" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_INI_0, ADDR_WIDTH 64, COMPUTED_STRATEGY load, INI_STRATEGY load" *) input [0:0]S00_INI_0_internoc;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK0_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK0_0, ASSOCIATED_RESET s_axi_aresetn_0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk0_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S_AXI_ARESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input s_axi_aresetn_0;

  wire [0:0]S00_INI_0_internoc;
  wire aclk0_0;
  wire [15:0]axi_bram_ctrl_0_BRAM_PORTA_ADDR;
  wire axi_bram_ctrl_0_BRAM_PORTA_CLK;
  wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DIN;
  wire [31:0]axi_bram_ctrl_0_BRAM_PORTA_DOUT;
  wire axi_bram_ctrl_0_BRAM_PORTA_EN;
  wire axi_bram_ctrl_0_BRAM_PORTA_RST;
  wire [3:0]axi_bram_ctrl_0_BRAM_PORTA_WE;
  wire [63:0]axi_noc2_0_M00_AXI_ARADDR;
  wire [1:0]axi_noc2_0_M00_AXI_ARBURST;
  wire [3:0]axi_noc2_0_M00_AXI_ARCACHE;
  wire [1:0]axi_noc2_0_M00_AXI_ARID;
  wire [7:0]axi_noc2_0_M00_AXI_ARLEN;
  wire [0:0]axi_noc2_0_M00_AXI_ARLOCK;
  wire [2:0]axi_noc2_0_M00_AXI_ARPROT;
  wire axi_noc2_0_M00_AXI_ARREADY;
  wire [2:0]axi_noc2_0_M00_AXI_ARSIZE;
  wire [0:0]axi_noc2_0_M00_AXI_ARVALID;
  wire [63:0]axi_noc2_0_M00_AXI_AWADDR;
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
  wire [0:0]ilconstant_0_dout;
  wire s_axi_aresetn_0;

  RP1_RM2_inst_1_axi_bram_ctrl_0_0 axi_bram_ctrl_0
       (.bram_addr_a(axi_bram_ctrl_0_BRAM_PORTA_ADDR),
        .bram_clk_a(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .bram_en_a(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .bram_rddata_a(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .bram_rst_a(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .bram_we_a(axi_bram_ctrl_0_BRAM_PORTA_WE),
        .bram_wrdata_a(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .s_axi_aclk(aclk0_0),
        .s_axi_araddr(axi_noc2_0_M00_AXI_ARADDR[15:0]),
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
        .s_axi_awaddr(axi_noc2_0_M00_AXI_AWADDR[15:0]),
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
  RP1_RM2_inst_1_axi_noc2_0_0 axi_noc2_0
       (.M00_AXI_araddr(axi_noc2_0_M00_AXI_ARADDR),
        .M00_AXI_arburst(axi_noc2_0_M00_AXI_ARBURST),
        .M00_AXI_arcache(axi_noc2_0_M00_AXI_ARCACHE),
        .M00_AXI_arid(axi_noc2_0_M00_AXI_ARID),
        .M00_AXI_arlen(axi_noc2_0_M00_AXI_ARLEN),
        .M00_AXI_arlock(axi_noc2_0_M00_AXI_ARLOCK),
        .M00_AXI_arprot(axi_noc2_0_M00_AXI_ARPROT),
        .M00_AXI_arready(axi_noc2_0_M00_AXI_ARREADY),
        .M00_AXI_arsize(axi_noc2_0_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(axi_noc2_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_noc2_0_M00_AXI_AWADDR),
        .M00_AXI_awburst(axi_noc2_0_M00_AXI_AWBURST),
        .M00_AXI_awcache(axi_noc2_0_M00_AXI_AWCACHE),
        .M00_AXI_awid(axi_noc2_0_M00_AXI_AWID),
        .M00_AXI_awlen(axi_noc2_0_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_noc2_0_M00_AXI_AWLOCK),
        .M00_AXI_awprot(axi_noc2_0_M00_AXI_AWPROT),
        .M00_AXI_awready(axi_noc2_0_M00_AXI_AWREADY),
        .M00_AXI_awsize(axi_noc2_0_M00_AXI_AWSIZE),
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
  RP1_RM2_inst_1_emb_mem_gen_0_0 emb_mem_gen_0
       (.addra(axi_bram_ctrl_0_BRAM_PORTA_ADDR),
        .clka(axi_bram_ctrl_0_BRAM_PORTA_CLK),
        .dina(axi_bram_ctrl_0_BRAM_PORTA_DIN),
        .douta(axi_bram_ctrl_0_BRAM_PORTA_DOUT),
        .ena(axi_bram_ctrl_0_BRAM_PORTA_EN),
        .regcea(ilconstant_0_dout),
        .rsta(axi_bram_ctrl_0_BRAM_PORTA_RST),
        .wea(axi_bram_ctrl_0_BRAM_PORTA_WE));
  assign ilconstant_0_dout = 1'h1;
endmodule
