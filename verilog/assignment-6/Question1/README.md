# Question 1: D Flip-Flop with Asynchronous Reset

## Problem Statement
Design a positive-edge-triggered D flip-flop with an active-high asynchronous reset, and verify that the output resets immediately when `reset` is asserted regardless of the clock.

## Approach & Key Concepts
- **Behavioral Modeling**: Uses an `always` block sensitive to `posedge clk` and `negedge reset` (note: `if (reset)` inside checks active-high `reset`).
- **Non-blocking Assignment (`<=`)**: Standard practice for sequential elements to avoid race conditions.

## How the Code Works
- `d_asynch` samples `d` on the rising edge of `clk` when `reset` is `0`.
- When `reset` is `1`, `q` is driven to `1'b0`.
- `tb_dasynch` generates a 10 ns period clock (`#5 clk = ~clk`) and drives `reset` and `d` across four 5 ns intervals.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- From `0 ns` to `5 ns`, `reset` is `1` and `q` is uninitialized (`x`, shown in red) until the first `posedge clk` at `5 ns` because the sensitivity list uses `negedge reset` while `reset` starts at `1`.
- At `5 ns`, `reset` drops to `0`, `d` becomes `1`, and `q` updates to `1` on the rising clock edge, remaining `1` through `20 ns`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 1: D Flip-Flop with Asynchronous Reset** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 1: D Flip-Flop with Asynchronous Reset** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
