# Question 6: 1-bit Comparator (Dataflow Modeling)

## Problem Statement
Design a 1-bit comparator using dataflow modeling to check whether two inputs are equal (`eq`), whether the first input is greater than the second (`gt`), and whether the first input is less than the second (`lt`).

## Approach & Key Concepts
- **Dataflow Modeling:** Uses continuous `assign` statements with Boolean operators (`~`, `^`, `&`).
- **Comparator Logic:** `eq = ~(a ^ b)` (XNOR), `gt = a & ~b`, and `lt = ~a & b`.

## How the Code Works
The `comparator1bit_df` module continuously evaluates `eq`, `gt`, and `lt` for 1-bit inputs `a` and `b`. The testbench applies all four combinations (`00`, `01`, `10`, `11`).

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

The waveform shows `eq = 1` when `a == b` (`00` and `11`), `lt = 1` when `a = 0, b = 1`, and `gt = 1` when `a = 1, b = 0`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 6: 1-bit Comparator (Dataflow Modeling)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 6: 1-bit Comparator (Dataflow Modeling)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
