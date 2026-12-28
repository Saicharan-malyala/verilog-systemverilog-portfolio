# MOD-12 Counter

## Problem Statement
Design a MOD-12 counter using behavioural modeling in Verilog HDL that counts from 0 to 11 and automatically returns to 0 after reaching 11.

## Approach and Key Concepts
- 4-bit register `count[3:0]` representing values `0` (`4'b0000`) to `11` (`4'b1011`).
- Synchronous reset and terminal-count wrap-around inside `always @(posedge clk)`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`mod12`): Increments `count` on each `posedge clk` and wraps to `0` when `count == 4'b1011`.
- [`codes/testbench.v`](codes/testbench.v) (`tb_mod12`): Generates a 10 ns clock, applies `rst = 1` for 10 ns, and runs for 180 ns.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `count[3:0]` counts `0` through `b` (11 in hex) after `rst` deasserts, then wraps to `0` and repeats.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **MOD-12 Counter** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Inspecting clock-edge transitions for **MOD-12 Counter** on the Vivado waveform verifies synchronous count progression, modulus wrap-around, and reset behavior.
- **Next test case to add:** Add a mid-count reset/enable-toggle test case to verify count hold and clean recovery.
