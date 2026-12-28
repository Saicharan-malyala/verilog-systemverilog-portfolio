# Memory Read/Write Controller Verification (OOP)

## Problem Statement
Verify a `memory_controller` DUT using OOP (`memory_operation`, `memory_write`, `memory_read`), `protected` members, polymorphism, and a `virtual mem_if`.

## Approach & Key Concepts
OOP encapsulation (`protected`), polymorphism (`virtual task execute`), `virtual interface`, and `program` block.

## Code Summary
`memory_controller` implements a 16x8 synchronous memory; `mem_test` writes `0xA5` to addr 2 and `0x3C` to addr 7, then reads both back.

## How to Run
Compile and simulate `codes/design.sv` and `codes/testbench.sv` using QuestaSim (`vlog codes/design.sv codes/testbench.sv && vsim -c tb_top -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output confirms `WRITE` and `READ` transactions at addresses `2` (`0xa5`) and `7` (`0x3c`).

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Memory Read/Write Controller Verification (OOP)** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim outputs for **Memory Read/Write Controller Verification (OOP)** confirmed how encapsulation, virtual methods, and dynamic dispatch structure reusable verification components.
- **Next test case to add:** Extend the class hierarchy with a constrained-random transaction test.
