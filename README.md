# 8-bit Harvard Softprocessor (Verilog)

Single-cycle 8-bit Harvard CPU written in Verilog, with `gpi`/`gpo` I/O, stack support (`PUSH`/`POP`/`CALL`/`RET`), and a self-checking testbench.

## Overview

- **Architecture:** Harvard (separate `i_mem` and `d_mem`), single-cycle
- **Widths:** 8-bit data/address, 32-bit instructions (no separate decoder — control bits sit directly in the instruction word)
- **Registers:** `R0`–`R5` general-purpose, `R6` hardwired zero (read-only sink), `R7` program counter (`PC`)
- **Latency:** 0 cycles on `i_mem`, ALU, and `d_mem`; 1 cycle (synchronous) on registers, `PC`, and `SP`
- **Instructions (16):** `and`, `andi`, `add`, `addi`, `movi`, `load`, `loadi`, `store`, `jump`, `jumpi`, `jnz`, `jz`, `push`, `pop`, `call`, `ret`

## Instruction Format (32 bits)

| Bits | Field | Purpose |
| :--- | :--- | :--- |
| `[28:26]` | `sp_op` | `000`: none, `001`: `push`, `010`: `pop`, `011`: `call`, `100`: `ret` |
| `[25:24]` | `pc_op` | `00`: `PC+1`, `01`: jump, `10`: `jnz`, `11`: `jz` |
| `[21:20]` | `alu_op` | `00`: `AND`, `01`: `ADD`, `10`: `a == 0`, `11`: pass `b` |
| `[19]` | `dmem_we` | `0`: read / no write, `1`: write to `d_mem` (`store`, `push`, `call`) |
| `[18:16]` | `rx_op` | Source `Rx` (`ALU.a`, zero-check) |
| `[15]` | `imm_op` | `0`: `Ry`, `1`: `imm` |
| `[14:12]` | `ry_op` | Source `Ry` (`ALU.b` when `imm_op = 0`, write data for `store`/`push`) |
| `[11]` | `rd_op` | `0`: ALU result, `1`: `d_mem` read data |
| `[10:8]` | `d_op` | Destination `Rd` (use `110` / `R6` when no register write is needed) |
| `[7:0]` | `imm` | 8-bit immediate / address |

Unused bits (`[31:29]`, `[23:22]`) are `0`.
