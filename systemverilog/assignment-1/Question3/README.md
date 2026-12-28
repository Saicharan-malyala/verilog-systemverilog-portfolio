# Packed Union & Endianness

## Problem Statement
Use a packed union `word_byte_u` to write `32'hDEADBEEF` as a 32-bit word and read it back as four 8-bit bytes.

## Approach & Key Concepts
Packed union (`typedef union packed`) overlaying `logic [31:0] full_word` and `logic [3:0][7:0] bytes`.

## Code Summary
`un` writes `data.full_word = 32'hDEADBEEF` and loops `i = 0..3` to display `data.bytes[i]`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <top_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output prints `bytes[0]=ef`, `bytes[1]=be`, `bytes[2]=ad`, `bytes[3]=de` (little-endian byte order).

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Packed Union & Endianness** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim transcript outputs for **Packed Union & Endianness** confirmed 2-state vs. 4-state behavior, packed/unpacked memory layout, and type-casting rules.
- **Next test case to add:** Add automated self-checking assertions for boundary values and X-propagation.
