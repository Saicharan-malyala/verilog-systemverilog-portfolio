# Question 6: 4-bit PISO Shift Register

## Problem Statement
Design a 4-bit Parallel-In Serial-Out (PISO) shift register and verify parallel loading and serial data shifting.

## Approach & Key Concepts
- **Load/Shift Multiplexing**: `if (load) sr <= pin;` loads all 4 bits in parallel; `else sr <= {sr[2:0], 1'b0};` shifts bits out serially through `sout = sr[3]`.

## How the Code Works
- `rst = 1` clears `sr` to `4'b0000`.
- When `load = 1`, `pin[3:0]` is loaded into `sr` on `posedge clk`.
- When `load = 0`, `sr` shifts left each clock cycle, outputting `sr[3]` on `sout`.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- `pin = 4'b1011` (`b`) is loaded when `load = 1` at `12 ns`–`22 ns`, and `sout` shifts out `1, 0, 1, 1` over the next clock cycles.
- `pin = 4'b0101` (`5`) is loaded when `load = 1` at `72 ns`–`82 ns`, and `sout` shifts out `0, 1, 0, 1`.
