# Verilog HDL Lab Assignment – 9

Combinational, sequential, memory, and FSM designs in Verilog HDL with VCD/GTKWave verification.

## Questions

| Question | Title | Folder |
| --- | --- | --- |
| Question 1 | Full Adder (with VCD & GTKWave) | [Question1](Question1/README.md) |
| Question 2 | Blocking vs. Non-Blocking Assignment Swap | [Question2](Question2/README.md) |
| Question 3 | Clock Frequency Divider by 2 (D-Flip Flop) | [Question3](Question3/README.md) |
| Question 4 | 16-Bit Free Running Shift Register | [Question4](Question4/README.md) |
| Question 5 | 8-Bit Shift Register with Load | [Question5](Question5/README.md) |
| Question 6 | 8-Bit Universal Shift Register *(missing in source screenshots)* | [Question6](Question6/README.md) |
| Question 7 | 512B Synchronous RAM | [Question7](Question7/README.md) |
| Question 8 | Sequence Detector – "1331" (Mealy FSM, Gray Code, Non-Overlapping) | [Question8](Question8/README.md) |
| Question 9 | Sequence Detector – "CDAC" (Moore FSM, One-Hot, Overlapping) | [Question9](Question9/README.md) |

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Verilog HDL Lab Assignment – 9** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Verilog HDL Lab Assignment – 9** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
