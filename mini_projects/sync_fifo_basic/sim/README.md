# Simulation Guide — Counter FIFO (8×8)

Run commands from inside `sim/`.

## 1. QuestaSim Batch Run
```bash
vsim -c -do run_questa.do
```

## 2. Run Any Phase (Single Shared `sim/work/` Library)
Each phase writes its transcript directly into `../phases/<phase_dir>/transcript.log` so earlier logs are never overwritten.

```bash
# Batch mode (compile, simulate, back up transcript.log, exit)
vsim -c -do "set PHASE phase1;  set MODE batch; do run_phase.do"
vsim -c -do "set PHASE phase2a; set MODE batch; do run_phase.do"
vsim -c -do "set PHASE phase2b; set MODE batch; do run_phase.do"
vsim -c -do "set PHASE phase3;  set MODE batch; do run_phase.do"
vsim -c -do "set PHASE phase4;  set MODE batch; do run_phase.do"
vsim -c -do "set PHASE phase5;  set MODE batch; do run_phase.do"

# GUI mode (opens 11 unique signals & pauses on Wave tab)
vsim -do "set PHASE phase2a; set MODE gui; do run_phase.do"

# Optional zoom window for crisp 1–2 case screenshots (nanoseconds)
vsim -do "set PHASE phase2b; set MODE gui; set T_START 0; set T_END 220; do run_phase.do"
```

## 3. Direct Single-Command Compile (any simulator)
```bash
# QuestaSim / ModelSim (example: Phase 1)
vlog -sv ../sync_fifo_basic.sv ../sync_fifo_basic_tb.sv
vsim -c sync_fifo_basic_tb -do "run -all; quit -f"

# Icarus Verilog (Phase 1 basic check)
iverilog -g2012 -o fifo_sim ../sync_fifo_basic.sv ../sync_fifo_basic_tb.sv
vvp fifo_sim
```
