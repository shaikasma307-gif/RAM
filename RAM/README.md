# RAM – Random Access Memory

## Description

This project implements a simple synchronous Random Access Memory (RAM) using Verilog HDL.

The RAM can store 8-bit data at 4 different memory locations and allows data to be written and read using an address.

## Features

* 4 memory locations
* 8-bit data width
* 2-bit address
* Synchronous write operation
* Synchronous read operation

## Files

* `ram.v` – Verilog design code
* `ram_tb.v` – Testbench for simulation
* `expected_output.txt` – Expected simulation output

## Memory Organization

| Address | Data  |
| ------: | ----- |
|      00 | 8-bit |
|      01 | 8-bit |
|      10 | 8-bit |
|      11 | 8-bit |

## How to Run

Using Icarus Verilog:

```bash
iverilog -o ram_sim ram.v ram_tb.v
vvp ram_sim
```

## Applications

RAM is commonly used in processors, embedded systems, digital systems, and FPGA-based designs.
