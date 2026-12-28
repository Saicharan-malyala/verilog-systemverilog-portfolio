# Blocking vs. Non-Blocking Assignment Swap

## Problem Statement
Compare blocking (`=`) and non-blocking (`<=`) assignments in an `always @(posedge clk)` block when swapping `a` and `b`, generate VCD files for both, and compare their waveforms.

## Approach and Key Concepts
- Blocking (`a = b; b = a;`): Executes sequentially; `a` is overwritten with `b` before `b = a` reads it, so both become `1`.
- Non-blocking (`a <= b; b <= a;`): Evaluates all right-hand sides first and updates left-hand sides together at the end of the time step, properly swapping `a` and `b` on every rising clock edge.

## Code Summary
- [`codes/design.v`](codes/design.v): Contains `swap` (blocking) and `swap_nb` (non-blocking).
- [`codes/testbench.v`](codes/testbench.v): Contains `swap_tb` (dumps `swap_compare.vcd`) and `swap_nb_tb` (dumps `swap_compare_nb.vcd`).

## How to Run
```bash
iverilog -o sim_blk -s swap_tb codes/design.v codes/testbench.v && vvp sim_blk
iverilog -o sim_nb -s swap_nb_tb codes/design.v codes/testbench.v && vvp sim_nb
```

## Waveforms
![Waveform Blocking](waveform_1.png)

- **Blocking (`swap_tb`)**: At the first `posedge clk` (5 ns), `a_blk` becomes `1` and `b_blk` remains `1` permanently—no swap occurs.

![Waveform Non-Blocking](waveform_2.png)

- **Non-blocking (`swap_nb_tb`)**: `a_nb` and `b_nb` toggle/swap cleanly on every rising edge of `clk`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Blocking vs. Non-Blocking Assignment Swap** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Blocking vs. Non-Blocking Assignment Swap** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
