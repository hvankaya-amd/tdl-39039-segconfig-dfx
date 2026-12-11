transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+top  -L xil_defaultlib -L xilinx_vip -L xpm -L smartconnect_v1_0 -L proc_sys_reset_v5_0_17 -L axi_infrastructure_v1_1_0 -L axi_register_slice_v2_1_37 -L axi_vip_v1_1_23 -L ps11_vip_v1_0_5 -L mmi_v1_0_6 -L noc2_nmu_sim_v1_0_1 -L noc_mc_ddr5_phy_v1_0_5 -L noc2_nsu_sim_v1_0_2 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.top xil_defaultlib.glbl

do {top.udo}

run 1000ns

endsim

quit -force
