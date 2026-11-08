# Question 8: 4-bit Ring Counter

## Problem Statement
Design a 4-bit ring counter using a shift-register structure and verify the circular shifting sequence.

## Approach & Key Concepts
- **One-Hot Initialization**: `rst = 1` initializes `q` to `4'b0001` so a single `1` circulates.
- **Circular Left Shift**: `q <= {q[2:0], q[3]};` feeds the MSB back into the LSB.

## How the Code Works
- During `rst = 1`, `q` is set to `4'b0001`.
- On each `posedge clk` after `rst` goes low, the `1` rotates through `0001 -> 0010 -> 0100 -> 1000 -> 0001`.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- `q[3:0]` starts at `1` (`0001`) while `rst = 1`.
- After `rst` drops at `12 ns`, `q[3:0]` cycles through `1, 2, 4, 8, 1, 2, 4, 8, 1, 2` on consecutive rising clock edges.
