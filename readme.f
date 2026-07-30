# 1-Bit Full Adder using Verilog

## Overview

This project implements a **1-bit Full Adder** in Verilog HDL. A Full Adder adds three binary inputs (A, B, and Carry-in) and produces two outputs:

- Sum
- Carry-out

---

## Truth Table

| A | B | Cin | Sum | Cout |
|---|---|-----|-----|------|
|0|0|0|0|0|
|0|0|1|1|0|
|0|1|0|1|0|
|0|1|1|0|1|
|1|0|0|1|0|
|1|0|1|0|1|
|1|1|0|0|1|
|1|1|1|1|1|

---

## Logic Equations

```
Sum  = A XOR B XOR Cin
Cout = (A & B) | (B & Cin) | (A & Cin)
```

---

## Files

- `full_adder.v` – Full Adder design
- `tb_full_adder.v` – Testbench
- `README.md` – Project documentation

---

## Simulation

### Compile

```bash
iverilog -o full_adder full_adder.v tb_full_adder.v
```

### Run

```bash
vvp full_adder
```

### View Waveform (Optional)

Add the following lines inside the testbench:

```verilog
initial begin
    $dumpfile("full_adder.vcd");
    $dumpvars(0, tb_full_adder);
end
```

Then open the waveform:

```bash
gtkwave full_adder.vcd
```

---

## Expected Output

```
A B Cin | Sum Cout
0 0 0   | 0   0
0 0 1   | 1   0
0 1 0   | 1   0
0 1 1   | 0   1
1 0 0   | 1   0
1 0 1   | 0   1
1 1 0   | 0   1
1 1 1   | 1   1
```

---

## Author

P.SAI MOUNITHA

