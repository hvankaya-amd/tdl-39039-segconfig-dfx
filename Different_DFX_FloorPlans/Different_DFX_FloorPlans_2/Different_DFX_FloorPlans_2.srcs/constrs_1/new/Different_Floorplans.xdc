create_pblock pblock_1
add_cells_to_pblock [get_pblocks pblock_1] [get_cells -quiet [list top_i/RP1]]
resize_pblock [get_pblocks pblock_1] -add {CLOCKREGION_X4Y4:CLOCKREGION_X5Y4}
set_property SNAPPING_MODE ON [get_pblocks pblock_1]
set_property IS_SOFT FALSE [get_pblocks pblock_1]
create_pblock pblock_2
add_cells_to_pblock [get_pblocks pblock_2] [get_cells -quiet [list top_i/RP2]]
resize_pblock [get_pblocks pblock_2] -add {CLOCKREGION_X5Y2:CLOCKREGION_X6Y2}
set_property SNAPPING_MODE ON [get_pblocks pblock_2]
set_property IS_SOFT FALSE [get_pblocks pblock_2]
