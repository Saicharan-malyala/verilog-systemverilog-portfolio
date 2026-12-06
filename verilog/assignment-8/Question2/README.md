# MOD-6 Counter

## Problem Statement
Design a MOD-6 counter using behavioural modeling in Verilog HDL that counts from 0 to 5 and automatically returns to 0 after reaching 5.

## Approach and Key Concepts
- 3-bit register `count[2:0]` sufficient to represent values `0` through `5`.
- Synchronous reset (`if (rst)`) sets `count <= 3'b000`.
- Terminal count comparison (`count == 3'b101`) wraps `count` back to `0`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`mod6`): 3-bit synchronous counter incrementing on `posedge clk` and resetting to `0` after `5`.
- [`codes/testbench.v`](codes/testbench.v) (`tb_mod6`): Drives a 10 ns clock, pulses `rst` for 10 ns, and simulates for 180 ns. *(Note: `endmodule` was cut off at the bottom of the source screenshot and restored for valid syntax.)*

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `count[2:0]` initializes to `0` during `rst = 1` and counts `0, 1, 2, 3, 4, 5` before wrapping back to `0` repeatedly.
