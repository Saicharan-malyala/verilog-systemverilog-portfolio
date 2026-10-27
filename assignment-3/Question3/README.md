# Question 3: Half Adder (Dataflow Modeling)

## Problem Statement
Design a half adder using dataflow modeling with continuous `assign` statements.

## Approach & Key Concepts
- **Dataflow Modeling:** Uses continuous `assign` statements to drive `sum` and `carry` wires.
- **Boolean Expressions:** `sum = a ^ b` and `carry = a & b`.

## How the Code Works
The `half_adder` module continuously computes `sum` (XOR) and `carry` (AND) from inputs `a` and `b`. The testbench applies all four 2-bit input combinations at 10 ns intervals.

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

The waveform shows `sum = 1, carry = 0` for `01` (10–20 ns) and `10` (20–30 ns), `sum = 0, carry = 1` for `11` (30–40 ns), and `0, 0` for `00` (0–10 ns).
