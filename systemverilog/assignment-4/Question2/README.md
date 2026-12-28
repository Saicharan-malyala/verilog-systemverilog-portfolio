# Associative Arrays & Queue Manipulation Methods

## Problem Statement
Demonstrate sparse associative array indexing (`num()`, `max()`, `min()`) and queue methods (`sort()`, `unique()`, `max()`, `min()`) on `packet` objects.

## Approach & Key Concepts
Associative array `bit [31:0] mem [bit [31:0]]` and queue `packet q[$]` with `with` clauses.

## Code Summary
`tb` populates 4 sparse addresses in `mem`, then adds 6 `packet` objects to `q`, sorts by `length`, deduplicates by `id`, and finds min/max.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c tb -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `Memory entries used = 4`, `largest = 900, smallest = 7`, sorted packets, 4 unique IDs, `Largest length = 70 (id=4)`, and `Smallest length = 10 (id=2)`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Associative Arrays & Queue Manipulation Methods** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Checking QuestaSim transcript distributions for **Associative Arrays & Queue Manipulation Methods** confirmed that solver constraints and dynamic data structures generate valid, corner-case stimulus.
- **Next test case to add:** Log and replay failing/edge-case random seeds with functional coverage bins.
