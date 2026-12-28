# Question 4: 2:1 Multiplexer (Dataflow Modeling)

## Problem Statement
Design a 2:1 multiplexer using dataflow modeling in Verilog HDL.

## Approach & Key Concepts
- **Dataflow Modeling:** Uses a continuous `assign` statement with the ternary conditional operator (`?:`).
- **Concise Selection:** `assign y = sel ? i1 : i0;`.

## How the Code Works
The `mux2to1` module continuously selects `i1` when `sel` is `1` and `i0` when `sel` is `0`. The testbench sweeps all 8 combinations of `{sel, i1, i0}` at 10 ns intervals.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

From 0 to 40 ns (`sel = 0`), `y` follows `i0`. From 40 to 80 ns (`sel = 1`), `y` follows `i1`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 4: 2:1 Multiplexer (Dataflow Modeling)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 4: 2:1 Multiplexer (Dataflow Modeling)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
