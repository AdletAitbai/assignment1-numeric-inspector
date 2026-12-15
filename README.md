# Assignment 1: Numeric Data Inspector

## A. Project Overview
This project is an x86-64 NASM assembly program (`numeric_inspector.asm`). It shows how different integer sizes are stored in memory, how data moves between memory and CPU registers, and how basic arithmetic works in assembly.

Implemented features:
- Declared `db`, `dw`, `dd`, `dq` variables and the constant `MULTIPLIER`.
- Loaded variables into 64-bit registers (`MOV`, `MOVZX`) and saved them to `.bss`.
- Implemented `ADD`, `SUB`, `IMUL`, `DIV`, and signed addition (`-37 + 8 = -29`).
- Verified all register and memory values in the SASM debugger.

## B. Environment and Program Structure
- **IDE:** SASM
- **Assembler:** NASM (Intel syntax)
- **Architecture:** x86-64

**Sections:**
- `section .data` — stores variables with initial values.
- `section .bss` — reserves empty memory for results.
- `section .text` — contains program instructions.
- `global main` and `main:` — the entry point where program execution starts.

**Registers and Memory:**
- **Register vs. Memory (Q7):** A register is small, very fast memory inside the CPU. RAM (memory location) is outside the CPU, much larger, and slower.
- **Instruction Pointer & General-Purpose Registers (Q10):** The instruction pointer (`RIP`) holds the address of the next instruction to run. General-purpose registers (`RAX`, `RCX`, `RDX`, `R8`–`R10`) hold numbers and calculation results.

## C. Data Representation

| Variable | Directive | Size | Initial Value |
| :--- | :--- | :--- | :--- |
| `byte_value` | `db` | 1 byte (8 bits) | `0x2A` (42) |
| `word_value` | `dw` | 2 bytes (16 bits) | `0x1234` |
| `dword_value` | `dd` | 4 bytes (32 bits) | `0x12345678` |
| `qword_value` | `dq` | 8 bytes (64 bits) | `0x1122334455667788` |
| `first_number` | `dq` | 8 bytes (64 bits) | `125` |
| `second_number` | `dq` | 8 bytes (64 bits) | `8` |
| `signed_number` | `dq` | 8 bytes (64 bits) | `-37` |

- **Data sizes (Q3):** `db` = 1 byte (8 bits), `dw` = 2 bytes (16 bits), `dd` = 4 bytes (32 bits), `dq` = 8 bytes (64 bits).
- **Variable vs. Constant:** A variable takes space in memory (`.data` or `.bss`). A constant (`MULTIPLIER equ 3`) is just a name replaced by a number during assembly and takes no memory.
- **Number systems (Q1):** Decimal is base 10 (`0–9`), binary is base 2 (`0–1`, used by hardware), and hexadecimal is base 16 (`0–9`, `A–F`, shorter way to read binary bytes).
- **Number 42 conversion (Q2):** Decimal `42` = Binary `00101010` = Hex `0x2A`.
- **Signed vs. Unsigned (Q4):** Unsigned integers store only `0` and positive numbers. Signed integers store both positive and negative numbers (the first bit is the sign).
- **Two's Complement (Q5):** To make a negative number, invert all bits and add `1`. For example, `-29` in 64-bit hex is `0xFFFFFFFFFFFFFFE3`.
- **Little-Endian (Q6):** x86-64 stores the lowest byte at the lowest memory address because it makes arithmetic and type conversion simpler and keeps compatibility with older x86 CPUs.
  - `qword_value = 0x1122334455667788` in memory (low to high address): `88 77 66 55 44 33 22 11`.

## D. Implementation and Results

**Data Transfer:**
- Registers (`rax`, `rcx`) are CPU storage; memory operands (`[first_number]`) use brackets to read/write RAM. Because x86-64 cannot `MOV` directly from memory to memory, values are loaded into registers first and then saved to `.bss`.
- **`MOVZX` (Q8):** Loads a smaller value (8 or 16 bits) into a 64-bit register and fills the remaining upper bits with zeros.
- **`MOV` vs. `MOVZX` (Q9):** `MOV` copies values of the same size. `MOVZX` copies a smaller value into a bigger register and sets upper bits to `0`.

**Arithmetic:**
- `ADD` and `SUB` add and subtract values in `RAX`.
- `IMUL` multiplies `RAX` by `second_number`.
- `DIV` divides `RDX:RAX` by `RCX`. `RDX` is cleared first with `xor rdx, rdx`. The quotient goes to `RAX` and the remainder goes to `RDX`.
- Signed addition adds `8` to `-37`, giving `-29`.

| Operation | Instruction | Expected | Actual |
| :--- | :--- | :--- | :--- |
| Addition (`125 + 8`) | `ADD` | `133` | `133` |
| Subtraction (`125 - 8`) | `SUB` | `117` | `117` |
| Multiplication (`125 * 8`) | `IMUL` | `1000` | `1000` |
| Unsigned Division (`125 / 8`) | `DIV` | Quotient: `15`, Remainder: `5` | Quotient: `15`, Remainder: `5` |
| Signed Addition (`-37 + 8`) | `ADD` | `-29` | `-29` |

**Screenshots:**

![Registers](docs/screenshots/registers.png)

![Memory Results](docs/screenshots/memory_results.png)

![Little-Endian](docs/screenshots/little_endian.png)

## E. Instructions to Assemble and Run
1. Open **SASM**.
2. In **Settings -> Build**, select **Mode: x64** and **Assembler: NASM**.
3. Open `src/numeric_inspector.asm`.
4. Press **Ctrl + F9** to build the program.
5. Set breakpoints before arithmetic and before `xor rax, rax`, then press **F5** (Debug) and open **Show registers** and **Show memory** to check the values.

## F. Reflection
In this work, I learned the basics of assembly programming. Now I understand how the CPU works with numbers. Instructions take data from memory, put it in registers, do math, and save the result back to memory. The SASM debuger also helped me see how little-endian works.
However, some parts were really hard for me. I had to remember to make `rdx` zero before `div`, use `movzx` for small numbers, and pick the right types in SASM. Assembly is very different from high-level languages. In high-level languages, math takes one short line. In assembly, I must write every small step by hand and use registers.

