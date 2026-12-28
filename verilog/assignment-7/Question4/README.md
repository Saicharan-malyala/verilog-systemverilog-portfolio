# Question 4: 4-bit SISO Shift Register

## Problem Statement
Design a 4-bit Serial-In Serial-Out (SISO) shift register and verify serial data loading and shifting.

## Approach & Key Concepts
- **Left-Shift Concatenation**: `sr <= {sr[2:0], sin}` shifts `sin` into the LSB and moves bits toward `sr[3]`.
- **Serial Output**: `assign sout = sr[3];` outputs the MSB after 4 clock cycles of shifting.

## How the Code Works
- `rst = 1` clears the 4-bit internal register `sr` to `4'b0000`.
- On each `posedge clk`, `sr` shifts left by 1 bit and loads `sin` into `sr[0]`, while `sout` reflects `sr[3]`.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- Serial bits `1, 0, 1, 1` are driven on `sin` starting at `12 ns`.
- `sout` outputs the same `1, 0, 1, 1` sequence delayed by 4 clock edges (appearing between `45 ns` and `85 ns`).

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 4: 4-bit SISO Shift Register** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 4: 4-bit SISO Shift Register** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
