# 8-bit Harvard Softprocessor (Verilog)

Single-cycle 8-bit Harvard CPU written in Verilog, with `gpi`/`gpo` I/O, a sequential testbench.

## Overview

- **Architecture:** Harvard (separate `i_mem` and `d_mem`), single-cycle
- **Widths:** 8-bit data, 32-bit instructions (no separate decoder — control bits sit directly in the instruction word)
- **Latency:** 0 cycles on `i_mem`, ALU, and `d_mem`; 1 cycle (synchronous) on registers and `PC`
- **Instructions (11):** `and`, `andi`, `add`, `addi`, `movi`, `load`, `loadi`, `jump`, `jumpi`, `jnz`, `jz`

## Instruction Format (32 bits)

| Bits | Field | Purpose |
| :--- | :--- | :--- |
| `[25:24]` | `pc_op` | `00`: `PC+1`, `01`: jump, `10`: `jnz`, `11`: `jz` |
| `[21:20]` | `alu_op` | `00`: `AND`, `01`: `ADD`, `10`: `a == 0`, `11`: pass `b` |
| `[18:16]` | `rx_op` | Source `Rx` (`ALU.a`, zero-check) |
| `[15]` | `imm_op` | `0`: `Ry`, `1`: `imm` |
| `[14:12]` | `ry_op` | Source `Ry` |
| `[11]` | `rd_op` | `0`: ALU result, `1`: `d_mem[alu_res]` |
| `[10:8]` | `d_op` | Destination `Rd` |
| `[7:0]` | `imm` | 8-bit immediate / address |

Unused bits are `0`.

## Demo sequence 

`LED0` (~1 s) → `LED1` (wait for `SW0`) → `LED2` (~1 s) → `LED3` (wait for `SW1`).
