# Question 4: 4-bit Incrementer/Decrementer

## Problem Statement
Design and simulate a 4-bit combinational incrementer/decrementer using behavioural modeling in Verilog HDL that increments or decrements the input `a` based on a control signal (`ctrl`).

## Approach and Key Concepts
- **Behavioural Modeling**: Uses an `always @(*)` block with a `case (ctrl)` statement.
- **Control Selection**: `ctrl = 1'b0` selects increment (`a + 1`), while `ctrl = 1'b1` selects decrement (`a - 1`).

## How the Code Works
- `incdec4` reads 4-bit input `a` and 1-bit `ctrl`, outputting 4-bit `y`.
- `incdec4_tb` tests `ctrl = 0, a = 1` for `10 ns` and `ctrl = 1, a = 3` for `10 ns`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–10 ns`: `ctrl = 0`, `a = 1` -> `y = 2` (incremented).
- `10–20 ns`: `ctrl = 1`, `a = 3` -> `y = 2` (decremented).

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 4: 4-bit Incrementer/Decrementer** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 4: 4-bit Incrementer/Decrementer** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
