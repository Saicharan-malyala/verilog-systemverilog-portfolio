# Question 7: 4-bit Comparator (Behavioural Modeling)

## Problem Statement
Design and simulate a 4-bit magnitude comparator using behavioural modeling in Verilog HDL to check whether two 4-bit numbers are equal (`eq`), greater than (`gt`), or less than (`lt`) each other.

## Approach & Key Concepts
- **Behavioural Modeling:** Uses an `always @(*)` block with default assignments (`0`) followed by `if / else if / else` relational comparisons (`==`, `>`).
- **Self-Checking Testbench:** Exhaustively tests all 256 `(a, b)` pairs using nested `for` loops and reports any mismatch.

## How the Code Works
The `comparator4bit` module resets `eq`, `gt`, and `lt` to `0`, then sets `eq = 1` if `a == b`, `gt = 1` if `a > b`, or `lt = 1` otherwise. The testbench iterates `i` and `j` from `0` to `15` with 5 ns steps, verifying all 256 combinations with zero errors.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

The waveform shows `a[3:0]` incrementing from `0` to `c` while `b[3:0]` sweeps `0` to `f` in each step. `eq` pulses high whenever `a == b`, `gt` is high when `a > b`, `lt` is high when `a < b`, and `errors[31:0]` remains `00000000` throughout.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 7: 4-bit Comparator (Behavioural Modeling)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 7: 4-bit Comparator (Behavioural Modeling)** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
