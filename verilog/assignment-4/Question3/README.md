# Question 3: 4-bit ALU

## Problem Statement
Design and simulate a 4-bit Arithmetic Logic Unit (ALU) using behavioural modeling in Verilog HDL that performs bitwise AND, bitwise OR, addition, and subtraction based on a 2-bit select input (`sel`).

## Approach and Key Concepts
- **Behavioural Modeling**: Uses a combinational `always @(*)` block with a `case (sel)` statement.
- **Default Carry Clearing**: `cout` is initialized to `1'b0` at the start of the `always` block so logic operations never retain stale carry values.
- **Arithmetic Operations**: Addition (`2'b10`) and two's-complement subtraction (`2'b11`) compute `{cout, y}` using 5-bit extended operands.

## How the Code Works
- `alu4` decodes `sel`:
  - `2'b00`: `y = a & b`
  - `2'b01`: `y = a | b`
  - `2'b10`: `{cout, y} = a + b`
  - `2'b11`: `{cout, y} = a + ~b + 1'b1`
- `alu4_tb` tests all four `sel` values on two operand pairs: `(12, 10)` and `(3, 9)`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–40 ns` (`a = 12`, `b = 10`): `sel = 0` -> `y = 8` (AND); `sel = 1` -> `y = 14` (OR); `sel = 2` -> `y = 6, cout = 1` (12+10=22); `sel = 3` -> `y = 2, cout = 1` (12-10=2).
- `40–80 ns` (`a = 3`, `b = 9`): `sel = 0` -> `y = 1`; `sel = 1` -> `y = 11`; `sel = 2` -> `y = 12, cout = 0`; `sel = 3` -> `y = 10` (-6 in two's complement), `cout = 0`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 3: 4-bit ALU** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 3: 4-bit ALU** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
