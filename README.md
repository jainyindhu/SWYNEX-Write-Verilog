# VLSI Design Internship – Task 02
## Digital Controller using Verilog HDL

### Objective
Implement a small synthesizable combinational logic module and validate it against the provided synthetic practice data.

### Files
- `digital_controller.v` — synthesizable module source.
- `tb_digital_controller.v` — testbench iterating over all 16 input combinations.
- `practice-data.csv` — synthetic test input and expected outputs based on the supplied table.
- `validation_results.csv` — validation worksheet. Observed values are predicted from the Boolean expression, not simulator-confirmed.
- `simulation_log.txt` — placeholder guidance for recording actual simulator output.
- `evidence/` — folder for screenshots/log evidence after executing simulation.

### Logic and signal assumptions
`output_y = (~reset) & enable & input_a & input_b`
- All signals are 1-bit binary.
- Reset is active HIGH and forces output low.
- Enable is active HIGH.
- Output is combinational (no clock or state).
- Input data is synthetic practice data.

### Setup
Install Icarus Verilog (`iverilog` and `vvp`). GTKWave is optional for viewing VCD waveforms.

### Run
From this folder:
```bash
iverilog -g2012 -o simulation digital_controller.v tb_digital_controller.v
vvp simulation
```
The testbench prints expected/observed results and PASS/FAIL for 16 cases.

### Original-to-output workflow
1. Inspect `practice-data.csv`.
2. Derive the Boolean expression from the truth table.
3. Implement `digital_controller.v`.
4. Run the testbench with Icarus Verilog.
5. Compare simulator-observed values to expected values.
6. Save the actual terminal output to `simulation_log.txt` and capture a screenshot in `evidence/`.
7. Update `validation_results.csv` with simulator-confirmed observed values and evidence references.

### Limitations
- No clocked/sequential behavior is implemented.
- No synthesis tool or physical hardware validation is included.
- Validation evidence is not yet simulator-confirmed in this package; run the simulation locally before marking cases passed.
