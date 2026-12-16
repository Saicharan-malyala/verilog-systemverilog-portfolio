# -----------------------------------------------------------------------------
# sim/run_phase.do
# Single-project QuestaSim runner for Counter FIFO (8x8).
# Uses ONE shared work/ library and saves each phase's transcript into its own
# folder (../phases/<phase_dir>/transcript.log) so prior logs are never wiped.
#
# Run from sim/:
#   Batch (saves transcript.log and exits):
#     vsim -c -do "set PHASE phase2a; set MODE batch; do run_phase.do"
#
#   GUI (saves transcript.log, loads 11 clean signals, zooms full, pauses on Wave tab):
#     vsim -do "set PHASE phase2a; set MODE gui; do run_phase.do"
#
# Valid PHASE values: phase1, phase2a, phase2b, phase3, phase4, phase5
# Optional zoom overrides in GUI mode (nanoseconds):
#     vsim -do "set PHASE phase2b; set MODE gui; set T_START 0; set T_END 260; do run_phase.do"
# -----------------------------------------------------------------------------

if {![info exists PHASE]} { set PHASE phase1 }
if {![info exists MODE]}  { set MODE  batch  }

if {![file exists "work/_info"]} {
    vlib work
}
vmap work work

switch -- $PHASE {
    phase1 {
        set TB_FILE ../sync_fifo_basic_tb.sv
        set TB_TOP  sync_fifo_basic_tb
        set OUT_DIR ../phases/phase1_basic
    }
    phase2a {
        set TB_FILE ../phases/phase2a_reset/phase2a_reset_tb.sv
        set TB_TOP  phase2a_reset_tb
        set OUT_DIR ../phases/phase2a_reset
    }
    phase2b {
        set TB_FILE ../phases/phase2b_boundary/phase2b_boundary_tb.sv
        set TB_TOP  phase2b_boundary_tb
        set OUT_DIR ../phases/phase2b_boundary
    }
    phase3 {
        set TB_FILE ../phases/phase3_wrap/phase3_wrap_tb.sv
        set TB_TOP  phase3_wrap_tb
        set OUT_DIR ../phases/phase3_wrap
    }
    phase4 {
        set TB_FILE ../phases/phase4_data_burst/phase4_data_burst_tb.sv
        set TB_TOP  phase4_data_burst_tb
        set OUT_DIR ../phases/phase4_data_burst
    }
    phase5 {
        set TB_FILE ../phases/phase5_random_stress/phase5_random_stress_tb.sv
        set TB_TOP  phase5_random_stress_tb
        set OUT_DIR ../phases/phase5_random_stress
    }
    default {
        puts "ERROR: Unknown PHASE '$PHASE'. Use: phase1, phase2a, phase2b, phase3, phase4, phase5"
        if {$MODE eq "batch"} { quit -code 1 } else { return }
    }
}

set LOG_OUT "$OUT_DIR/transcript.log"
file mkdir $OUT_DIR

vlog -sv ../sync_fifo_basic.sv $TB_FILE

if {$MODE eq "gui"} {
    vsim -l $LOG_OUT -voptargs=+acc $TB_TOP
    view wave
    configure wave -namecolwidth 190
    configure wave -valuecolwidth 80
    configure wave -timelineunits ns

    add wave -divider "CLOCK & RESET"
    add wave -noupdate /$TB_TOP/DUT/clk
    add wave -noupdate /$TB_TOP/DUT/rst_n

    add wave -divider "WRITE INTERFACE"
    add wave -noupdate /$TB_TOP/DUT/wr_en
    add wave -noupdate -radix unsigned /$TB_TOP/DUT/data_in
    add wave -noupdate -radix unsigned /$TB_TOP/DUT/wr_ptr
    add wave -noupdate /$TB_TOP/DUT/full

    add wave -divider "READ INTERFACE"
    add wave -noupdate /$TB_TOP/DUT/rd_en
    add wave -noupdate -radix unsigned /$TB_TOP/DUT/data_out
    add wave -noupdate -radix unsigned /$TB_TOP/DUT/rd_ptr
    add wave -noupdate /$TB_TOP/DUT/empty

    add wave -divider "OCCUPANCY"
    add wave -noupdate -radix unsigned /$TB_TOP/DUT/count

    run -all
    if {[info exists T_START] && [info exists T_END]} {
        wave zoom range "${T_START}ns" "${T_END}ns"
    } else {
        wave zoom full
    }
    puts "GUI paused on Wave tab. Transcript backed up to $LOG_OUT"
    puts "Tip: Capture screenshot and save to $OUT_DIR/waveform.png"
} else {
    vsim -c -l $LOG_OUT $TB_TOP -do "run -all; quit -f"
    puts "Batch complete. Transcript backed up to $LOG_OUT"
}
