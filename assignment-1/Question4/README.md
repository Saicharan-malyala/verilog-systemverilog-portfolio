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
