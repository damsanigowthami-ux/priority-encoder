# 4-to-2 Priority Encoder using Verilog

## Overview

This project implements a **4-to-2 Priority Encoder** in Verilog HDL.

A priority encoder converts multiple input lines into a binary code representing the highest-priority active input.

Priority order:

```
D3 > D2 > D1 > D0
```

If more than one input is HIGH simultaneously, the encoder outputs the binary code of the highest-priority input.

---

## Truth Table

| D3 | D2 | D1 | D0 | Y | Valid |
|----|----|----|----|----|-------|
|0|0|0|0|00|0|
|0|0|0|1|00|1|
|0|0|1|X|01|1|
|0|1|X|X|10|1|
|1|X|X|X|11|1|

---

## Project Files

- priority_encoder4x2.v – Verilog design
- priority_encoder4x2_tb.v – Testbench
- priority_encoder.vcd – Waveform file
- simulation.png – Simulation waveform
- README.md – Documentation

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- ModelSim
- Vivado

---

## How to Run

### Compile

```bash
iverilog -o priority priority_encoder4x2.v priority_encoder4x2_tb.v
```

### Simulate

```bash
vvp priority
```

### View Waveform

```bash
gtkwave priority_encoder.vcd
```

---

## Expected Output

| Input D | Output Y | Valid |
|----------|----------|-------|
|0000|00|0|
|0001|00|1|
|0010|01|1|
|0100|10|1|
|1000|11|1|
|0011|01|1|
|0111|10|1|
|1111|11|1|

---

## Applications

- Interrupt Controllers
- Keyboard Encoding
- CPU Scheduling
- Bus Arbitration
- Digital Control Systems

---

## Author

Your Name

## License

MIT License