# 16-Bit Free Running Shift Register

## Problem Statement
Design a 16-bit free-running shift register with `serial_in` and `serial_out` data.

## Approach and Key Concepts
- 16-bit internal register `sr[15:0]` shifting left on each `posedge clk`: `sr <= {sr[14:0], serial_in}`.
- `serial_out` driven continuously from the MSB `sr[15]`.
- Asynchronous active-high reset.

## Code Summary
- [`codes/design.v`](codes/design.v) (`sft16`): 16-bit left-shift register.
- [`codes/testbench.v`](codes/testbench.v) (`sft16_tb`): Shifts `16'hA5C3` into `serial_in` bit-by-bit, then shifts in zeros to observe `serial_out`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- After `16'hA5C3` (`1010_0101_1100_0011`) is shifted in over 16 clock cycles, `serial_out` outputs the exact bit pattern delayed by 16 clock cycles.
