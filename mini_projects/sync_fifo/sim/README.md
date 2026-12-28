# Simulation Commands (QuestaSim 2024.1)

Run the clean baseline or inject each compile-time fault (`+define+FAULT1/2/3`) from `mini_projects/sync_fifo/`:

```bash
# 1. Create work library
vlib work

# 2. Compile Clean Baseline (default)
vlog -sv rtl/sync_fifo.sv tb_class/fifo_if.sv tb_class/fifo_pkg.sv tb_class/tb_top.sv
vsim -c tb_top -do "run -all; quit -f"

# 3. Compile & Run with Fault 1 (Missing !full guard)
vlog -sv +define+FAULT1 rtl/sync_fifo.sv tb_class/fifo_if.sv tb_class/fifo_pkg.sv tb_class/tb_top.sv
vsim -c tb_top -do "run -all; quit -f"

# 4. Compile & Run with Fault 2 (Broken full MSB check)
vlog -sv +define+FAULT2 rtl/sync_fifo.sv tb_class/fifo_if.sv tb_class/fifo_pkg.sv tb_class/tb_top.sv
vsim -c tb_top -do "run -all; quit -f"

# 5. Compile & Run with Fault 3 (Missing write_ptr wrap bit)
vlog -sv +define+FAULT3 rtl/sync_fifo.sv tb_class/fifo_if.sv tb_class/fifo_pkg.sv tb_class/tb_top.sv
vsim -c tb_top -do "run -all; quit -f"
```

> **Note:** Also compatible with Xilinx Vivado XSim (`tb_top.sv` + `rtl/sync_fifo.sv`). Standard SystemVerilog constructs are used throughout, so any IEEE 1800-2017 compliant simulator (QuestaSim, Vivado XSim, VCS, Xcelium) can compile and run the testbench.
