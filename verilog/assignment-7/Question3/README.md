# Question 3: 4-bit Up/Down Counter

## Problem Statement
Design a 4-bit synchronous counter that counts up when `up = 1` and counts down when `up = 0` on each positive edge of `clk`.

## Approach & Key Concepts
- **Direction Control**: `if (up)` increments `count`; `else` decrements `count`.
- **Asynchronous Reset**: `rst` clears `count` to `4'b0000`.

## How the Code Works
- `updown_counter4` resets `count` to `0` while `rst = 1`.
- When `rst = 0`, `up = 1` counts upward (`+ 4'd1`) and `up = 0` counts downward (`- 4'd1`).

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- After `rst` deasserts at `12 ns` with `up = 1`, `count[3:0]` counts up from `0` to `6`.
- At `72 ns`, `up` switches to `0`, and `count[3:0]` reverses direction: `5, 4, 3, 2, 1, 0, f, e, d, c`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 3: 4-bit Up/Down Counter** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Inspecting clock-edge transitions for **Question 3: 4-bit Up/Down Counter** on the Vivado waveform verifies synchronous count progression, modulus wrap-around, and reset behavior.
- **Next test case to add:** Add a mid-count reset/enable-toggle test case to verify count hold and clean recovery.
