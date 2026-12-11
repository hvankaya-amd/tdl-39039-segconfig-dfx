create_pblock pblock_1
add_cells_to_pblock [get_pblocks pblock_1] [get_cells -quiet [list top_i/RP1]]
resize_pblock [get_pblocks pblock_1] -add {CLOCKREGION_X4Y4:CLOCKREGION_X5Y4}
set_property SNAPPING_MODE ON [get_pblocks pblock_1]
set_property IS_SOFT FALSE [get_pblocks pblock_1]


# set_property LOC NOC2_NSU512_X1Y5 [get_cells {top_i/axi_noc_0/inst/M00_AXI_nsu/*/NOC2_NSU512_INST}]
