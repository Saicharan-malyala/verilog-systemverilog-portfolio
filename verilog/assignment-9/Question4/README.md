# 16-Bit Free Running Shift Register

## Problem Statement
Design a 16-bit free-running shift register with `serial_in` and `serial_out` data.

## Approach and Key Concepts
- 16-bit internal register `sr[15:0]` shifting left on each `posedge clk`: `sr <= {sr[14:0], serial_in}`.
- `serial_out` driven continuously from the MSB `sr[15]`.
- Asynchronous active-high reset.

## Code Summary
- [`codes/design.v`](codes/design.v) (`sft16`): 16-bit left-shift register.
- [`codes/testbench.v`](codes/testbench.v) (`sft16_tb`): Shifts `16'hA5C3` into `serial_in` bit-by-bit, then shifts in zeros to observe `serial_out`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- After `16'hA5C3` (`1010_0101_1100_0011`) is shifted in over 16 clock cycles, `serial_out` outputs the exact bit pattern delayed by 16 clock cycles.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **16-Bit Free Running Shift Register** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **16-Bit Free Running Shift Register** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
