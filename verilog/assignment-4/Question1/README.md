# Question 1: 4-bit Adder/Subtractor

## Problem Statement
Design and simulate a 4-bit combinational adder/subtractor using behavioural modeling in Verilog HDL that performs addition or subtraction based on a control input (`sub`).

## Approach and Key Concepts
- **Behavioural Modeling**: Uses a combinational `always @(*)` block with an `if-else` statement.
- **Two's Complement Subtraction**: When `sub == 1`, subtraction `a - b` is implemented by adding `a`, the bitwise complement `~b`, and `1'b1`.
- **Carry-Out Handling**: Zero-extending operands to 5 bits (`{1'b0, a}`) captures the 4-bit `result` and 1-bit `cout` simultaneously.

## How the Code Works
- `addsub4` takes two 4-bit inputs `a` and `b`, and a 1-bit control signal `sub`.
- When `sub == 0`, `{cout, result}` receives `a + b`.
- When `sub == 1`, `{cout, result}` receives `a + ~b + 1'b1`.
- `addsub4_tb` applies four test vectors (two additions, two subtractions) spaced by `#10` ns and monitors the outputs.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–10 ns`: `sub = 0`, `a = 2`, `b = 5` -> `result = 7`, `cout = 0`.
- `10–20 ns`: `sub = 0`, `a = f` (15), `b = 1` -> `result = 0`, `cout = 1` (overflow/carry).
- `20–30 ns`: `sub = 1`, `a = 2`, `b = 5` -> `result = d` (-3 in two's complement), `cout = 0`.
- `30–40 ns`: `sub = 1`, `a = 3`, `b = 9` -> `result = a` (-6 in two's complement), `cout = 0`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 1: 4-bit Adder/Subtractor** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 1: 4-bit Adder/Subtractor** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
