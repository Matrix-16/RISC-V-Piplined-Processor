# RV32I 5-Stage Pipelined Processor

A cycle-accurate, 5-stage pipelined RISC-V processor (RV32I base integer instruction set) implemented in Verilog. This project focuses on rigorous RTL design, resolving complex data hazards, and maintaining pipeline stability under critical edge conditions.

## 🏗️ Architecture Overview

The core implements a classic 5-stage RISC-V pipeline:
1. **Instruction Fetch (IF):** Program Counter logic and Instruction Memory.
2. **Instruction Decode (ID):** Register File (with internal write-through) and Control Unit decoding.
3. **Execute (EX):** ALU and Branch target calculation.
4. **Memory (MEM):** Data Memory access with combinational reads for tight load-use timing.
5. **Write-Back (WB):** Multiplexing ALU and Memory results back to the Register File.

### Hazard & Control Logic
To achieve maximum Instructions Per Cycle (IPC), the pipeline includes dedicated conflict-resolution hardware:
* **Forwarding Unit:** Detects EX/MEM and MEM/WB data hazards, actively bypassing stale register data by forwarding execution results directly to the ALU.
* **Hazard Detection Unit:** Identifies Load-Use data dependencies and branch prediction failures, injecting hardware stalls (bubbles) and flushing the pipeline with architectural NOPs (`0x00000013`).

## 🧪 Verification & Testing

Writing Verilog is only half the battle; this core was rigorously verified against complex execution conditions using Vivado simulation.

* **Self-Checking Assembly Suites:** Validated using `hazard_test.hex`, a targeted testbench designed to intentionally trigger deep pipeline data dependencies.
* **State Propagation:** Eliminated simulator `x`-state propagation faults by strictly defining initialization states across all memory arrays and pipeline registers.
* **Memory Synchronization:** Resolved asynchronous/synchronous timing mismatches between the MEM stage and BRAM arrays to guarantee deterministic 1-cycle Load-Use stalls.
* **Control Path Resiliency:** Implemented safe fallbacks for missing/unsupported opcodes and protected `x0` from internal write-backs.

## 🛠️ Toolchain

* **Language:** Verilog HDL
* **Simulation & Synthesis:** Xilinx Vivado

## 🚀 How to Run

1. Clone this repository:
   ```bash
   git clone [https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git](https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git)
