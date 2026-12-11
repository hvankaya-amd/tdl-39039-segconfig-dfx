
create_clock -name clk_pl_0 -period 3.000 [get_pins -filter {REF_PIN_NAME=~PMCRCLKCLKINT[0]} -of [get_cells PS11_inst]]








####Location constraint for master PS11 instance

set_property LOC PS11_X0Y0 [get_cells -hierarchical -filter {NAME =~ "*PS11_inst"}]
