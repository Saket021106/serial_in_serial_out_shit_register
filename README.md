# Serial-In Serial-Out (SISO) Shift Register

## Overview
This repository contains the RTL design and testbench for a 4-bit Serial-In Serial-Out (SISO) shift register, implemented and verified using SystemVerilog. 

A SISO shift register accepts data serially (one bit at a time) and outputs it serially after a specified number of clock cycles, effectively acting as a data delay circuit.

## Repository Contents
* **`design.sv`**: The main SystemVerilog RTL module containing the logic for the 4-bit shift register.
* **`testbench.sv`**: The simulation testbench used to apply stimuli and verify the functionality of the design.
* **`circuit.pdf`**: The block diagram and schematic representation of the implemented digital circuit.
* **`waveform_result.pdf`**: The output simulation waveforms demonstrating the correct shifting of bits across clock cycles.

## Module Details

### Ports
The `serial_in_serial_out` module utilizes the following ports:

| Port Name | Direction | Type | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | `wire` | Positive-edge triggered clock signal. |
| `s_in` | Input | `wire` | Serial data input. |
| `s_out` | Output | `wire` | Serial data output (delayed by 4 clock cycles). |

### Architecture
The design utilizes a 4-bit internal register (`q[3:0]`). On every positive edge of the clock (`clk`), the bits are shifted to the left. The most significant bit (`q[3]`) is assigned to the output (`s_out`), and the incoming serial bit (`s_in`) is loaded into the least significant bit position.

## Simulation and Usage
To simulate this design:
1. Compile both `design.sv` and `testbench.sv` using a standard SystemVerilog simulator (such as ModelSim, Xilinx Vivado, or EDA Playground).
2. Run the simulation.
3. Observe the output waveforms and compare them against the provided `waveform_result.pdf` to verify that `s_out` correctly reflects `s_in` after a 4-clock-cycle delay.
