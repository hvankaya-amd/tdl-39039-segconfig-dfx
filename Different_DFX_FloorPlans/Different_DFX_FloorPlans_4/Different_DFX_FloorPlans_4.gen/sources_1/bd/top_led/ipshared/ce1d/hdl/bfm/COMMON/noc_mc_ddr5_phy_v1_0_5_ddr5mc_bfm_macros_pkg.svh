`ifndef __NOC_MC_DDR5_PHY_V1_0_DDR5MC_BFM_MACROS_PKG_SVH__
`define __NOC_MC_DDR5_PHY_V1_0_DDR5MC_BFM_MACROS_PKG_SVH__


//////////////////////////////////////////////////////////////////////
//  Package: noc_mc_ddr5_phy_v1_0_5_ddr5mc_bfm_macros_pkg
//
//////////////////////////////////////////////////////////////////////

//MC top Global defines
//`define DDRMC5_BFM_NPP_VC_CREDIT_TIMEOUT_CNT 200000
`define DDRMC5_BFM_NPP_VC_CREDIT_TIMEOUT_CNT 0


// Common Macros package
package noc_mc_ddr5_phy_v1_0_5_ddr5mc_bfm_macros_pkg;

// Interface define
`ifndef BFM_SIMULATION
  `define noc_npp_if ddr5mc_bfm_na_noc_npp_if
`else
  `define noc_npp_if noc2_npp_ddrmc5_if
`endif


 //write chopper fsm states
typedef enum {IDLE, DATA_WAIT, DATA_WAIT_WRAP, DATA_POP} wchop_status_state_t;


// Typedef definition for debug interface 
typedef enum {
  NOP,
  WR_HEAD,
  WR_DATA,
  RD_HEAD,
  WR_RESP,
  RD_RESP,
  STRM,
  RSVD,
  LLR,
  ISR,
  BER,
  ISW,
  BEW,
  UNDEFINED
}pkt_type_e;

typedef struct packed {
  logic   [15:0]          npp_axid; //noc_flit[104:89]
  logic   [63:0]          npp_axaddr; //noc_flit[63:0]
  logic   [7:0]           npp_axlen; //noc_flit[71:64]
  logic   [2:0]           npp_axsize;//noc_flit[74:72]
  logic   [1:0]           npp_axburst;//noc_flit[76:75]
  logic   [0:0]           npp_axlock; //noc_flit[77:77]
  logic   [3:0]           npp_axcache; //noc_flit[81:78]
  logic   [2:0]           npp_axprot; //noc_flit[84:82]
  logic   [3:0]           npp_axqos; //noc_flit[88:85]
  logic   [15:0]          npp_axuser; //noc_flit[120:105]
}npp_flit_decode_axi_req_t;

typedef struct packed {
  logic   [127:0]         npp_data; //noc_flit[127:0]
  logic   [15:0]          npp_strb; //noc_flit[149:134]
}npp_flit_decode_axi_data_t;

typedef struct packed {
  logic   [1:0]           npp_resp; //noc_flit[133:132] //npp_misc_ctrl
}npp_flit_decode_axi_rsp_t;

typedef struct packed {
  logic   [7:0]           npp_tag; //noc_flit[141:134]
  logic   [11:0]          npp_src; //noc_flit[153:142]
  logic   [11:0]          npp_dst; //noc_flit[165:154]
  logic   [0:0]           npp_dst_par; //noc_flit[166:166]
  logic   [0:0]           npp_pri; //noc_flit[167:167]
  logic   [0:0]           npp_poison; //noc_flit[168:168]
  logic   [0:0]           npp_last; //noc_flit[170:170]
  logic   [0:0]           npp_dbi_par;  //noc_flit[171:171]
  logic   [9:0]           npp_ecc; //noc_flit[181:172]
}npp_flit_decode_noc_cntrl_t;

typedef struct /*packed*/ {
  logic   [2:0]           npp_vc_num;

  logic                   npp_wr_hdr_valid[5];
  bit   [7:0]             npp_wr_len_orig[5];
  bit   [7:0]             npp_wr_data_rcvd[5];
  
  int                     npp_rd_req_cnt[5];
  int                     npp_wr_req_cnt[5];
  int                     npp_wr_data_cnt[5]; 
  int                     npp_wr_rsp_cnt[5];
  int                     npp_rd_rsp_cnt[5];

  logic   [31:0]          npp_credit_left  [5];
  logic   [31:0]          npp_max_credit_exchange  [5];
}debug_internal_signals_t;

typedef struct {
  // Packet type
  pkt_type_e              pkt_type;
  pkt_type_e              pkt_qos;

  //UID
  logic [31:0]            npp_txn_uid; //bit[31] == 0 -> write ; bit[31] == 1 -> read
  
  // NPP Flit - AXI Req Payload Info
  npp_flit_decode_axi_req_t npp_req;

  logic   [127:0]         npp_data; //noc_flit[127:0]
  logic   [15:0]          npp_strb; //noc_flit[149:134]

  //NPP Flit - Control Info
  logic   [7:0]           npp_tag; //noc_flit[141:134]
  logic   [11:0]          npp_src; //noc_flit[153:142]
  logic   [11:0]          npp_dst; //noc_flit[165:154]
  logic   [0:0]           npp_pri; //noc_flit[167:167]
  logic   [0:0]           npp_last; //noc_flit[170:170]
  
  //Debug Internals
  logic   [2:0]           npp_vc_num;
  logic   [31:0]          npp_credit_left  [5];
  logic   [31:0]          npp_max_credit_exchange  [5];
}npp_flit_decode_npp_req_main_t;

