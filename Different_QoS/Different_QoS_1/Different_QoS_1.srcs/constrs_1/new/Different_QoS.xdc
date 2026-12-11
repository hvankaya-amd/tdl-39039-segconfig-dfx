create_pblock pblock_1
add_cells_to_pblock [get_pblocks pblock_1] [get_cells -quiet [list top_i/RP1_RM1_0]]
resize_pblock [get_pblocks pblock_1] -add {SLICE_X128Y284:SLICE_X183Y375 \
                                           BLI_X2368Y1:BLI_X3583Y1 \
                                           BUFG_FABRIC_ULVT_X3Y72:BUFG_FABRIC_ULVT_X3Y95 \
                                           DSP58_CPLX_X4Y142:DSP58_CPLX_X5Y187 \
                                           DSP_X8Y142:DSP_X11Y187 \
                                           IRI_QUAD_X87Y1164:IRI_QUAD_X126Y1559 \
                                           MISR_X1Y3:MISR_X1Y3 \
                                           NOC2_NMU512_X4Y7:NOC2_NMU512_X4Y8 \
                                           NOC2_NSU512_X1Y6:NOC2_NSU512_X1Y7 \
                                           RAMB18_X7Y142:RAMB18_X12Y187 \
                                           RAMB36_X7Y71:RAMB36_X12Y93 \
}
set_property SNAPPING_MODE ON [get_pblocks pblock_1]
set_property IS_SOFT FALSE [get_pblocks pblock_1]


