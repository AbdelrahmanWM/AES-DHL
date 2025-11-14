# AES (SystemVerilog) -> FPGA Implementation

Project built: May 2022

This repository contains a SystemVerilog implementation of the AES (Advanced Encryption Standard) block cipher designed for FPGA synthesis and simulation. The design provides AES-128, AES-192 and AES-256 variants, key expansion, encryption and decryption cores, and per-module testbenches. Quartus project files and simulation reports are included for Intel/Altera toolchains.

**Features**

- AES-128 / AES-192 / AES-256 hardware cores (selectable by parameter)
- Key expansion (round-key generation)
- Encryption and decryption datapaths (AddRoundKey, SubBytes, ShiftRows, MixColumns)
- Per-module testbenches for unit verification
- Quartus project files (`.qpf`, `.qsf`) and NativeLink simulation reports

**Repository Layout (selected)**

- `AES/` — top-level orchestrator and AES variant wrappers (`AES.sv`, `Encryption128.sv`, `Decryption128.sv`, `KeyExpansion128.sv`, etc.)
- `Encryption128/`, `Encryption192/`, `Encryption256/` — encryption variant files and testbenches
- `Decryption128/`, `Decryption192/`, `Decryption256/` — decryption variant files and testbenches
- `KeyExpansion*/` and `Key_Expansion/` — key schedule implementations and tests
- `subBytes/`, `shiftrow/`, `mixColumns/`, `invMixColumns/` — core AES primitives
- Many `testBench.sv` files across subfolders for module-level verification
- Quartus project files: `*.qpf`, `*.qsf` and simulation reports in each project folder

**Prerequisites**

- Intel Quartus Prime (if you want to synthesize / use the provided `.qpf` projects)
- ModelSim / Questa or any SystemVerilog-capable simulator for RTL simulation
- A PowerShell terminal for the example commands below (Windows environment)

**Quick Simulation (ModelSim/Questa) — example**

1. Open a PowerShell terminal in the repository root (e.g., `D:\Quatus\Project`).
2. Create the work library, compile, and run a testbench. Example commands (adjust file lists to your simulator setup):

```powershell
# create work library
vlib work

# compile all SystemVerilog sources (may take time) - adapt path as needed
vlog -sv AES/*.sv */*.sv

# run a module-level testbench, replace <testbench_module> with the target name, e.g. work.testBench
vsim -c -do "run -all; quit" work.<testbench_module>
```

Notes:

- You may prefer to compile only the files needed by the chosen testbench to speed up compilation.
- If testbenches instantiate top-level `AES` or `Encryption128` modules, compile those files first.

**Quick Simulation (Quartus NativeLink)**

- Open the `.qpf` project in Quartus (for example `AES/AES.qpf`) and use the Simulation > NativeLink Simulation flow configured by the project files. The repo contains `.rpt` files produced by prior runs.

**Typical Workflows**

- Unit test a primitive: open the corresponding folder (e.g., `mixColumns/`), examine `testBench.sv`, compile only that testbench and its dependencies, run the simulator, and check output waveforms or textual reports.
- Verify end-to-end AES: compile `AES/AES.sv`, the corresponding `Encryption128.sv` and `KeyExpansion128.sv` and a top-level testbench that applies standard AES test vectors.

**Suggested Test Vectors**

- Add NIST AES known-answer test vectors in a top-level `aes_tb.sv` to validate correctness across 128/192/256 cases.

**Making Changes & Committing**

- After editing or adding tests, create a commit:

```powershell
git add README.md
git commit -m "Add README with build and simulation instructions"
```

**Next Steps I Can Help With**

- Create a small `aes_tb.sv` top-level testbench with standard AES known-answer vectors.
- Extract and list the mapping of module names → file paths into a tidy table.
- Add a short CONTRIBUTING or developer notes file describing preferred simulator/tool versions.

**License & Attribution**

- This repo does not include a license file. If you plan to publish on GitHub, add a `LICENSE` file (for example MIT, BSD, or another license) to clarify reuse terms.

If you want, I can commit this `README.md` for you and/or create a top-level testbench using NIST vectors. Which would you like next?
