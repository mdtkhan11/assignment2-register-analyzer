# Assignment 2: Register and Memory Operations Analyzer

## Project overview

This assignment explores x86-64 registers, memory addressing, processor flags, and bitwise operations using NASM. The analyzer demonstrates how instructions change register values and how data can be accessed and stored in memory.

## Register organization

General-purpose registers have overlapping views. The 32-bit view covers the low 32 bits, the 16-bit view covers the low 16 bits, and the low and high 8-bit views cover bits 0–7 and 8–15 respectively.

| 64-bit | 32-bit | 16-bit | High 8-bit | Low 8-bit |
|---|---|---|---|---|
| RAX | EAX | AX | AH | AL |
| RBX | EBX | BX | BH | BL |
| RCX | ECX | CX | CH | CL |
| RDX | EDX | DX | DH | DL |

The initial values are `value_a = 100`, `value_b = 250`, `value_c = 500`, `byte_data = 0x3A`, and `word_data = 0x1234`. The experiment loads them into RAX, RBX, RCX, AL, and DX respectively.

### Register relationship experiment

The following values are expected when the changes are applied in order.

| Instruction | RAX afterward |
|---|---|
| `mov rax, 0x123456789ABCDEF0` | `0x123456789ABCDEF0` |
| `mov al, 0x55` | `0x123456789ABCDE55` |
| `mov ax, 0x1122` | `0x123456789ABC1122` |
| `mov eax, 0xAABBCCDD` | `0x00000000AABBCCDD` |

Writing AL or AX preserves the other bits of RAX. In 64-bit mode, writing EAX also clears the upper 32 bits of RAX. This architectural rule makes a 32-bit result available as a zero-extended 64-bit value.

![Before modifications](docs/screenshots/before_al.png)
![After modification])(docs/screenshots/after_al.png)
![RAX])(docs/screenshots/rax_after_al.png)
![RAX after ax])(docs/screenshots/rax_after_ax.png)
![RAX after eax])(docs/screenshots/rax_after_eax.png)
![RBX])(docs/screenshots/rbx.png)
![RCX])(docs/screenshots/rcx.png)
![RDX])(docs/screenshots/rdx.png)

### Special-purpose registers

| Register | Purpose |
|---|---|
| RIP | Instruction pointer, used to locate the next instruction to execute. |
| RFLAGS | Holds status and control flags. |
| RSP | Points to the top of the stack. |
| RBP | Often used as a stack frame pointer. |
| CS | Code segment selector. |
| DS | Data segment selector. |
| SS | Stack segment selector. |
| ES | Extra segment selector. |

RAX, RBX, RCX, and RDX can hold general-purpose values. RSP has a dedicated role in stack operations. RIP advances as instructions execute and changes to a new location when control flow transfers. In 64-bit mode, the usual code, data, and stack segmentation model is largely flat. Segment selectors are included for conceptual understanding and are not modified in this experiment.


## Addressing modes

Register addressing takes the source value from a register. Immediate addressing takes a constant encoded in the instruction. In each MOV below, the first operand is the destination.

```asm
mov rax, rbx
mov rcx, 100
mov rdx, 0x1234
```

For memory experiments, the array contains five 64-bit values.

```asm
numbers dq 10, 20, 30, 40, 50
```

| Mode | Example | Meaning |
|---|---|---|
| Direct | `mov rax, [rel numbers]` | Reads the first element using its label. |
| Register indirect | `lea rbx, [rel numbers]` then `mov rax, [rbx]` | Reads the value at the address held in RBX. |
| Based-indexed | `mov rcx, 2` then `mov rax, [rbx + rcx*8]` | Reads the third element when RBX points to the array. |
| Displacement | `mov rax, [rbx + 8]` | Reads the second element. |
| Indexed | `mov rax, [rbx + 4*8]` | Reads the fifth element. |

The effective address is the base plus index times scale plus displacement. Each `dq` element occupies 8 bytes, so indices 1, 2, and 4 correspond to offsets 8, 16, and 32. The expected values are 20, 30, and 50. Store the retrieved values in separate variables and inspect them in SASM.

![memory_results](docs/screenshots/results.png)

## Processor flags

ZF is set when the result is zero. CF indicates an unsigned carry or borrow. SF reflects the most significant bit of the result. OF indicates signed overflow.

| Operation | Result | ZF | CF | SF | OF |
|---|---|---:|---:|---:|---:|
| 25 − 25 (64-bit) | 0 | 1 | 0 | 0 | 0 |
| 3 − 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

Subtracting equal values produces zero. In 16-bit subtraction, 3 is smaller than 5, so the unsigned operation requires a borrow and wraps to 0xFFFE. Its top bit is set, while the signed result −2 fits in 16 bits. In 8-bit signed arithmetic, 127 + 1 exceeds the maximum of 127. The result has its top bit set and OF is set, while CF remains clear because 128 fits in an unsigned byte.

Inspect RFLAGS immediately after each arithmetic instruction using a breakpoint. The table contains expected values and should be checked against the debugger.


## Bitwise operations

The operands are `bit_a = 0x3C` and `bit_b = 0x0F`. The operations use AL so that each result is one byte.

| Operation | A | B | Result | Binary result |
|---|---|---|---|---|
| AND | 0x3C | 0x0F | 0x0C | 00001100 |
| OR | 0x3C | 0x0F | 0x3F | 00111111 |
| XOR | 0x3C | 0x0F | 0x33 | 00110011 |
| NOT | 0x3C | — | 0xC3 | 11000011 |

A in binary is `00111100` and B is `00001111`.

- AND keeps bits set in both operands.
- OR sets bits present in either operand.
- XOR sets bits where the operands differ.
- NOT inverts every bit of the operand. The x86 NOT instruction leaves the arithmetic flags unchanged.

Each result should be stored in its own byte variable for inspection.


## Compile and run

1. Install SASM with NASM and a debugger supported by your operating system. Select the NASM assembler and a 64-bit build configuration.
2. Open `src/register_analyzer.asm` in SASM.
3. Build and run the program using SASM's build and run commands. The source must match the operating system's 64-bit object format and linking configuration.
4. Start debugging and set breakpoints after the register changes, memory reads, arithmetic operations, and bitwise instructions. Inspect registers, RFLAGS, and result variables.
5. Save your own debugger screenshots in `docs/screenshots/` and add links in the sections above.

## Repository structure

```text
assignment2-register-analyzer/
├── src/
│   └── register_analyzer.asm
├── docs/
│   └── screenshots/
├── README.md
└── .gitignore
```

## Reflection

Register sizes matter because several names can refer to overlapping parts of the same register. The EAX experiment illustrates how a 32-bit write changes the full 64-bit value. Addressing modes make it possible to access arrays by combining a base address with a scaled index and an offset.

Flags help programs interpret arithmetic results and make decisions using conditional jumps. Bitwise operations are useful for masking, setting, toggling, and clearing bits. One challenge in this experiment is checking flags before another instruction changes them. Add a personal observation about your own debugging experience after running the program.
