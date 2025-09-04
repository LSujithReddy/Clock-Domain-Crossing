vlib work
vlog cdc_tb.sv +acc
vsim cdc_testbench -l runlog
add wave *
run -all
