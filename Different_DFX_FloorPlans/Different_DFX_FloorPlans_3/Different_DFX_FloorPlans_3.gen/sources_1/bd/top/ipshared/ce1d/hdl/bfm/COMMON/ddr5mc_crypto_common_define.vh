
`ifndef _ddrmc5_crypto_common_define_vh_
`define _ddrmc5_crypto_common_define_vh_

// D5_CRYPTO_MAIN_PRESENT set to 0 of no crypto logic instantiated else 1 - used for JTAG data path
`define D5_CRYPTO_MAIN_PRESENT    1'b1

// bits from efuse to enable features

`define D5_CRYPTO_EFUSE_XTS_ENA    41
`define D5_CRYPTO_EFUSE_GCM_ENA    42
`define D5_CRYPTO_EFUSE_GC_ENA     43

///

`define D5_ENC_TYPE_WIDTH 2
`define D5_MAX_KEY_USAGE_WIDTH 28
`define D5_REGION_NUM 16
`define D5_REGION_NUM_INDX_WIDTH 4

`define D5_AES_GCM 2'b01
`define D5_AES_XTS 2'b10

`define D5_REORDER_VEC_WIDTH                    12

`define D5_CRYPTO_DATA_WIDTH                    512
`define D5_CRYPTO_PAR_WIDTH                     8
`define D5_CRYPTO_BE_PAR_WIDTH                  4

`define D5_CT_64B_ADDR_WIDTH                    33
`define D5_CT_64B_ADDR_WIDTH_CQ                 39

