# Question 1: 4-bit Synchronous Up Counter

## Problem Statement
Design a 4-bit synchronous up counter that increments its count on every positive edge of `clk` and resets to `0` when `rst` is asserted.

## Approach & Key Concepts
- **Behavioral Counter**: Uses `always @(posedge clk or posedge rst)` with non-blocking assignments (`<=`).
- **4-bit Rollover**: `count + 4'd1` naturally wraps from `4'hf` (`15`) back to `4'h0` (`0`).

## How the Code Works
- When `rst = 1`, `count` is cleared to `4'b0000`.
- When `rst = 0`, `count` increments by `1` on each `posedge clk`.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- `rst` is high for `0 ns`–`12 ns`, holding `count[3:0]` at `0`.
- After `rst` drops to `0`, `count[3:0]` increments on each rising clock edge: `0, 1, 2, ..., 9, a, b, c, d, e, f, 0, 1`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 1: 4-bit Synchronous Up Counter** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Inspecting clock-edge transitions for **Question 1: 4-bit Synchronous Up Counter** on the Vivado waveform verifies synchronous count progression, modulus wrap-around, and reset behavior.
- **Next test case to add:** Add a mid-count reset/enable-toggle test case to verify count hold and clean recovery.
