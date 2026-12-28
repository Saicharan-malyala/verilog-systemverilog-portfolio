# Assignment 2: Behavioural Modeling in Verilog HDL

This directory contains solutions for all 7 questions from **Verilog HDL Lab Assignment – 2** using behavioural modeling (`always @(*)`).

| Question | Topic | Folder |
| :--- | :--- | :--- |
| Question 1 | Basic Logic Gates (AND, OR, NOT, NAND, NOR, XOR, XNOR) | [Question1](Question1/README.md) |
| Question 2 | 2:1 Multiplexer | [Question2](Question2/README.md) |
| Question 3 | Half Adder | [Question3](Question3/README.md) |
| Question 4 | Full Adder | [Question4](Question4/README.md) |
| Question 5 | 2:4 Decoder with Enable | [Question5](Question5/README.md) |
| Question 6 | 4:1 Multiplexer | [Question6](Question6/README.md) |
| Question 7 | 4-bit Comparator | [Question7](Question7/README.md) |

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Assignment 2: Behavioural Modeling in Verilog HDL** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Assignment 2: Behavioural Modeling in Verilog HDL** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
