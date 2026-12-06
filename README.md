# Verilog Multiplexer

## Overview

RTL design and verification of digital multiplexers using Verilog HDL. This repository is part of a structured learning journey in digital design, RTL development and functional verification.

## Project Objectives

- Understand combinational logic design.
- Implement synthesizable Verilog modules.
- Develop self-checking testbenches.
- Perform functional simulation and waveform analysis.

## Implementation Roadmap

- [x] 2:1 Multiplexer
- [ ] 4:1 Multiplexer
- [ ] 8:1 Multiplexer
- [ ] Parameterized Multiplexer
- [ ] Self-checking testbenches
- [ ] Complete simulation waveform documentation

## 1. 2:1 Multiplexer

### Design Description

A 2:1 multiplexer is a combinational logic circuit that selects one of two input signals based on a single select line.

### Input and Output Signals

| Signal | Direction | Description |
|--------|-----------|-------------|
| d0 | Input | First data input |
| d1 | Input | Second data input |
| sel | Input | Selection signal |
| y | Output | Selected data output |

### Truth Table

| d0 | d1 | sel | y |
|----|----|-----|---|
| 0  | 0  | 0   | 0 |
| 0  | 1  | 0   | 0 |
| 1  | 0  | 0   | 1 |
| 1  | 1  | 0   | 1 |
| 0  | 0  | 1   | 0 |
| 0  | 1  | 1   | 1 |
| 1  | 0  | 1   | 0 |
| 1  | 1  | 1   | 1 |

### Boolean Expression

$$Y = \overline{SEL}D_0 + SEL D_1$$

### Functional Verification

- All eight possible input combinations applied.
- Input stimulus repeated three times.
- Total of 24 test stimuli.
- Functional waveform analysis using GTKWave.
- Automatic output checking planned.

### How to Run the Simulation

Compile the RTL and testbench:

```bash
iverilog -o mux_sim.vvp rtl/mux2to1.v tb/tb_mux2to1.v
```

Run the simulation:

```bash
vvp mux_sim.vvp
```

View the waveform:

```bash
gtkwave mux.vcd
```

### Simulation Waveform

![2:1 Multiplexer Waveform](docs/mux2to1_waveform.png)

## Tools and Technologies

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
- GitHub Desktop
- Git and GitHub

## Repository Structure

- `rtl/` — RTL source files
- `tb/` — Testbench files
- `scripts/` — Simulation scripts (planned)
- `docs/` — Block diagrams and simulation waveforms

## Application

Multiplexers are fundamental building blocks in digital systems, including:

- Processor datapaths
- Register banks
- Memory-mapped peripherals
- Communication interfaces
- SoC architectures

This project supports the development of an APB-controlled UART peripheral, particularly its register read-data selection logic.

## Project Status

Under active development.

## Author

Pranav Somwanshi

## License

This project is licensed under the MIT License.

