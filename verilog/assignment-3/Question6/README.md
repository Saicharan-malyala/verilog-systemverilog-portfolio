# Question 6: 1-bit Comparator (Dataflow Modeling)

## Problem Statement
Design a 1-bit comparator using dataflow modeling to check whether two inputs are equal (`eq`), whether the first input is greater than the second (`gt`), and whether the first input is less than the second (`lt`).

## Approach & Key Concepts
- **Dataflow Modeling:** Uses continuous `assign` statements with Boolean operators (`~`, `^`, `&`).
- **Comparator Logic:** `eq = ~(a ^ b)` (XNOR), `gt = a & ~b`, and `lt = ~a & b`.

## How the Code Works
The `comparator1bit_df` module continuously evaluates `eq`, `gt`, and `lt` for 1-bit inputs `a` and `b`. The testbench applies all four combinations (`00`, `01`, `10`, `11`).

## How to Run
```bash
iverilog -o sim.vvp codes/design.v codes/testbench.v
vvp sim.vvp
```
*(Or open in Vivado, add `codes/design.v` and `codes/testbench.v`, and run Behavioral Simulation.)*

## Waveform
![Waveform](waveform.png)

The waveform shows `eq = 1` when `a == b` (`00` and `11`), `lt = 1` when `a = 0, b = 1`, and `gt = 1` when `a = 1, b = 0`.
