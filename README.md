# AES (SystemVerilog) FPGA Implementation

**Project built:** May 2022  
**Technologies:** SystemVerilog, Quartus, ModelSim/Questa, FPGA

This repository contains a SystemVerilog implementation of the AES (Advanced Encryption Standard) block cipher for FPGA synthesis and simulation. The design supports AES-128, AES-192, and AES-256, including key expansion, encryption, and decryption cores, along with per-module testbenches.  

## Features

- Parameterizable AES-128 / AES-192 / AES-256 hardware cores  
- Full key expansion and round primitives (SubBytes, ShiftRows, MixColumns, AddRoundKey)  
- Encryption and decryption datapaths  
- Module-level testbenches for verification  
- Quartus project files and ModelSim/Questa simulation-ready  

## Repository Layout

- `AES/` — top-level orchestrator and AES variant wrappers  
- `Encryption*/` — encryption cores and testbenches  
- `Decryption*/` — decryption cores and testbenches  
- `KeyExpansion*/` — key schedule modules  
- `subBytes/`, `shiftRows/`, `mixColumns/`, `invMixColumns/` — AES primitives  

## Prerequisites

- Intel Quartus Prime (for synthesis)  
- ModelSim / Questa (for RTL simulation)  

## Quick Simulation (ModelSim/Questa)

```powershell
# create work library
vlib work

# compile all SystemVerilog sources
vlog -sv AES/*.sv */*.sv

# run a testbench, replace <testbench_module> with your module
vsim -c -do "run -all; quit" work.<testbench_module>