typedef struct {
  int                     npp_rd_req_cnt[3]; // 0-LLR, 1-ISR, 2-BER
  int                     npp_wr_req_cnt[2]; // 0-ISW, 1-BEW
  int                     npp_wr_data_cnt[2]; // 0-ISW, 1-BEW
}npp_flit_decode_npp_req_main_ff_t;

typedef struct {
  // Packet type
  pkt_type_e              pkt_type;
  pkt_type_e              pkt_qos;

  //UID
  logic [31:0]            npp_txn_uid; //bit[31] == 0 -> write ; bit[31] == 1 -> read

  // NPP Flit - AXI Payload Info
  //logic   [15:0]          npp_axuser; //noc_flit[120:105]
  logic   [127:0]         npp_data; //noc_flit[127:0]
  logic   [1:0]           npp_resp; //noc_flit[133:132] //npp_misc_ctrl
  
  //NPP Flit - Control Info
  logic   [7:0]           npp_tag; //noc_flit[141:134]
  logic   [11:0]          npp_src; //noc_flit[153:142]
  logic   [11:0]          npp_dst; //noc_flit[165:154]
  logic   [0:0]           npp_pri; //noc_flit[167:167]
  logic   [0:0]           npp_last; //noc_flit[170:170]
  
  //Debug Internals
  logic   [2:0]           npp_vc_num;
  logic   [31:0]          npp_credit_left  [5];
  logic   [31:0]          npp_max_credit_exchange  [5];
}npp_flit_decode_npp_rsp_main_t;

typedef struct {
  logic   [0:0]           npp_rd_last; // will be asserted when axi_rvalid supposed to assert. i.e last read beat noc axi transaction 
  
  //Debug Internals
  int                     npp_rd_rsp_cnt[3]; // 0-LLR, 1-ISR, 2-BER
  int                     npp_wr_rsp_cnt[2]; // 0-ISW, 1-BEW

  //Mapped NPP Req
  npp_flit_decode_axi_req_t mapped_npp_req;
}npp_flit_decode_npp_rsp_main_ff_t;

typedef struct packed {
  npp_flit_decode_axi_req_t     npp_req;
  bit [8:0]                     npp_rd_len_lcl;
}npp_flit_decode_req_arr_t; 


// verbosity print macros 
 typedef enum bit[2:0] {DDR_NONE=0, DDR_LOW=1, DDR_MEDIUM=2, DDR_HIGH=3, DDR_FULL=4, DDR_DEBUG=5} verbosity_t;

`define bfm_info(TAG, MSG, MSG_LEVEL)   \
  if($test$plusargs("DDRMC5_BFM_NA_VERBOSITY_NONE")   && MSG_LEVEL <= 0       ||    \
     $test$plusargs("DDRMC5_BFM_NA_VERBOSITY_LOW")    && MSG_LEVEL <= 1       ||    \
     $test$plusargs("DDRMC5_BFM_NA_VERBOSITY_MEDIUM") && MSG_LEVEL <= 2       ||    \
     $test$plusargs("DDRMC5_BFM_NA_VERBOSITY_HIGH")   && MSG_LEVEL <= 3       ||    \
     $test$plusargs("DDRMC5_BFM_NA_VERBOSITY_FULL")   && MSG_LEVEL <= 4       ||    \
     $test$plusargs("DDRMC5_BFM_NA_VERBOSITY_DEBUG")  && MSG_LEVEL <= 5 ) begin     \
        $display("INFO: [%s] (%m) %0t : %s", TAG, $time, MSG);        \
  end

`define bfm_warning(TAG, MSG) \
  if(!($test$plusargs("IGNORE_WARNING"))) begin \
    $warning("[%s] (%m) %0t : WARNING: %s", TAG, $time, MSG); \
  end

`define bfm_error(TAG, MSG) \
  if($test$plusargs("VERBOSITY_ERR_TO_WARN")) begin \
    `bfm_warning(TAG, MSG) \
  end \
  else begin \
    $error("[%s] (%m) %0t : ERROR: %s", TAG, $time, MSG); \
  end

`define bfm_fatal(TAG, MSG) \
  if($test$plusargs("VERBOSITY_FATAL_TO_WARN")) begin \
    `bfm_warning(TAG, MSG) \
  end \
  else if($test$plusargs("VERBOSITY_FATAL_TO_ERR")) begin \
    `bfm_error(TAG, MSG) \
  end \
  else begin \
    $fatal(1,"[%s] (%m) %0t : ERROR: %s", TAG, $time, MSG); \
  end

`define ddr_info(MSG, LEVEL) \
  `bfm_info(TAG, MSG, LEVEL)

`define ddr_warning(MSG) \
  `bfm_warning(TAG, MSG)

`define ddr_error(MSG) \
  `bfm_error(TAG, MSG)

`define ddr_fatal(MSG) \
  `bfm_fatal(TAG, MSG)


endpackage
  

`endif 
