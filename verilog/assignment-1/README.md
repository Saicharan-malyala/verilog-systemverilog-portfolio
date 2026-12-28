# Assignment 1 — Dataflow Modeling & Operators

| Question | Topic | Link |
| :--- | :--- | :--- |
| Question1a | 4:1 Multiplexer (Dataflow) | [Question1a](Question1a/README.md) |
| Question1b | 1:4 Demultiplexer (Dataflow) | [Question1b](Question1b/README.md) |
| Question1c | All Basic Logic Gates (Dataflow) | [Question1c](Question1c/README.md) |
| Question1d | Half Adder and Half Subtractor (Dataflow) | [Question1d](Question1d/README.md) |
| Question1e | Full Adder and Full Subtractor (Dataflow) | [Question1e](Question1e/README.md) |
| Question1f | 4-Bit Comparator (Dataflow) | [Question1f](Question1f/README.md) |
| Question2 | 4-Bit Adder (Dataflow) | [Question2](Question2/README.md) |
| Question3a | 8:1 Multiplexer using 2:1 Multiplexers | [Question3a](Question3a/README.md) |
| Question3b | 64:1 Multiplexer using 8:1 Multiplexers | [Question3b](Question3b/README.md) |
| Question4 | 4-Bit Left and Right Shift Operators | [Question4](Question4/README.md) |
| Question5 | Logical Equality (==) vs Case Equality (===) | [Question5](Question5/README.md) |
| Question6 | 4-Bit Relational Comparator (>, <, ==) | [Question6](Question6/README.md) |

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Assignment 1 — Dataflow Modeling & Operators** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Assignment 1 — Dataflow Modeling & Operators** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
