# Phase 4 — Data Patterns & Bursts (Cases 24–28)

- **Testbench:** [`phase4_data_burst_tb.sv`](phase4_data_burst_tb.sv)
- **Status:** Passed (0 errors) — QuestaSim 2024.1 (`transcript.log` saved)
- **Transcript:** `transcript.log`
- **Waveform:** `waveform.png`

## Cases Covered
| Case | Scenario | Expected Behavior |
|---|---|---|
| 24 | Bit patterns & ramps | `0x00, 0xFF, 0xAA, 0x55, 0xA5, 0x5A, 0x0F, 0xF0`, ramp up/down, random sample |
| 25 | Repeated identical data | `10, 10, 10, 20, 20, 30` returned identically |
| 26 | Min & max 8-bit values | `0` and `255` stored and read back cleanly |
| 27 | Back-to-back writes | Continuous 8-cycle write burst fills FIFO to `full = 1` |
| 28 | Back-to-back reads | Continuous 8-cycle read burst drains FIFO to `empty = 1` |


## Run Commands (from `sim/`)
```bash
# Save backup transcript
vsim -c -do "set PHASE phase4; set MODE batch; do run_phase.do"

# Open GUI & stop at Wave tab for screenshot
vsim -do "set PHASE phase4; set MODE gui; do run_phase.do"
```

## Results & Notes
- Automated self-checking transcript saved in [`transcript.log`](transcript.log).
- `PHASE 4 RESULT: PASS (0 errors) — Cases 24–28 verified.` (`Time: 1006 ns`, `Errors: 0, Warnings: 0`).
- Waveform screenshot: captured below.

![Phase 4 Waveform](waveform.png)
