# Question 6: 4-bit Carry Look-Ahead Adder

## Problem Statement
Design and simulate a 4-bit Carry Look-Ahead Adder (CLA) using behavioural modeling in Verilog HDL.

## Approach and Key Concepts
- **Generate and Propagate**: Computes bit-wise carry generate `g = a & b` and carry propagate `p = a ^ b`.
- **Parallel Carry Equations**: Evaluates `c[1]` through `c[4]` directly from `g`, `p`, and `cin` without waiting for carry ripple.
- **Sum Computation**: Computes `sum = p ^ c[3:0]` and `cout = c[4]`.

## How the Code Works
- `cla4` computes `g`, `p`, all look-ahead carries `c[1:4]`, `sum`, and `cout` inside `always @(*)`.
- `cla4_tb` applies the same 8 test vectors as the RCA testbench to verify identical functional results.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–30 ns`: `(0+0+0) -> 0`, `(3+4+0) -> 7`, `(7+8+0) -> f` with `cout = 0`.
- `30–60 ns`: `(f+1+0) -> sum=0, cout=1`; `(f+f+1) -> sum=f, cout=1`; `(9+6+1) -> sum=0, cout=1`.
- `60–80 ns`: `(5+a+0) -> sum=f, cout=0`; `(c+3+1) -> sum=0, cout=1`.
