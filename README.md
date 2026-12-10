# ECE 3300 Lab - Multiplexers

## Overview

This lab uses Verilog and the Nexys A7-100T FPGA board to design and test multiplexers in Vivado.

The lab has two main parts:

- **Part 1:** Create a 3-bit 2-to-1 multiplexer.
- **Part 2:** Use the Part 1 design to create a 3-bit 4-to-1 multiplexer.

The designs were synthesized, implemented, programmed onto the Nexys A7-100T board, and tested using the onboard switches and LEDs.

---

## Part 1 - 3-Bit 2-to-1 Multiplexer

Part 1 uses three different versions of a 1-bit 2-to-1 multiplexer:

- `mux_2x1_struct.v` - Structural design using logic gates.
- `mux_2x1_simple.v` - Dataflow design using an `assign` statement.
- `mux_2x1_behav.v` - Behavioral design using an `always` block.

The file `mux_2x1_3bit.v` uses three 1-bit multiplexers to create a 3-bit 2-to-1 multiplexer.

### Part 1 Operation

The select input determines which 3-bit input appears at the output:

| Select `s` | Output |
|---|---|
| 0 | X |
| 1 | Y |

The output is displayed using LEDs 0-2 on the Nexys A7 board.

---

## Part 2 - 3-Bit 4-to-1 Multiplexer

Part 2 uses three copies of the `mux_2x1_3bit` module to build a 3-bit 4-to-1 multiplexer.

The four 3-bit inputs are:

- X
- Y
- Z
- W

Two select signals, `s0` and `s1`, determine which input is sent to the output.

| `s1` | `s0` | Output |
|---|---|---|
| 0 | 0 | X |
| 0 | 1 | Y |
| 1 | 0 | Z |
| 1 | 1 | W |

The selected 3-bit output is displayed on LEDs 0-2.

---

## Board Controls

### Inputs

- SW0-SW2: X
- SW3-SW5: Y
- SW6-SW8: Z
- SW9-SW11: W
- SW14: `s0`
- SW15: `s1`

### Outputs

- LED0-LED2: Multiplexer output
- LED14: `s0`
- LED15: `s1`

---

## Files

- `mux_2x1_struct.v`
- `mux_2x1_simple.v`
- `mux_2x1_behav.v`
- `mux_2x1_3bit.v`
- `mux_4x1_3bit.v`
- `Nexys-A7-100T-Master.xdc`

---

## Demo Video

[Watch the ECE 3300 Lab Demo Video](https://drive.google.com/file/d/13-mEWDqAVfZNOgbbOWbYwywYelhBq-nq/view?usp=drivesdk)

---

## Result

Both parts of the lab were successfully synthesized, implemented, programmed, and tested on the Nexys A7-100T FPGA board. The switches correctly selected the desired inputs, and the expected outputs were displayed on the LEDs.
