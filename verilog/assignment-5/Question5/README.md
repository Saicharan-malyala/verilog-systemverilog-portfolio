# Question 5: 2-Input NOR Gate (Switch-Level)

## Problem Statement
Design and simulate a 2-input CMOS NOR gate using switch-level modeling (`pmos` and `nmos` primitives) in Verilog HDL and verify all input combinations.

## Approach and Key Concepts
- **Pull-Up Network**: Two `pmos` transistors in series (`p1`, `p2` via `w`) pull `y` to `vdd` only when both `a = 0` and `b = 0`.
- **Pull-Down Network**: Two `nmos` transistors in parallel (`n1`, `n2`) pull `y` to `gnd` when either `a = 1` or `b = 1`.

## How the Code Works
- `nor_gate` implements `y = ~(a | b)` at the transistor level.
- `nor_gate_tb` tests `00`, `01`, `10`, and `11` at `10 ns` intervals.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–10 ns` (`ab = 00`): `y = 1`.
- `10–40 ns` (`ab = 01, 10, 11`): `y = 0`.
