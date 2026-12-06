# Question 2: 4-bit Synchronous Down Counter

## Problem Statement
Design a 4-bit synchronous down counter that decrements its count on every positive edge of `clk` and resets to `0` when `rst` is asserted.

## Approach & Key Concepts
- **Behavioral Down Counter**: Uses `always @(posedge clk or posedge rst)` and `count <= count - 4'd1`.
- **4-bit Underflow**: Subtracting `1` from `4'h0` wraps to `4'hf` (`15`).

## How the Code Works
- `rst = 1` clears `count` to `4'b0000`.
- `rst = 0` decrements `count` by `1` on every `posedge clk`.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- `rst` holds `count[3:0]` at `0` for `0 ns`–`12 ns`.
- Once `rst` goes low, `count[3:0]` decrements on each `posedge clk`: `0, f, e, d, c, b, a, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, f`.
