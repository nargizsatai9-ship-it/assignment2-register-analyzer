# Assignment 2: Register and Memory Operations Analyzer

## A. Project Overview
I wrote `register_analyzer.asm` in NASM x86-64 and tested it in SASM to check general-purpose and special registers, addressing modes, `RFLAGS`, and bitwise operations.

## B. Register Organization
- Tested `RAX`, `RBX`, `RCX`, `RDX` and how `RAX`, `EAX`, `AX`, `AH`, and `AL` overlap.
- Writing to `AL` (`0x55`) or `AX` (`0x1122`) kept the upper bits unchanged, while writing to `EAX` (`0xAABBCCDD`) zero-extended and cleared the upper 32 bits of `RAX`.
- `RIP` points to the next instruction, `RSP`/`RBP` track the stack, and `RFLAGS` holds status flags; I left segment registers (`CS`, `DS`, `SS`, `ES`) alone in 64-bit mode.

## C. Addressing Modes
- Checked register and immediate moves (`mov rax, rbx`, `mov rcx, 100`, `mov rdx, 0x1234`).
- For `numbers` (`dq 10, 20, 30, 40, 50`), used direct (`[numbers]`), indirect (`lea rbx, [numbers]`, `[rbx]`), base+index (`[rbx + rcx*8]`), and displacement (`[numbers + 1*8]`, `[numbers + 2*8]`, `[numbers + 4*8]`).
- Effective address is `Base + Index * Scale + Displacement`; `Scale` is `8` because each `dq` element is 8 bytes.

## D. Processor Flags
| Operation | Result | ZF | CF | SF | OF |
| :--- | :---: | :---: | :---: | :---: | :---: |
| `25 - 25` | `0` | `1` | `0` | `0` | `0` |
| `3 - 5` (16-bit) | `0xFFFE` | `0` | `1` | `1` | `0` |
| `127 + 1` (8-bit) | `0x80` | `0` | `0` | `1` | `1` |

- `ZF=1` on `25 - 25` because the result is zero.
- `CF` tracks unsigned borrow/carry (`3 - 5` borrowed), `SF` mirrors the sign bit, and `OF` triggers on `127 + 1` because signed 8-bit max is `127`.

## E. Bitwise Operations
| Operation | Operand A | Operand B | Result | Binary (A / B / Result) |
| :--- | :---: | :---: | :---: | :--- |
| `AND` | `0x3C` | `0x0F` | `0x0C` | `00111100` / `00001111` / `00001100` |
| `OR` | `0x3C` | `0x0F` | `0x3F` | `00111100` / `00001111` / `00111111` |
| `XOR` | `0x3C` | `0x0F` | `0x33` | `00111100` / `00001111` / `00110011` |
| `NOT` | `0x3C` | — | `0xC3` | `00111100` / — / `11000011` |

- `AND`, `OR`, and `XOR` follow standard bit masks; `NOT` flips all bits and does not modify flags.

## F. Instructions to Compile and Run
1. Open **SASM** in **x64** (NASM) mode.
2. Open `register_analyzer.asm`.
3. Run (`F9`) or step with breakpoints (`F8`) at `nop` instructions.

## G. Reflection
The clearest takeaways for me were `EAX` clearing the upper half of `RAX`, `* 8` scaling for `dq` arrays, and the difference between `CF` and `OF`. Catching flags at the right breakpoint in SASM took the most trial and error.
