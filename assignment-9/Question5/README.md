# 8-Bit Shift Register with Load

## Problem Statement
Design an 8-bit shift register with parallel load functionality.

## Approach and Key Concepts
- Asynchronous reset (`if (rst)`), synchronous parallel load (`else if (load) q <= d`), and right-shift (`else q <= {serial_in, q[7:1]}`).
- `serial_out` assigned to LSB `q[0]`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`sft8`): 8-bit right-shift register with parallel load.
- [`codes/testbench.v`](codes/testbench.v) (`sft8_tb`): Loads `8'b10100101`, shifts in `1`s and `0`s, then loads `8'b00111100` and shifts.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- When `load = 1`, `q[7:0]` captures `d[7:0]` (`10100101`, later `00111100`). When `load = 0`, `q` shifts right by 1 bit per clock edge, shifting `serial_in` into `q[7]` and outputting `q[0]` on `serial_out`.
