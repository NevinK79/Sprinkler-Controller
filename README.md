# Sprinkler Valve Controller — 3x8 Decoder in Verilog

A Verilog implementation of a 3-to-8 line decoder (with enable) used as the control logic for an 8-zone automatic lawn sprinkler system.

## Overview

A sprinkler system needs to open exactly one zone valve at a time to keep water pressure up. Since the controlling MCU only has 4 output pins, a 3x8 decoder with an enable input is used to map a 3-bit zone address into one of 8 valve-control lines.

**Inputs**
- `e` — enable. When `0`, all valves stay closed regardless of the address.
- `a`, `b`, `c` — 3-bit binary address of the zone to activate.

**Outputs**
- `d0`–`d7` — one line per valve/zone. Exactly one output is `1` at a time when `e = 1`; all outputs are `0` when `e = 0`.

### Truth Table

| e | a | b | c | Active output |
|---|---|---|---|----------------|
| 0 | x | x | x | none (all d0–d7 = 0) |
| 1 | 0 | 0 | 0 | d0 |
| 1 | 0 | 0 | 1 | d1 |
| 1 | 0 | 1 | 0 | d2 |
| 1 | 0 | 1 | 1 | d3 |
| 1 | 1 | 0 | 0 | d4 |
| 1 | 1 | 0 | 1 | d5 |
| 1 | 1 | 1 | 0 | d6 |
| 1 | 1 | 1 | 1 | d7 |

Each output is a straightforward AND of the enable signal with the (possibly inverted) address bits, e.g. `d0 = e . a' . b' . c'`, `d7 = e . a . b . c`, and so on — no minimization needed since the outputs are already minterms.

## Repository Contents

| File | Description |
|---|---|
| `decoder_spr.v` | Structural-model Verilog implementation of the 3x8 decoder using primitive `and`/`not` gates. |
| `tb_decoder.v` | Testbench that exhaustively exercises all 16 input combinations (`e, a, b, c`) and checks the outputs. |
| `decoder_cons.xdc` | Xilinx design constraints file mapping the module's ports to physical pins on the Basys3 (XC7A35TCPG236-1) board. |
| `decoder_spr.bit` | Generated bitstream for programming the Basys3 FPGA. |

## Design Style

`decoder_spr.v` is written using structural modeling — i.e., it's built directly from Verilog gate primitives (`and`, `not`) rather than continuous assignments or behavioral `always`/`case` blocks. This most closely mirrors the gate-level schematic (4 inverters + 8 four-input AND gates) that the decoder is based on.

## Simulation

The testbench (`tb_decoder.v`) drives `e`, `a`, `b`, and `c` through all possible combinations and displays the resulting outputs, allowing exhaustive verification of the truth table above.

To simulate in Xilinx Vivado:
1. Create a new RTL project targeting the Basys3 board (part `XC7A35TCPG236-1`).
2. Add `decoder_spr.v` as a design source.
3. Add `tb_decoder.v` as a simulation source.
4. Run **Behavioral Simulation** and inspect the waveform.

Expected behavior: when `e = 0`, all outputs (`d0`–`d7`) stay low. When `e = 1`, exactly one output goes high, matching the 3-bit address on `a`, `b`, `c`.

## Hardware

`decoder_cons.xdc` constrains the module's ports to switches/LEDs on the Basys3 board, and `decoder_spr.bit` is the corresponding bitstream — it can be loaded onto the board via Vivado's Hardware Manager to test the decoder on physical switches and LEDs.

## Background

This project follows the standard combinational design flow: capture the truth table → write minterm-based SOP equations → implement as a gate-level schematic → translate the schematic into Verilog.
