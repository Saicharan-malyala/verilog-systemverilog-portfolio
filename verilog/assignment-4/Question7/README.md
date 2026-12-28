# Question 7: Binary-to-Gray Code Converter

## Problem Statement
Design and simulate a 4-bit Binary-to-Gray code converter using behavioural modeling in Verilog HDL.

## Approach and Key Concepts
- **Gray Code Property**: Adjacent Gray code values differ by only a single bit.
- **Conversion Formula**: The MSB is preserved (`gray[3] = bin[3]`), and each lower bit is the XOR of adjacent binary bits (`gray[i] = bin[i+1] ^ bin[i]`).

## How the Code Works
- `bin2gray` computes all 4 Gray code bits in an `always @(*)` block.
- `bin2gray_tb` exhaustively tests all 16 4-bit binary inputs (`0` through `15`) at `10 ns` intervals.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–160 ns`: `bin[3:0]` counts from `0000` to `1111` every `10 ns`.
- `gray[3:0]` outputs the reflected Gray sequence (`0000`, `0001`, `0011`, `0010`, `0110`, `0111`, `0101`, `0100`, `1100`, `1101`, `1111`, `1110`, `1010`, `1011`, `1001`, `1000`), with only one bit changing at each transition.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 7: Binary-to-Gray Code Converter** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 7: Binary-to-Gray Code Converter** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
