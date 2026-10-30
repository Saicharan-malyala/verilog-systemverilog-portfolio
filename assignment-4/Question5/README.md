# Question 5: 4-bit Ripple Carry Adder

## Problem Statement
Design and simulate a 4-bit Ripple Carry Adder (RCA) using behavioural modeling in Verilog HDL.

## Approach and Key Concepts
- **Behavioural Modeling**: Uses an `always @(*)` block with a `for` loop iterating over bit indices `0` to `3`.
- **Full-Adder Equations**: Computes each bit's `sum[i] = a[i] ^ b[i] ^ c[i]` and propagates `c[i+1] = (a[i] & b[i]) | (b[i] & c[i]) | (a[i] & c[i])`.

## How the Code Works
- `rca4` initializes `c[0] = cin`, ripples the carry through 4 iterations, and assigns `cout = c[4]`.
- `rca4_tb` applies 8 test cases covering zero addition, normal sums, carry-out generation (`15 + 1`), and maximum sum (`15 + 15 + 1`).

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–30 ns`: `(0+0+0) -> 0`, `(3+4+0) -> 7`, `(7+8+0) -> f` (15) with `cout = 0`.
- `30–60 ns`: `(f+1+0) -> sum=0, cout=1`; `(f+f+1) -> sum=f, cout=1`; `(9+6+1) -> sum=0, cout=1`.
- `60–80 ns`: `(5+a+0) -> sum=f, cout=0`; `(c+3+1) -> sum=0, cout=1`.
