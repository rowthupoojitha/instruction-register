# 8-bit Instruction Register using Verilog

## 📌 Project Description

This project implements an **8-bit Instruction Register (IR)** using Verilog HDL.

An instruction register is a register used in a processor to store the current instruction fetched from memory. The instruction is loaded into the register on the rising edge of the clock when the `load` signal is enabled.

## 🛠️ Features

* 8-bit instruction register
* Synchronous instruction loading
* Asynchronous reset
* Clock-controlled operation
* Verilog testbench included
* Simulation waveform generated using VCD

## 📁 Project Structure

```text
instruction-register/
│
├── README.md
├── src/
│   └── instruction_register.v
├── testbench/
│   └── instruction_register_tb.v
└── simulation/
    └── waveform.vcd
```

## 🔌 Inputs and Outputs

| Signal            | Direction | Width | Description                 |
| ----------------- | --------- | ----: | --------------------------- |
| `clk`             | Input     | 1 bit | Clock signal                |
| `reset`           | Input     | 1 bit | Resets the register         |
| `load`            | Input     | 1 bit | Enables instruction loading |
| `instruction_in`  | Input     | 8 bit | Input instruction           |
| `instruction_out` | Output    | 8 bit | Stored instruction          |

## ⚙️ Working

1. When `reset = 1`, the instruction register is cleared to `00000000`.
2. When `reset = 0` and `load = 1`, the input instruction is loaded on the rising edge of `clk`.
3. When `load = 0`, the previous instruction is retained.
4. The stored instruction appears at `instruction_out`.

## 💻 Simulation

The project can be simulated using **Icarus Verilog and GTKWave**.

### Compile

```bash
iverilog -o instruction_register_sim \
src/instruction_register.v \
testbench/instruction_register_tb.v
```

### Run simulation

```bash
vvp instruction_register_sim
```

### Open waveform

```bash
gtkwave waveform.vcd
```

## 📊 Expected Output

| Time (ns) | Reset | Load | Instruction In | Instruction Out |
| --------: | ----: | ---: | -------------- | --------------- |
|         0 |     1 |    0 | `00000000`     | `00000000`      |
|        10 |     0 |    1 | `10101010`     | `10101010`      |
|        20 |     0 |    1 | `11001100`     | `11001100`      |
|        30 |     0 |    0 | `11110000`     | `11001100`      |
|        40 |     0 |    1 | `01010101`     | `01010101`      |

## 🎯 Applications

* CPU design
* Processor datapath
* Instruction decoding
* Digital system design
* Computer architecture projects

## 👨‍💻 Author

**Your Name**

## 📜 License

This project is created for educational purposes.
