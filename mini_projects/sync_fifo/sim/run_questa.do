
# -----------------------------------------------------------------------------
# run_questa.do
# Questa Sim batch script for compiling, simulating, and exporting DUT-only
# code coverage (statement, branch, condition, toggle).
# Run from sim/ with: vsim -c -do run_questa.do
# -----------------------------------------------------------------------------

vlib work

# Compile DUT with +cover=sbct so coverage measures work.sync_fifo only
vlog -sv +incdir+../tb_class +cover=sbct ../rtl/sync_fifo.sv
vlog -sv +incdir+../tb_class ../tb_class/fifo_if.sv ../tb_class/fifo_pkg.sv ../tb_class/tb_top.sv

vsim -c -coverage tb_top -do "coverage save -onexit fifo_cov.ucdb; run -all; quit -f"

vcover report -summary -instance=/tb_top/dut -output fifo_cov_summary.txt fifo_cov.ucdb
vcover report -details -instance=/tb_top/dut -output fifo_cov_report.txt fifo_cov.ucdb
echo "Saved DUT-only coverage summary to fifo_cov_summary.txt and detailed report to fifo_cov_report.txt"
