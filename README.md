# Digital Design and Computer Organization Coursework

![Verilog](https://img.shields.io/badge/Verilog-IEEE%201364-blue?style=for-the-badge&logo=verilog&logoColor=white)
![Icarus Verilog](https://img.shields.io/badge/Icarus%20Verilog-Open%20Source-green?style=for-the-badge&logo=linux&logoColor=white)
![GTKWave](https://img.shields.io/badge/GTKWave-Waveform%20Viewer-orange?style=for-the-badge&logo=activity&logoColor=white)

This repository contains a comprehensive collection of **Verilog HDL** implementations for digital logic circuits. Developed as part of my coursework, it progresses from fundamental logic gates to complex sequential circuits and an Arithmetic Logic Unit (ALU).

## Repository Structure

The coursework is organized logically by circuit complexity:

| Module                 | Topic                   | Description                                                      |
| :--------------------- | :---------------------- | :--------------------------------------------------------------- |
| **01-03_gates**        | **Basic Gates**         | Implementation of AND, OR, and NOT gates.                        |
| **04-06_circuits**     | **Combinational Logic** | Custom combinational circuits designed from truth tables.        |
| **07_controller**      | **System Design**       | Fan controller logic implementation.                             |
| **08-11_adders**       | **Arithmetic Circuits** | Half Adder, Full Adder, Ripple Carry Adder (RCA), and BCD Adder. |
| **12-15_mux_demux**    | **Data Selection**      | Multiplexers (2:1, 4:1) and Demultiplexers (1:2, 1:4).           |
| **16-17_enc_dec**      | **Encoding/Decoding**   | Priority Encoders and Decoders.                                  |
| **18-21_flip_flops**   | **Flip-Flops**          | Sequential storage elements: D, T, and JK Flip-Flops.            |
| **22-25_counters**     | **Basic Counters**      | 2-bit Up, Down, Up/Down, and Ripple counters.                    |
| **26-27_adv_counters** | **Advanced Counters**   | Ring Counter and Johnson Counter implementations.                |
| **28_alu**             | **ALU**                 | A complete Arithmetic Logic Unit with modular components.        |

## Technologies Used

- **Language:** Verilog HDL (IEEE 1364 Standard)
- **Simulator:** Icarus Verilog (`iverilog`)
- **Runtime:** VVP (Icarus Verilog Runtime)
- **Waveform Viewer:** GTKWave (optional, for viewing `.vcd` files)

## Prerequisites

Before running the simulations, ensure you have the necessary tools installed:

- **Windows:** [Icarus Verilog for Windows](https://bleyer.org/icarus/)
- **macOS:** `brew install icarus-verilog`
- **Linux:** `sudo apt install iverilog gtkwave`

## Getting Started

Each directory contains the Verilog source code (`.v`) and a corresponding testbench (`_tb.v`).

### 1. Compile a Project

Navigate to a project directory and compile the source and testbench files.

```bash
cd 01_and_gate
iverilog -o output.vvp and_gate.v and_gate_tb.v
```

### 2. Run the Simulation

Execute the compiled simulation file.

```bash
vvp output.vvp
```

### 3. View Waveforms (Optional)

Most testbenches generate a `.vcd` file (Value Change Dump). You can view the timing diagrams using GTKWave.

```bash
gtkwave and_gate.vcd
```

## License

This repository is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
