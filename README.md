# Verilog-32bit-Register

## LAB7: Implement 32-bit Register

### Introduction
This repository contains the RTL design and testbench for LAB7. The project was simulated and verified using EDA Playground.

### Tasks
1. Use behavior model to write Verilog code for 32-bit register.
2. Use the provided testbench to simulate and check that two designs of 32-bit register are equivalent.
3. Understand Verilog code in structural model of 32-bit register.

### Exit Criteria
The lab is considered done when there is no message "Test Failed" in the simulation log file.

### Files Included
* `REG32_ARCH_MODEL.sv`: Contains the Verilog code for the 32-bit register using structural modeling (built from 32 instances of 1-bit register).
* `REG32_BEH_MODEL.sv`: Contains the Verilog code for the 32-bit register using behavioral modeling.
* `design.sv`: Top-level design file.
* `testbench.sv`: Contains the testbench to simulate and compare the two designs.

### Design Architecture
The 32-bit register is built by replicating the 1-bit register 32 times:
### Simulation Waveform
Below is the simulation result from EPWave, verifying that the implementation is correct:

![Waveform](waveform.png)
