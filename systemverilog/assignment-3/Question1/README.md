# Calculator Class & Program Block

## Problem Statement
Develop a SystemVerilog `calculator` class with `add()`, `sub()`, `mul()`, and `div()` methods and test it in a `program` block.

## Approach & Key Concepts
OOP class encapsulation and `program` block test execution.

## Code Summary
`calculator` stores operands `a` and `b` and implements arithmetic methods including a divide-by-zero check; `calculator_test` tests `(20,5)`, `(37,8)`, and `(10,0)`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <program_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows all arithmetic results and `Error: division by zero` for `(10,0)`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Calculator Class & Program Block** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim outputs for **Calculator Class & Program Block** confirmed how encapsulation, virtual methods, and dynamic dispatch structure reusable verification components.
- **Next test case to add:** Extend the class hierarchy with a constrained-random transaction test.
