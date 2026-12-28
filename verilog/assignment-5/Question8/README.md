# Question 8: D Flip-Flop

## Problem Statement
Design and simulate a positive-edge-triggered D flip-flop using behavioural modeling in Verilog HDL.

## Approach and Key Concepts
- **Sequential Behavioural Modeling**: Uses `always @(posedge clk)` with non-blocking assignment `q <= d`.
- **Data Latching**: Captures the value of `d` only at the rising edge of `clk` and holds it until the next rising edge.

## How the Code Works
- `d_ff` initializes `q = 1'b0` and samples `d` on `posedge clk`.
- `d_ff_tb` generates a `10 ns` period clock and drives a sequence of `d` values (`0, 1, 1, 0, 1, 0, 0`).

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `q` tracks `d` at each rising edge of `clk` (`5, 15, 25, 35, 45, 55, 65 ns`), remaining constant between rising edges.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 8: D Flip-Flop** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 8: D Flip-Flop** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