`define D5_DC_64B_ADDR_WIDTH                    42
`define D5_DC_16B_ADDR_WIDTH                    35
`define D5_DC_4B_ADDR_WIDTH                     37

`define D5_NA2CRYPTO_XTS_WR_FIFO_DEPTH          8
`define D5_NA2CRYPTO_GCM_FIFO_DEPTH             8
`define D5_NA2CRYPTO_RD_FIFO_DEPTH              8
`define D5_NA2CRYPTO_WR_FIFO_WIDTH              ((`D5_REGION_NUM_INDX_WIDTH) +1+1+1+1+1 + (`D5_CT_64B_ADDR_WIDTH) +1+1+1+10+12+1+1+12+8+1+2 + (16*4) + (`D5_CRYPTO_BE_PAR_WIDTH) + (`D5_CRYPTO_DATA_WIDTH) + (`D5_CRYPTO_PAR_WIDTH))
`define D5_NA2CRYPTO_GCM_FIFO_WIDTH              ((`D5_REGION_NUM_INDX_WIDTH) +1+1+1+1+1+1 + (`D5_CT_64B_ADDR_WIDTH) +1+1+1+10+12+1+1+12+8+1+2 + (16*4) + (`D5_CRYPTO_BE_PAR_WIDTH) + (`D5_CRYPTO_DATA_WIDTH) + (`D5_CRYPTO_PAR_WIDTH))
`define D5_NA2CRYPTO_RD_FIFO_WIDTH              (1 + (`D5_REGION_NUM_INDX_WIDTH) +1+1+1 + (`D5_CT_64B_ADDR_WIDTH) +1+1+1+10+12+1+1+12+8+1+2)
`define D5_CRROB_QUEUE_DEPTH                    32
`define D5_CRROB_BUFADDR_WIDTH                  5
`define D5_CRROB_DAT_QUEUE_DEPTH                8
`define D5_CRROB_DAT_BUFADDR_WIDTH              3
`define D5_CRROB_FIFO_DEPTH                     4
`define D5_REKEY_FIFO_DEPTH                     16
`define D5_LOG2REKEY_FIFO_DEPTH                 3

`define D5_PWR_INDEX_WIDTH                      5
`define D5_NUM_KEY_WIDTH                        11

`define D5_KI_WIDTH                             256
`define D5_KDF_MSG_WIDTH                        256
`define D5_KO_WIDTH                             512
`define D5_HALF_KO_WIDTH                        (`D5_KO_WIDTH/2)
`define D5_KEY_ECC_WIDTH                        10
`define D5_GCM_KEY_WIDTH                        256
`define D5_XTS_KEY_WIDTH                        512
`define D5_AUTH_KEY_WIDTH                        256
`define D5_BIN_L                                11'd512

`define D5_KEY_CNT_WIDTH                        28
`define D5_KEY_ARRAY_DEPTH                      1024
`define D5_KEY_INDEX_WIDTH                      10

`define D5_PWR_FIFO_DEPTH                       2
`define D5_XTS_PIPE_DELAY                       48
`define D5_XTS_ZEROIZE_PIPE_DELAY               5 
`define D5_GCM_ZEROIZE_PIPE_DELAY               5 
`define D5_GCM_PIPE_DELAY                       48
`define D5_GCM_RDHIT_PIPE_DELAY                 28  //27 go to validout +1
`define D5_NA2DP_LATENCY                        3
`define D5_DP_RD_CH_FIFO_DEPTH                  4
`define D5_DP_XTS_WR_FIFO_DEPTH                 4
`define D5_DP_GCM_WR_FIFO_DEPTH                 4
`define D5_DP_CMDQ_ARB_CNTR_WIDTH               8

`define D5_XTS_QSIZE                            48
`define D5_XTS_QSIZELOG2                        6
`define D5_XTS_Q_AFULL_THRESHOLD                8

`define D5_CRROB_AFULL_THRESHOLD                8

`define D5_C_RESP_W_FIFO_DEPTH                  6
`define D5_C_RESP_R_FIFO_DEPTH                  6

`define D5_C_OKAY                               2'b00
`define D5_C_EXOKAY                             2'b01
`define D5_C_SLVERR                             2'b10
`define D5_C_DECERR                             2'b11

`define D5_CRROB_RD_HIT_FIFO_DEPTH              8

`define D5_GCM_QSIZE                            32
`define D5_GCM_QSIZELOG2                        5
`define D5_GCM_Q_AFULL_THRESHOLD                8

`define D5_GCM_EXT_IV_WIDTH                     32
`define D5_GCM_INT_IV_WIDTH                     28
`define D5_GCM_MAC_WIDTH                        96
`define D5_GCM_2ND_TAG_WIDTH                    512    // 16 * 32
`define D5_GCM_2ND_AUTH_INDX_WIDTH              16

`define D5_META_ILC_BASE_LSB                    7     // 1M (20bit) -> 128B (7bit) 

//Zeroization
`define D5_ZEROIZE_CNT_WIDTH                    4
`define D5_XTS_ZEROIZE_CNT_WIDTH                10

`define D5_GCM_KAT_MACSTRB                      16'hfff0
`define D5_GCM_KAT_CM_ENABLE                    1'b1
`define D5_GCM_KAT_KEYSPLIT                     1'b0                     
`define D5_GCM_KAT_DATASPLIT                    1'b0
`define D5_GCM_KAT_KEY_SIZE                     1'b1
`define D5_GCM_KAT_GCM_KEY                      256'h9774_9875_2580_2b9e_efe8_d4f8_44ea_04a6_5e66_7a2a_2475_439d_636f_a00e_efab_3db6
`define D5_GCM_KAT_KEY_MASK                     256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000
`define D5_GCM_KAT_ENC_GO_DATA                  512'h4def_4bb8_406f_2ba7_0000_0001_0000_0001_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000
`define D5_GCM_KAT_DEC_GO_DATA                  512'h4def_4bb8_406f_2ba7_0000_0001_0000_0001_90f6_8477_8a4c_c2cd_30fd_47c5_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000
`define D5_GCM_KAT_ENC_EN_DATA                  512'h3f3e_3d3c_3b3a_3938_3736_3534_3332_3130_2f2e_2d2c_2b2a_2928_2726_2524_2322_2120_1f1e_1d1c_1b1a_1918_1716_1514_1312_1110_0f0e_0d0c_0b0a_0908_0706_0504_0302_0100
`define D5_GCM_KAT_DEC_EN_DATA                  512'hb9a7_4ad5_1c15_a6bb_fdfc_f5c6_e6fb_064f_9df5_72d3_4597_85d2_221e_1dfc_6e91_5385_b819_2bcb_c8a5_bfea_f460_a973_37fe_9ad8_c5ab_0807_7af3_7755_7858_df0e_e111_28c1
`define D5_GCM_KAT_WDATAMASK                    512'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000
`define D5_GCM_KAT_ENC_MAC_OUT                  96'h90f6_8477_8a4c_c2cd_30fd_47c5
`define D5_GCM_KAT_ENC_DATA_OUT                 `D5_GCM_KAT_DEC_EN_DATA
`define D5_GCM_KAT_DEC_DATA_OUT                 `D5_GCM_KAT_ENC_EN_DATA

`define D5_GCM_KAT_GCM_KEY_N_CM                 256'h19a6_2219_f460_116d_3f4f_d071_eb0f_6ecd_43f0_974d_e5a6_d55f_532a_03f7_a813_7fed
`define D5_GCM_KAT_ENC_GO_DATA_N_CM             512'h9272_68c2_d22a_4aca_0000_0002_0000_0001_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000
`define D5_GCM_KAT_DEC_GO_DATA_N_CM             512'h9272_68c2_d22a_4aca_0000_0002_0000_0001_7e26_64f3_653e_96cb_2bff_8b57_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000
`define D5_GCM_KAT_ENC_EN_DATA_N_CM             512'h85b3_80da_6467_4aff_73eb_9a16_c3b6_04a0_0372_d6b6_4399_9fe2_0c2c_a11d_5cf2_64f0_bd86_a232_856f_38b5_cdde_6d96_1301_80f1_e7c2_f292_3d36_3113_4ee8_e7a3_fef1_f18a
`define D5_GCM_KAT_DEC_EN_DATA_N_CM             512'h7406_b1c1_15d6_a3a7_f0bf_da44_8ef2_0b8e_f6d0_95bc_36e2_ba29_6a67_3d7b_bf5b_871c_2764_71d3_8f98_33d1_0181_472c_e5eb_7dd6_cf30_75ec_6442_504a_c597_2666_c694_f75e
`define D5_GCM_KAT_ENC_MAC_OUT_N_CM             96'h7e26_64f3_653e_96cb_2bff_8b57
`define D5_GCM_KAT_ENC_DATA_OUT_N_CM            `D5_GCM_KAT_DEC_EN_DATA_N_CM
`define D5_GCM_KAT_DEC_DATA_OUT_N_CM            `D5_GCM_KAT_ENC_EN_DATA_N_CM

`define D5_XTS_KAT_KEY_SIZE                     1'b1
`define D5_XTS_KAT_WBLOCKSTRB                   2'b11
`define D5_XTS_KAT_CM_ENABLE                    1'b1
`define D5_XTS_KAT_KEYSPLIT                     1'b0                     
`define D5_XTS_KAT_DATASPLIT                    1'b0
`define D5_XTS_KAT_TWEAKSPLIT                   1'b0
`define D5_XTS_KAT_TWEAKCTX                     1'b0
`define D5_XTS_KAT_TWEAKINC4                    1'b0
`define D5_XTS_KAT_TWEAKOFF2                    1'b0
`define D5_XTS_KAT_XTS_TWEAKKEY                 256'h0381_1823_dfa8_5766_932e_6a63_c279_753e_b29e_b555_82ad_f48c_3faa_7ac6_02be_6ee8
`define D5_XTS_KAT_KEY_TWEAKKEY_MASK            256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000
`define D5_XTS_KAT_XTS_TWEAK                    128'h0000_0000_0000_0000_0000_0000_0182_6740
`define D5_XTS_KAT_KEY_TWEAK_MASK               128'h0000_0000_0000_0000_0000_0000_0000_0000
`define D5_XTS_KAT_XTS_KEY                      256'hd3a3_83fc_8723_0f2b_1842_ae0f_4a6a_53fb_bff6_4283_261d_613c_02ac_6f9e_10fe_cccb
`define D5_XTS_KAT_KEY_KEY_MASK                 256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000
`define D5_XTS_KAT_ENC_WDATA0                   256'h3a98_a321_6342_0291_4f32_2208_4ddd_38d6_edd6_818c_88a7_651b_3143_98f9_46d9_59d6
`define D5_XTS_KAT_ENC_WDATA1                   256'hd916_2275_78e5_72cf_8645_21e3_3f1d_8719_d282_0d44_64f8_419b_bbbd_d75b_ade8_3c69
`define D5_XTS_KAT_DEC_WDATA0                   256'hdac3_0502_aabc_4b3b_e742_55fa_bfd3_9c42_66bd_a837_8716_5287_c5ed_bc70_cbd4_7f6e
`define D5_XTS_KAT_DEC_WDATA1                   256'h5b96_837e_2f90_b814_be66_8ddb_d2ac_2753_97e2_2107_4b1e_42d0_b37e_9b98_b313_e209
`define D5_XTS_KAT_WDATA_MASK                   256'h0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000
`define D5_XTS_KAT_XTS_TIN                      128'h0000_0000_0000_0000_0000_0000_0000_0000
`define D5_XTS_KAT_KEY_TIN_MASK                 128'h0000_0000_0000_0000_0000_0000_0000_0000

`define D5_XTS_KAT_ENC_DATA_OUT0                `D5_XTS_KAT_DEC_WDATA0
`define D5_XTS_KAT_ENC_DATA_OUT1                `D5_XTS_KAT_DEC_WDATA1
`define D5_XTS_KAT_DEC_DATA_OUT0                `D5_XTS_KAT_ENC_WDATA0
`define D5_XTS_KAT_DEC_DATA_OUT1                `D5_XTS_KAT_ENC_WDATA1
`define D5_XTS_KAT_DATA_OUT_MASK                `D5_XTS_KAT_WDATA_MASK
`define D5_XTS_KAT_XTS_TOUT                     `D5_XTS_KAT_XTS_TIN
`define D5_XTS_KAT_KEY_TOUT_MASK                `D5_XTS_KAT_KEY_TIN_MASK

`define D5_XTS_KAT_XTS_TWEAKKEY_N_CM            256'h44b8_e230_ead5_7859_fe2c_c72d_1d8f_c340_7d78_759c_0433_034f_c0a8_8471_1526_7b8a
`define D5_XTS_KAT_XTS_TWEAK_N_CM               128'h0000_0000_0000_0000_0000_0000_0200_0003
`define D5_XTS_KAT_XTS_KEY_N_CM                 256'h13a8_fae3_928e_1ef5_c24f_b7cb_a3aa_171c_b502_b2e6_7df3_1eac_dbee_9244_262e_380f
`define D5_XTS_KAT_ENC_WDATA0_N_CM              256'h1f1e_1d1c_1b1a_1918_1716_1514_1312_1110_0f0e_0d0c_0b0a_0908_0706_0504_0302_0100
`define D5_XTS_KAT_ENC_WDATA1_N_CM              256'h3f3e_3d3c_3b3a_3938_3736_3534_3332_3130_2f2e_2d2c_2b2a_2928_2726_2524_2322_2120
`define D5_XTS_KAT_DEC_WDATA0_N_CM              256'he71d_12f4_5e85_4386_568b_cd2a_b57e_294d_4871_73d6_c18b_55ea_6a92_6101_99f2_57d2
`define D5_XTS_KAT_DEC_WDATA1_N_CM              256'h4e65_aec9_99a8_26ed_8b03_5ac1_f777_a052_827f_01d9_d1d4_2ae0_2f5e_72d9_4bbe_7510

`define D5_XTS_KAT_ENC_DATA_OUT0_N_CM           `D5_XTS_KAT_DEC_WDATA0_N_CM
`define D5_XTS_KAT_ENC_DATA_OUT1_N_CM           `D5_XTS_KAT_DEC_WDATA1_N_CM
`define D5_XTS_KAT_DEC_DATA_OUT0_N_CM           `D5_XTS_KAT_ENC_WDATA0_N_CM
`define D5_XTS_KAT_DEC_DATA_OUT1_N_CM           `D5_XTS_KAT_ENC_WDATA1_N_CM


`define D5_KDF_KAT_KEY_GDN_KI                   256'h67B4B4C0245B0838E41F9038A65C6A30523FC9E5EAD1823858646AFFD96A1557  
`define D5_KDF_KAT_MSG                          {32'h00000001, 128'h83983F0EF6A085F6C7C7373F2C4EDF87, 1'b1, 95'b0}
`define D5_KDF_KEY_OUT                          512'hBA510161F928F98E2A69631BC01FDFD35539A5F4B682B6E859B5E9DDC30B8CD508A58D100C6D5F21368C5BD385DB27D00526B12FE48C99AC450D19BC3E99933F
                                                     
`define D5_AUTH_FAIL_NUM_WIDTH                   8
`define D5_TOTAL_AUTH_FAIL_WIDTH                 20

`define D5_CRYPTO_D32_RANGE_0                    31:0
`define D5_CRYPTO_D32_RANGE_1                    63:32
`define D5_CRYPTO_D32_RANGE_2                    95:64
`define D5_CRYPTO_D32_RANGE_3                    127:96
`define D5_CRYPTO_D32_RANGE_4                    159:128
`define D5_CRYPTO_D32_RANGE_5                    191:160
`define D5_CRYPTO_D32_RANGE_6                    223:192
`define D5_CRYPTO_D32_RANGE_7                    255:224

//lockdown mem clear request 
`define D5_MEM_CLR_DLY_WIDTH                     4

`endif
