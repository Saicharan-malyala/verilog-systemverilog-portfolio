# Assignment 5: Switch-Level Gates & Flip-Flops

This folder contains Verilog HDL implementations, testbenches, and simulation waveforms for Assignment 5.

## Questions

| Question | Title | Modeling Style | Folder |
|---|---|---|---|
| Question 1 | NOT Gate | Switch-Level | [Question1](Question1/README.md) |
| Question 2 | 2-Input NAND Gate | Switch-Level | [Question2](Question2/README.md) |
| Question 3 | 2-Input OR Gate | Switch-Level | [Question3](Question3/README.md) |
| Question 4 | 2-Input XOR Gate | Switch-Level | [Question4](Question4/README.md) |
| Question 5 | 2-Input NOR Gate | Switch-Level | [Question5](Question5/README.md) |
| Question 6 | SR Flip-Flop | Behavioural | [Question6](Question6/README.md) |
| Question 7 | JK Flip-Flop | Behavioural | [Question7](Question7/README.md) |
| Question 8 | D Flip-Flop | Behavioural | [Question8](Question8/README.md) |
| Question 9 | T Flip-Flop | Behavioural | [Question9](Question9/README.md) |

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Assignment 5: Switch-Level Gates & Flip-Flops** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Assignment 5: Switch-Level Gates & Flip-Flops** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
