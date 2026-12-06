# Question 7: 4-bit PIPO Shift Register

## Problem Statement
Design a 4-bit Parallel-In Parallel-Out (PIPO) register and verify parallel data loading and output on the active clock edge.

## Approach & Key Concepts
- **Parallel Register**: `q <= d;` captures all 4 bits simultaneously on `posedge clk`.
- **Asynchronous Reset**: `rst = 1` clears `q` to `4'b0000`.

## How the Code Works
- When `rst = 1`, `q` is reset to `0`.
- When `rst = 0`, `q` updates to `d` on every `posedge clk`.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- `q[3:0]` captures `d[3:0]` (`a`, `5`, `f`, `6`, `9`) on each rising edge of `clk`.
- The brief 1 ns glitch of `d = 4'b0011` (`3`) between clock edges is ignored, demonstrating edge-triggered sampling.
