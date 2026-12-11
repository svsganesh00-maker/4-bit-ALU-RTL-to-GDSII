# 4-Bit Arithmetic Logic Unit (ALU)
### Verilog RTL Design, Functional Verification, Synthesis and Physical-Design Exploration

## 1. Project Overview

This project implements a 4-bit combinational Arithmetic Logic Unit (ALU) using Verilog HDL. Two 4-bit operands (`A` and `B`) are processed according to a 3-bit operation-select input (`S`). The design produces a 4-bit result (`Y`) and a 1-bit carry output (`Cout`).

The project includes RTL design, a self-checking testbench, waveform generation, synthesis outputs and an OpenROAD/Sky130HD physical-design flow.

> **Verification snapshot:** The VS Code terminal shown during development reports **7 PASS and 0 FAIL** for the executed testbench cases. The screenshots do not show the complete testbench, so this README records the observed result rather than claiming exhaustive verification.

## 2. Design Specification

| Signal | Width | Direction | Description |
|---|---:|---|---|
| `A` | 4 bits | Input | First operand |
| `B` | 4 bits | Input | Second operand |
| `S` | 3 bits | Input | Operation selector |
| `Y` | 4 bits | Output | ALU result |
| `Cout` | 1 bit | Output | Addition carry output |

The RTL shown in the project screenshot uses combinational logic (`always @(*)`) and a `case` statement to select the operation.

## 3. Operation Table

| `S` | Operation | Function |
|---|---|---|
| `000` | Addition | `{Cout, Y} = A + B` |
| `001` | Subtraction | `Y = A - B` |
| `010` | AND | `Y = A & B` |
| `011` | OR | `Y = A \| B` |
| `100` | XOR | `Y = A ^ B` |
| `101` | NOT | `Y = ~A` |
| Other values | Default | `Y = 4'b0000`, `Cout = 1'b0` |

**Carry/borrow note:** In the visible RTL, `Cout` is explicitly assigned from the addition operation. Subtraction assigns only `Y`; therefore, `Cout` should not be interpreted as a subtraction borrow flag.

## 4. Repository Structure

The following tree consolidates the folders and files visible in the project screenshots. It represents the observed project layout; generated files may differ if the flow is rerun.

```text
01_4bit_ALU/
├── README.md
├── alu_4bit.v
├── alu_4bit_tb.v
├── alu_4bit.vcd
├── alu_sim
├── alu_4bit.sdc
├── alu_4bit_synth.v
├── alu_4bit_sky130.v
├── synthesis_report.txt
├── sta_report.txt
├── run_sta.tcl
│
├── rtl/
│   └── alu_4bit.v
│
├── testbench/
│   └── alu_4bit_tb.v
│
├── simulation/
│   ├── alu_4bit.vcd
│   └── alu_sim
│
├── synthesis/
│   ├── alu_4bit_synth.v
│   ├── alu_4bit_sky130.v
│   └── synthesis_report.txt
│
├── physical_design/
│   ├── 6_final.gds
│   └── alu_4bit.sdc
│
└── reports/
    ├── run_sta.tcl
    ├── sta_report.txt
    ├── synthesis_report.txt
    ├── 5_global_route.rpt
    ├── 5_route_drc.rpt
    ├── 6_finish.rpt
    └── drc_summary.txt
```

Some files appear both at the project root and inside organized subfolders in the screenshots. Before publishing, choose one canonical copy for each source file and remove duplicate or stale generated copies only after confirming they are not used by scripts.

## 5. Tools and Technologies

| Tool / Technology | Role |
|---|---|
| Verilog HDL | RTL description |
| Visual Studio Code | RTL and testbench editing |
| Icarus Verilog | RTL compilation and simulation |
| GTKWave | VCD waveform inspection |
| OpenROAD flow | Synthesis/physical-design flow used in this project |
| Sky130HD | Standard-cell platform referenced by the flow |
| Ubuntu Linux | Development environment |

## 6. Functional Verification

The testbench screenshot shows a self-checking structure with:
- Expected result and expected carry variables.
- A task to compare expected and actual outputs.
- PASS and FAIL counters.
- A final summary.

The displayed terminal summary is:

```text
Total PASS = 7
Total FAIL = 0
```

This confirms that the seven test cases executed in that run passed. It does not, by itself, prove that every possible input combination was tested.

### Run the RTL simulation

From the project directory, compile the RTL and testbench:

```bash
iverilog -g2012 -o alu_sim alu_4bit.v alu_4bit_tb.v
```

Run the simulation:

```bash
vvp alu_sim
```

