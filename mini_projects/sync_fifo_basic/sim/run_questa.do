# -----------------------------------------------------------------------------
# run_questa.do
# Questa Sim batch run for Counter FIFO (8x8) flat layout.
# Run from sim/ with: vsim -c -do run_questa.do
# -----------------------------------------------------------------------------

if {![file exists "work/_info"]} {
    vlib work
}
vmap work work

vlog -sv ../sync_fifo_basic.sv ../sync_fifo_basic_tb.sv
vsim -c sync_fifo_basic_tb -do "run -all; quit -f"
