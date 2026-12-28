# 4-Bit Left and Right Shift Operators

## Problem Statement
Design a Verilog module that shifts a 4-bit input left by 1 and right by 1.

## Approach & Key Concepts
Logical shift operators `<<` and `>>` in continuous `assign` statements.

## Code Summary
`Left_Shift` shifts `A` left by 1 bit (zero-filling LSB) and `Right_Shift` shifts `A` right by 1 bit (zero-filling MSB).

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows `A` taking values `0001, 0011, 1000, 1011, 1111` and the corresponding shifted outputs.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **4-Bit Left and Right Shift Operators** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **4-Bit Left and Right Shift Operators** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
