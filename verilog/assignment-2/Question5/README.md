# Question 5: 2:4 Decoder with Enable (Behavioural Modeling)

## Problem Statement
Design and simulate a 2-to-4 line decoder with an active-high enable input using behavioural modeling in Verilog HDL.

## Approach & Key Concepts
- **Behavioural Modeling:** Uses an `always @(*)` block combining an `if-else` enable check with a `case` statement.
- **One-Hot Output:** When `en == 1`, `y` asserts one of four bits (`0001`, `0010`, `0100`, `1000`) corresponding to `a`.

## How the Code Works
The `decoder2to4` module forces `y = 4'b0000` whenever `en == 1'b0`. When `en == 1'b1`, the `case (a)` block decodes the 2-bit input `a` into a 4-bit one-hot output `y`. The testbench tests all 4 values of `a` with `en = 0` and then with `en = 1`.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

From 0 to 40 ns (`en = 0`), `y[3:0]` remains `0` regardless of `a[1:0]`. From 40 to 80 ns (`en = 1`), `y[3:0]` outputs `1`, `2`, `4`, and `8` as `a[1:0]` steps through `0`, `1`, `2`, `3`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 5: 2:4 Decoder with Enable (Behavioural Modeling)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 5: 2:4 Decoder with Enable (Behavioural Modeling)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
