# Verilog HDL Digital Stopwatch (FPGA)

A digital stopwatch (**`00:00` to `59:59`**) designed and verified in **Verilog HDL** with **Start**, **Stop**, and **Reset** controls, supporting both **4-digit multiplexed 7-segment display** and **4-bit BCD LED outputs** per digit. Includes extracted Verilog RTL, testbench, and Xilinx UCF pin constraints.

- **Course:** Digital System Design (Team 7)
- **Instructor:** Prof. Rajeswari Mattimani
- **Institution:** KLE Technological University, Hubballi
- **Report:** [DSD_Digital_Stopwatch_Report.pdf](./docs/DSD_Digital_Stopwatch_Report.pdf)

---

## Features & Architecture
- **Clock Input:** 50 MHz FPGA system clock divided using a 23-bit counter (`clk_div[22]`, ≈ 6 Hz pulse for fast demonstration) and a 16-bit display refresh divider (`refresh_div[15]`, ≈ 1 kHz scan clock).
- **Control Inputs:** Active-high `reset`, `start`, and `stop` signals managing the internal `running` state flag.
- **BCD Counters:** Four cascaded 4-bit counters (`sec_ones`, `sec_tens`, `min_ones`, `min_tens`) counting from `00:00` up to `59:59` with automatic rollover.
- **Dual Outputs:**
  - Time-multiplexed 7-segment display (`segments[7:0]`, active-low `enable[3:0]`)
  - Binary BCD LED outputs (`led_min_tens`, `led_min_ones`, `led_sec_tens`, `led_sec_ones`)

## Source Files
- [`src/stopwatch_7Seg.v`](./src/stopwatch_7Seg.v) — Main Verilog RTL module
- [`src/testseg.v`](./src/testseg.v) — Verilog simulation testbench (50 MHz clock)
- [`src/stopwatch.ucf`](./src/stopwatch.ucf) — Xilinx PlanAhead/ISE FPGA pin constraints

## Hardware & Simulation Results
| FPGA Board Implementation | Programming Verification | Simulation Waveform |
| --- | --- | --- |
| ![FPGA Stopwatch Hardware](./images/fig_01.jpg) | ![FPGA Programming Succeeded](./images/fig_02.jpg) | ![Verilog Simulation Waveform](./images/fig_03.jpg) |

## Quick Simulation (Icarus Verilog)
```bash
iverilog -o stopwatch_sim src/stopwatch_7Seg.v src/testseg.v
vvp stopwatch_sim
```

## Repository Structure
```text
├── docs/
│   └── DSD_Digital_Stopwatch_Report.pdf
├── images/
│   └── ... (FPGA board, synthesis verification & waveform captures)
├── src/
│   ├── stopwatch_7Seg.v
│   ├── testseg.v
│   └── stopwatch.ucf
└── README.md
```

## Team Members (Team 7)
| Name | USN | Roll No |
| --- | --- | --- |
| Gouri V Kunchanur | 01FE23BEC128 | 334 |
| Rekha Devaramani | 01FE23BEC129 | 335 |
| Vasundhara G | 01FE23BEC133 | 339 |
| R Prerana | 01FE23BEC157 | 363 |
