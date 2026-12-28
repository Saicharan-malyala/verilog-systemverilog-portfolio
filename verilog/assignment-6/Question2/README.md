# Question 2: D Flip-Flop with Synchronous Reset

## Problem Statement
Design a positive-edge-triggered D flip-flop with an active-high synchronous reset, and verify that `q` resets only on the rising edge of `clk` when `reset` is asserted.

## Approach & Key Concepts
- **Synchronous Reset**: The `always @(posedge clk)` sensitivity list only triggers on the rising clock edge.
- **Initial State**: `initial q = 1'b1;` sets a known starting value to observe the synchronous reset behavior clearly.

## How the Code Works
- On each `posedge clk`, if `reset` is `1`, `q <= 1'b0`; otherwise `q <= d`.
- `tb_synch` toggles `clk` every 5 ns and tests `reset = 1` followed by `reset = 0` and `reset = 1` again.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- `q` starts at `1` even though `reset` is `1` at `0 ns`, proving reset does not act asynchronously.
- At `5 ns` (`posedge clk`), `reset` transitions to `0` and `d` is `1`, so `q` remains `1`.
- At `10 ns`, `reset` is asserted (`1`) while `clk` is falling, so `q` stays `1` until the next `posedge clk` at `15 ns`, where `q` synchronously resets to `0`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 2: D Flip-Flop with Synchronous Reset** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 2: D Flip-Flop with Synchronous Reset** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
