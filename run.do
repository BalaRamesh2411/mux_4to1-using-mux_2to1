vlib work
vlog +acc mux_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all
