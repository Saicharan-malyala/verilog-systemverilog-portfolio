# Phase 5 — Random & Stress Tests (Cases 29–31)

- **Testbench:** [`phase5_random_stress_tb.sv`](phase5_random_stress_tb.sv)
- **Status:** Passed (0 errors) — QuestaSim 2024.1 (`transcript.log` saved)
- **Transcript:** `transcript.log` *(primary proof across all 800 cycles)*
- **Waveform:** `waveform.png` *(zoom into one representative window, e.g., a mid-op random reset or FULL->EMPTY transition)*

## Cases Covered
| Case | Scenario | Details |
|---|---|---|
| 29 | Random R/W ops | 100 cycles using `$urandom_range(max, min)` in plain module TB |
| 30 | Long stress run | 500 cycles (write-heavy, read-heavy, and balanced bursts) |
| 31 | Random mid-op resets | 200 cycles with ~5% async reset probability; inline queue cleared on reset |


## Run Commands (from `sim/`)
```bash
# Save backup transcript
vsim -c -do "set PHASE phase5; set MODE batch; do run_phase.do"

# Open GUI & stop at Wave tab for screenshot
vsim -do "set PHASE phase5; set MODE gui; do run_phase.do"
```

## Results & Notes
- Automated self-checking transcript saved in [`transcript.log`](transcript.log).
- `Summary: wr_acc=351 rd_acc=326 ovf_blk=57 udf_blk=101 resets=14`
- `PHASE 5 RESULT: PASS (0 errors) — Cases 29–31 verified.` (`Time: 8296 ns`, `Errors: 0, Warnings: 0`).
- Waveform screenshot (representative chunk of the 800-cycle run):

![Phase 5 Waveform (Representative Window)](waveform.png)

> **Why Automated `PASS/FAIL` Matters at Scale:** Because this phase runs **800 cycles (`8,296 ns`)** with random traffic and mid-operation resets, the complete simulation cannot fit legibly in a single waveform screenshot—the capture above shows a representative window only. For full proof across all cycles, refer to [`transcript.log`](transcript.log). In larger designs and high-cycle-count regressions, manually reading every waveform transition is impractical, which is why verification shifts from manual trace inspection (Phases 1–3) to automated self-checking `PASS/FAIL` reporting (Phases 4–5).
