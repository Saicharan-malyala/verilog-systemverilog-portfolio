# Full Adder (with VCD & GTKWave)

## Problem Statement
Design a 1-bit Full Adder in Verilog HDL, write a testbench that generates a VCD file, and inspect the simulation waveform in GTKWave.

## Approach and Key Concepts
- Combinational `always @(*)` block computing `sum = a ^ b ^ cin` and `cout = (a & b) | (b & cin) | (a & cin)`.
- VCD generation using `$dumpfile("full_adder.vcd")` and `$dumpvars(0, full_adder_tb)`.
- Exhaustive 8-input truth-table stimulus.

## Code Summary
- [`codes/design.v`](codes/design.v) (`fulladdr`): Behavioral 1-bit full adder.
- [`codes/testbench.v`](codes/testbench.v) (`full_adder_tb`): Steps through all 8 combinations of `{a, b, cin}` every 10 ns and dumps `full_adder.vcd`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
gtkwave full_adder.vcd
```

## Waveform
![Waveform](waveform.png)

- `a`, `b`, and `cin` cycle through `000` to `111` in 10 ns steps; `sum` and `cout` match the full-adder truth table (e.g., `sum=1, cout=0` for `001`, `sum=0, cout=1` for `011`).
