<!---
This file is used to generate your project datasheet. Please fill in the information below and delete any unused sections.
You can also include images in this folder and reference them in the markdown. Each image must be less than 512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This Verilog design implements a 4-bit synchronous up-counter with reset and enable control signals.
On every rising edge of the clock, if rst_n = 0 the counter is cleared to 0000; otherwise, if enable = 1,
the counter increases by 1 (0000, 0001, ..., 1111, then it wraps back to 0000). If enable = 0 the count holds.
Based on Lab 6 of "Verilog to Digital Chip Introductory Lab Manual Part 2" by I. Islam and H. Singh.

## How to test

Initialize the clock, reset, and enable signals. First assert the reset (rst_n = 0) and then de-assert it (rst_n = 1).
Start counting by setting enable = 1; counter_out counts 0 to 15 and wraps. Stop counting by setting enable = 0.
The cocotb testbench (test/test.py) checks the reset, 20 clock cycles of counting (including the wrap from 15 to 0), the hold, and a second reset.

## External hardware

NONE

## Pinout

### Inputs

| Pin   | Name |
|-------|------|
| ui[0] | enable |
| ui[1] | |
| ui[2] | |
| ui[3] | |
| ui[4] | |
| ui[5] | |
| ui[6] | |
| ui[7] | |

### Outputs

| Pin   | Name |
|-------|------|
| uo[0] | counter_out[0] |
| uo[1] | counter_out[1] |
| uo[2] | counter_out[2] |
| uo[3] | counter_out[3] |
| uo[4] | |
| uo[5] | |
| uo[6] | |
| uo[7] | |
