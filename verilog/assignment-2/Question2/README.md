# Question 2: 2:1 Multiplexer (Behavioural Modeling)

## Problem Statement
Design and simulate a 2:1 multiplexer using behavioural modeling in Verilog HDL.

## Approach & Key Concepts
- **Behavioural Modeling:** Uses an `always @(*)` block with an `if-else` conditional statement.
- **Select Control:** Routes `i0` to `y` when `sel == 1'b0`, and `i1` to `y` otherwise.

## How the Code Works
The `mux2to1` module monitors `i0`, `i1`, and `sel`. When `sel` is `0`, `y` follows `i0`; when `sel` is `1`, `y` follows `i1`. The testbench exhaustively tests all 8 combinations of `{sel, i1, i0}` with 10 ns delays.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

From 0 to 40 ns (`sel = 0`), `y` mirrors `i0`. From 40 to 80 ns (`sel = 1`), `y` mirrors `i1`, confirming correct 2:1 multiplexing.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 2: 2:1 Multiplexer (Behavioural Modeling)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 2: 2:1 Multiplexer (Behavioural Modeling)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
