# Universal Shift Register using Verilog

## 📌 Project Overview

A **Universal Shift Register** is a sequential digital circuit that can perform multiple operations on binary data.

This project implements a **4-bit Universal Shift Register** using **Verilog HDL**.

The register supports four operations:

| Select `S1 S0` | Operation     |
| -------------- | ------------- |
| `00`           | Hold          |
| `01`           | Shift Right   |
| `10`           | Shift Left    |
| `11`           | Parallel Load |

## 🎯 Features

* 4-bit universal shift register
* Hold operation
* Shift-left operation
* Shift-right operation
* Parallel-load operation
* Synchronous operation using a clock
* Reset functionality
* Verilog testbench included
* Simulation output included

## 🧠 Block Diagram

```text
                 +----------------------+
 Parallel Input  |                      |
 P[3:0] -------->|                      |
                 |                      |
 Serial Left ---->|   4-Bit Universal   |----> Q[3:0]
 Serial Right --->|    Shift Register   |
                 |                      |
 S1, S0 --------->|     Control Logic   |
 Clock ---------->|                      |
 Reset ---------->|                      |
                 +----------------------+
```

## ⚙️ Operation

### 1. Hold

When `S1S0 = 00`, the register keeps its previous value.

```text
Q(next) = Q
```

### 2. Shift Right

When `S1S0 = 01`, the data shifts one position to the right.

```text
Q[3] <= Serial_Right
Q[2] <= Q[3]
Q[1] <= Q[2]
Q[0] <= Q[1]
```

### 3. Shift Left

When `S1S0 = 10`, the data shifts one position to the left.

```text
Q[3] <= Q[2]
Q[2] <= Q[1]
Q[1] <= Q[0]
Q[0] <= Serial_Left
```

### 4. Parallel Load

When `S1S0 = 11`, all four bits are loaded simultaneously.

```text
Q <= Parallel_Input
```

## 📋 Truth Table

| S1 | S0 | Operation     |
| -: | -: | ------------- |
|  0 |  0 | Hold          |
|  0 |  1 | Shift Right   |
|  1 |  0 | Shift Left    |
|  1 |  1 | Parallel Load |

## 🛠️ Requirements

You can simulate this project using:

* Icarus Verilog
* ModelSim
* QuestaSim
* Vivado
* GTKWave

## ▶️ Simulation using Icarus Verilog

Compile the Verilog files:

```bash
iverilog -o universal_shift_register_tb universal_shift_register.v universal_shift_register_tb.v
```

Run the simulation:

```bash
vvp universal_shift_register_tb
```

To generate a waveform:

```bash
gtkwave universal_shift_register.vcd
```

## 📂 Files

### `universal_shift_register.v`

Contains the RTL design of the 4-bit Universal Shift Register.

### `universal_shift_register_tb.v`

Contains the testbench used to verify all four operations.

### `output/simulation_output.txt`

Contains the expected simulation results.

## 🎓 Applications

Universal shift registers are commonly used in:

* Digital communication
* Data transfer
* Serial-to-parallel conversion
* Parallel-to-serial conversion
* Temporary data storage
* Digital signal processing
* Microprocessor and digital system design

## 🚀 Future Improvements

* Expand the design to 8-bit or 16-bit
* Add bidirectional serial communication
* Implement FPGA-based hardware testing
* Add a graphical waveform demonstration
* Create an FPGA board implementation

## 👩‍💻 Author

**Mangali Deepika**

B.Tech – Electronics and Communication Engineering

## ⭐ Conclusion

This project demonstrates the design and simulation of a **4-bit Universal Shift Register using Verilog HDL**. It provides practical understanding of sequential circuits, shift operations, parallel loading, clocked logic, and RTL design.