If the testbench contains `$dumpfile` and `$dumpvars`, it will generate a VCD waveform file.

Open the waveform:

```bash
gtkwave alu_4bit.vcd
```

In GTKWave, add `A`, `B`, `S`, `Y` and `Cout` from the testbench hierarchy, then use **Zoom Fit** to view the complete simulation.

> If your source files are stored in `rtl/` and `testbench/` instead of the project root, compile with:
>
> ```bash
> iverilog -g2012 -o simulation/alu_sim rtl/alu_4bit.v testbench/alu_4bit_tb.v
> vvp simulation/alu_sim
> ```

## 7. Synthesis and Physical-Design Artifacts

The screenshots show the following generated or collected artifacts:
- Synthesized Verilog: `alu_4bit_synth.v`
- Sky130HD-mapped Verilog: `alu_4bit_sky130.v`
- Timing constraints: `alu_4bit.sdc`
- Synthesis and STA report text files
- Global-route and detailed-route report files
- A final GDS file named `6_final.gds`

The displayed STA output includes:
- Setup violation count: `0`
- Hold violation count: `0`
- Finish critical path delay: `2.5734`
- Finish critical path slack: `6.4266`

The screenshots do not clearly establish the timing units or the complete constraint context. Do not compare these numbers with another design until the clock period, units, constraints and report source are confirmed.

The detailed-routing log also shows a final iteration with zero reported DRT violations and zero antenna, net and pin violations. Earlier iterations displayed non-zero violation counts. The log includes warnings about unsupported `LEF58_ENCLOSURE` entries and a virtual clock that could not be propagated. These warnings and the final reports should be reviewed before describing the layout as signoff-clean.

## 8. Reproducing the Project

### A. RTL simulation

1. Open the project folder in Ubuntu.
2. Confirm that the RTL and testbench paths are correct.
3. Compile using Icarus Verilog.
4. Run the simulation.
5. Check the PASS/FAIL summary.
6. Open the VCD file in GTKWave.
7. Inspect all input and output signals.

### B. Synthesis and physical-design flow

The screenshots show that an OpenROAD flow was run using the Sky130HD ALU design configuration. They do not show the exact launch command or complete configuration files. Use the same flow setup and configuration that generated the existing reports; do not assume that the example RTL simulation commands launch the physical-design flow.

After rerunning the flow:
1. Confirm that synthesis completes.
2. Inspect the synthesis report.
3. Inspect timing constraints and the STA report.
4. Review global-routing and detailed-routing reports.
5. Review DRC and antenna results.
6. Confirm that the final GDS corresponds to the latest RTL and mapped netlist.

## Simulation Results

The ALU functionality was verified using a Verilog testbench
and simulated using Icarus Verilog.

![ALU Simulation Waveform](docs/images/waveform.png)

## Physical Design

The design was taken through the RTL-to-GDSII physical design
flow using the Sky130 platform and OpenROAD flow.

The final layout was viewed using KLayout.

![ALU Physical Layout](docs/images/physical_layout.png)


## 9. Current Project Status

| Stage | Evidence visible in screenshots | Status |
|---|---|---|
| RTL implementation | Six operation cases and carry output visible | Implemented |
| Self-checking testbench | PASS/FAIL counters visible | Implemented |
| Functional simulation | 7 PASS, 0 FAIL displayed | Passed for executed tests |
| Waveform generation | VCD file present | Generated |
| Synthesis | Synthesized and Sky130-mapped Verilog files present | Artifacts present |
| Static timing analysis | STA output with zero setup/hold violations shown | Report generated; constraints/units need confirmation |
| Physical design | Final GDS file shown in project folder | Artifact present |
| Routing/DRC | Final detailed-routing log reports zero violations in its last iteration | Review final reports and warnings before signoff |

## 10. Future Improvements

- Add subtraction borrow output if required by the design specification.
- Expand the self-checking testbench to cover boundary values and all relevant selector values.
- Add a clear operation table and test-case table to the verification report.
- Keep RTL, testbench, simulation, synthesis, physical-design and report files in separate folders.
- Re-run synthesis and physical design after any RTL change.
- Confirm timing units, clock constraints and final DRC results.
- Add screenshots of the RTL, waveform, simulation summary and physical-design results to the project documentation.

## 11. Author

**Project:** 4-Bit Arithmetic Logic Unit  
**Domain:** VLSI Design  
**HDL:** Verilog  
**Platform:** Sky130HD (physical-design flow)

---

*Documentation note: This README is based on the project screenshots supplied during the session. Review the actual RTL, testbench, SDC, scripts and complete reports before treating every implementation or physical-design detail as independently verified.*
