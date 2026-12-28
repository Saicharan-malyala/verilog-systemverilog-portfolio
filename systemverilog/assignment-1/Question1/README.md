# Packed RGB Pixel Structure

## Problem Statement
Define a packed struct `rgb_t` with 8-bit `red`, `green`, and `blue` fields, initialize it to pure green, assign it to a 24-bit logic vector, and display it in hex.

## Approach & Key Concepts
Packed structures (`typedef struct packed`) allow direct bit-vector assignment without explicit field concatenation.

## Code Summary
`color` initializes `pixel` to `24'h00FF00`, assigns it to `pure_green`, and displays `24'h00ff00`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <top_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim console output confirms `Color Vector (hex): 24'h00ff00`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Packed RGB Pixel Structure** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim transcript outputs for **Packed RGB Pixel Structure** confirmed 2-state vs. 4-state behavior, packed/unpacked memory layout, and type-casting rules.
- **Next test case to add:** Add automated self-checking assertions for boundary values and X-propagation.
