# SWYNEX-Write-Verilog (Task 02)

Simulated VLSI Design Internship project for **Swynex Technologies** — **Task 2: Write Verilog** (synthetic practice data only; no real client or production inputs).

Repository: https://github.com/alok-maddheshiya/SWYNEX-Write-Verilog

## Repository Structure

- `Inputs/practice-data.csv` — Supplied practice dataset (16 rows, 6 fields; unmodified)
- `Inputs/data-dictionary.csv` — Field definitions and synthetic value guidance
- `rtl/digital_controller.v` — Synthesizable Verilog RTL module implementing the gated controller specification
- `Outputs/validation-template.csv` — Validation test log covering normal, missing/empty, and constraint-violation cases
- `evidence/rtl_compile.txt` — Terminal compilation/elaboration log (`iverilog` exit status)
- `evidence/rtl_compile.png` — VS Code screenshot showing `digital_controller.v` and `iverilog` compile output
- `README.md` — Setup, methodology, assumptions, reproducibility, and limitations

## Logic & Assumptions

- **Clock:** Positive-edge triggered (`posedge clk`)
- **Reset:** Active-high synchronous reset (`reset = 1` forces `output_y <= 1'b0` and overrides `enable`)
- **Enable:** Active-high gating enable (`enable = 1` allows `output_y <= input_a & input_b`; otherwise `1'b0`)
- **Data Handling:** Field names and synthetic values are preserved as supplied; missing or out-of-range inputs are flagged rather than silently replaced with `0`.

## Tools & Reproducibility

- **Editor / Environment:** VS Code (`zsh` terminal on macOS)
- **Compiler / Lint:** Icarus Verilog (`iverilog -g2012`)
- **Waveform Tool (Task 3 prep):** GTKWave

Run from the repository root:

```bash
mkdir -p evidence
{
  echo "=== Icarus Verilog RTL Check ==="
  iverilog -g2012 -s digital_controller -o /tmp/ctrl_check rtl/digital_controller.v 2>&1
  echo "EXIT_CODE=$?"
} | tee evidence/rtl_compile.txt
