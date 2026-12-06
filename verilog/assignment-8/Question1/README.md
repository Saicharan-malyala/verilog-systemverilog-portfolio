# MOD-10 Counter

## Problem Statement
Design a MOD-10 counter using behavioural modeling in Verilog HDL that counts from 0 to 9 and automatically wraps around to 0 on the next clock edge.

## Approach and Key Concepts
- Synchronous reset (`if (rst)`) initializes `count` to `4'b0000`.
- Terminal count check (`count == 4'b1001`) resets the counter back to `0` after reaching `9`.
- Non-blocking assignments (`<=`) inside `always @(posedge clk)`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`mod10`): 4-bit synchronous counter incrementing on each rising edge of `clk` and wrapping from `9` to `0`.
- [`codes/testbench.v`](codes/testbench.v) (`tb_mod10`): Generates a 10 ns period clock (`#5`), asserts `rst` for 10 ns, and runs for 180 ns.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `rst` is high for the first 10 ns, holding `count[3:0]` at `0`.
- After `rst` goes low, `count` increments on each rising edge of `clk`: `0, 1, 2, 3, 4, 5, 6, 7, 8, 9`, then wraps to `0` and continues counting.
