# Counter-Based Synchronous FIFO (8×8) — SystemVerilog

**Overview** | [Learning Journey](JOURNEY.md)

A parameterized synchronous FIFO (`DATA_WIDTH = 8`, `DEPTH = 8`, `ADDR_WIDTH = $clog2(DEPTH)`) built with plain 3-bit pointers, an explicit `count` register, and active-low asynchronous reset (`rst_n`).

> Verified incrementally across **Phases 1–5 (Cases 1–31)** in QuestaSim 2024.1, progressing from cycle-by-cycle `$monitor` traces (Phases 1–3) to automated self-checking verification (Phases 4–5).

---

## 1. Architecture & Port Interface

![Counter-Based FIFO Architecture](docs/sync_fifo_basic_arch.svg)

| Port | Dir | Width | Reset | Description |
|---|---|---|---|---|
| `clk` | in | 1 | — | Rising-edge system clock |
| `rst_n` | in | 1 | — | Active-low asynchronous reset |
| `wr_en` | in | 1 | — | Write request (accepted when `!full`) |
| `rd_en` | in | 1 | — | Read request (accepted when `!empty`) |
| `data_in` | in | `DATA_WIDTH` (8) | — | Input data bus |
| `data_out` | out | `DATA_WIDTH` (8) | `0` | Registered output data bus |
| `full` | out | 1 | `0` | Asserted when `count == DEPTH` (8) |
| `empty` | out | 1 | `1` | Asserted when `count == 0` |

### Count Update Logic — `case ({wr_en && !full, rd_en && !empty})`

| Accepted `{wr, rd}` | Operation | `count` Update |
|---|---|---|
| `2'b00` | No accepted op (idle or blocked boundary) | `count` unchanged |
| `2'b01` | Accepted read only | `count - 1` |
| `2'b10` | Accepted write only | `count + 1` |
| `2'b11` | Simultaneous read and write | `count` unchanged |

Status flags are derived directly from `count`:
```systemverilog
assign empty = (count == 0);
assign full  = (count == DEPTH);
```

---

## 2. Base Verification Completed (Phase 1: Cases 1–8)

Testbench: [`sync_fifo_basic_tb.sv`](sync_fifo_basic_tb.sv) (all stimulus driven cleanly on `negedge clk`).

| Case | Scenario | What Is Checked | Status |
|---|---|---|---|
| 1 | No operation | Idle cycles keep `count = 0`, `empty = 1` | Completed |
| 2 | Write only | Stores `10, 20, 30`; `wr_ptr` and `count` advance to `3` | Completed |
| 3 | Read only | Reads oldest values (`10, 20`); `count` decrements to `1` | Completed |
| 4 | Simultaneous R/W | `wr_en = 1` and `rd_en = 1` together; `count` remains `1` | Completed |
| 5 | Empty condition | Drains remaining item and confirms `empty = 1` | Completed |
| 6 | Full condition | Writes exactly `DEPTH` (8) items; confirms `full = 1` | Completed |
| 7 | Overflow protection | Write `200` while `full = 1` is ignored; `count` unchanged | Completed |
| 8 | Underflow protection | Extra read while `empty = 1` is ignored; `data_out` holds | Completed |

**Note:** Phase 1 uses `$monitor` logs and waveform inspection—automated checks are added progressively in Phases 4–5.

---

## 3. Incremental Verification Checklist (Phases 1–5)

Each unchecked milestone will be added in its own commit with a clean transcript saved under `logs/`.

- [x] **Phase 1 — Basic Operations (Cases 1–8)** — [`phases/phase1_basic/README.md`](phases/phase1_basic/README.md)
  - Idle, write-only, read-only, simultaneous R/W, empty, full, overflow, underflow
- [x] **Phase 2a — Reset Verification (Cases 9–11)** — [`phases/phase2a_reset/README.md`](phases/phase2a_reset/README.md)
  - Case 9: Reset during active operation
  - Case 10: Reset while FIFO is full
  - Case 11: Reset while FIFO holds partial data
- [x] **Phase 2b — Boundary Conditions (Cases 12–19)** — [`phases/phase2b_boundary/README.md`](phases/phase2b_boundary/README.md)
  - Case 12: Write exactly `DEPTH` elements
  - Case 13: Read exactly `DEPTH` elements
  - Case 14: Repeated single-element write/read
  - Case 15: Alternating read and write
  - Case 16: Simultaneous R/W when `count = 1`
  - Case 17: Simultaneous R/W when `count = DEPTH - 1`
  - Case 18: Simultaneous R/W when `full = 1` (read accepted, write blocked)
  - Case 19: Simultaneous R/W when `empty = 1` (write accepted, read blocked)
- [x] **Phase 3 — Pointer Wrap-Around (Cases 20–23)** — [`phases/phase3_wrap/README.md`](phases/phase3_wrap/README.md)
  - Case 20: Write pointer wrap (`7 -> 0`)
  - Case 21: Read pointer wrap (`7 -> 0`)
  - Case 22: Multiple write pointer wraps
  - Case 23: Multiple read pointer wraps
- [x] **Phase 4 — Data Patterns & Bursts (Cases 24–28)** — [`phases/phase4_data_burst/README.md`](phases/phase4_data_burst/README.md)
  - Case 24: All-0s, all-1s, `10101010`, `01010101`, ramp up/down
  - Case 25: Repeated identical data (`10, 10, 10, 20, 20, 30`)
  - Case 26: Min/max 8-bit values (`0` and `255`)
  - Case 27: Back-to-back writes
  - Case 28: Back-to-back reads
- [x] **Phase 5 — Random & Stress Tests (Cases 29–31)** *(using `$urandom_range` inside module TB)* — [`phases/phase5_random_stress/README.md`](phases/phase5_random_stress/README.md)
  - Case 29: Random `wr_en`, `rd_en`, and `data_in`
  - Case 30: Long-duration stress run
  - Case 31: Random reset during active operation

---

## 4. Repository Structure & How to Run

```text
sync_fifo_basic/
├── README.md                        # Overview & Phase 1–5 checklist
├── JOURNEY.md                       # Debug notes, Q&A & lessons learned
├── sync_fifo_basic.sv                  # 8x8 parameterized counter-based FIFO RTL
├── sync_fifo_basic_tb.sv               # Phase 1 directed testbench (Cases 1–8)
├── .gitignore                       # Keeps work/, *.vcd, *.wlf, *.ucdb out of git
├── phases/
│   ├── phase1_basic/                # README.md (+ transcript.log & waveform.png)
│   ├── phase2a_reset/               # phase2a_reset_tb.sv + README.md
│   ├── phase2b_boundary/            # phase2b_boundary_tb.sv + README.md
│   ├── phase3_wrap/                 # phase3_wrap_tb.sv + README.md
│   ├── phase4_data_burst/           # phase4_data_burst_tb.sv + README.md
│   └── phase5_random_stress/        # phase5_random_stress_tb.sv + README.md
├── docs/
│   └── sync_fifo_basic_arch.svg        # Block diagram
├── logs/                            # Optional extra archived logs
├── sim/
│   ├── README.md                    # Batch, GUI & zoom-range commands
│   ├── run_questa.do                # Phase 1 quick batch script
│   └── run_phase.do                 # Single-project runner (batch & GUI Wave pause)
└── artifacts/                       # Original 16-deep drafts & roadmap text files
```

See [`sim/README.md`](sim/README.md) for QuestaSim batch, GUI, and zoom-window commands.

---

## 5. Related Documentation
- **[Learning Journey & Debug Notes](JOURNEY.md)** — real mistakes, timing insights, and Q&A breakthroughs
