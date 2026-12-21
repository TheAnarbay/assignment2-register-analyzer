# Assignment 2: Register & Memory Operations Analyzer

## A. Project Overview
NASM x86-64 program (`src/register_analyzer.asm`) built and debugged in SASM to demonstrate register hierarchies, memory addressing modes, `RFLAGS` behavior, and bitwise operations.

## B. Register Organization

### General-Purpose Registers
`RAX` (64-bit) -> `EAX` (32-bit) -> `AX` (16-bit) -> `AH` (bits 8–15) + `AL` (bits 0–7). Same layout for `RBX`, `RCX`, `RDX`.

* `AL = 0x55` / `AX = 0x1122` -> modifies only lower 8/16 bits; upper bits stay intact.
* `EAX = 0xAABBCCDD` -> automatically zeroes upper 32 bits of `RAX` (`0x00000000AABBCCDD`) to avoid partial-register stalls in x86-64.

### Special-Purpose & Segment Registers
* `RIP` -> address of next instruction (increments by instruction byte length or updates on jumps/calls).
* `RFLAGS` -> CPU status flags updated by arithmetic/logic instructions.
* `RSP` / `RBP` -> stack top / stack frame base pointers.
* `CS`, `DS`, `SS`, `ES` -> segment selectors (flat memory model in x86-64; managed by OS, not modified manually).

### Screenshots
* `![RAX Before/After](docs/screenshots/1.png)`
* `[Special Registers](docs/screenshots/2.png)`
* `(docs/screenshots/3.png)`
* `(docs/screenshots/4.png)`


---

## C. Addressing Modes

### Register & Immediate
* `mov rax, rbx` -> Register addressing (`src`: `rbx`, `dst`: `rax`).
* `mov rcx, 100` / `mov rdx, 0x1234` -> Immediate addressing (`src`: constant, `dst`: register).

### Memory Addressing (`numbers dq 10, 20, 30, 40, 50`)
Formula: `Effective Address = Base + (Index * Scale) + Displacement` (`Scale = 8` bytes per 64-bit element).

* **Direct:** `mov rax, [numbers]` -> `10`
* **Register Indirect:** `lea rbx, [numbers]` -> `mov rax, [rbx]` -> `10`
* **Based-Indexed:** `mov rax, [rbx + rcx*8]` (`rcx = 2`) -> `rbx + 16` -> `30`
* **Displacement + Indexed:**
    * `numbers[1]` -> `[rbx + 8]` -> `20`
    * `numbers[2]` -> `[rbx + rcx*8 + 8]` (`rcx = 1`) -> `30`
    * `numbers[4]` -> `[rbx + rcx*8 + 8]` (`rcx = 3`) -> `50`

### Screenshots
* `![Memory Access](docs/screenshots/memory_access.png)`

---

## D. Processor Flags

* `ZF` -> `1` if result == `0`
* `CF` -> `1` on unsigned carry out / borrow
* `SF` -> copies MSB of result (`1` = negative)
* `OF` -> `1` on signed overflow

| Operation | Result | ZF | CF | SF | OF | Reason |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| `25 - 25` | `0` | `1` | `0` | `0` | `0` | Result = `0` -> `ZF=1` |
| `3 - 5` (16-bit) | `0xFFFE` | `0` | `1` | `1` | `0` | Unsigned borrow (`3 < 5`) -> `CF=1`; MSB=1 -> `SF=1`; signed `-2` fits 16-bit -> `OF=0` |
| `127 + 1` (8-bit) | `0x80` | `0` | `0` | `1` | `1` | Signed max `+127` wraps to `-128` (`0x80`) -> `OF=1, SF=1`; no bit-7 carry -> `CF=0` |

### Screenshots
* `![RFLAGS](docs/screenshots/5.png)`
* `(docs/screenshots/6.png)`
* `(docs/screenshots/7.png)`

---

## E. Bitwise Operations (`bit_a = 0x3C`, `bit_b = 0x0F`)

| Op | Operand A | Operand B | Result | Rule |
| :--- | :--- | :--- | :--- | :--- |
| `AND` | `0x3C` (`0011 1100`) | `0x0F` (`0000 1111`) | `0x0C` (`0000 1100`) | `1` if both bits == `1` (bits 2, 3 remain) |
| `OR` | `0x3C` (`0011 1100`) | `0x0F` (`0000 1111`) | `0x3F` (`0011 1111`) | `1` if either bit == `1` (bits 0–5 set) |
| `XOR` | `0x3C` (`0011 1100`) | `0x0F` (`0000 1111`) | `0x33` (`0011 0011`) | `1` if bits differ (bits 0, 1, 4, 5) |
| `NOT` | `0x3C` (`0011 1100`) | — | `0xC3` (`1100 0011`) | Inverts all bits; `RFLAGS` unchanged by x86 design |

### Screenshots
* `![Bitwise](docs/screenshots/bitwise.png)`

---

## F. Compile & Run
1. Open `src/register_analyzer.asm` in **SASM**.
2. **Settings -> Build:** Mode `x64`, Assembler `NASM` (add `-no-pie` to linker options on Linux if using non-`rel` addressing).
3. **F9** to run, **F5** with breakpoints to inspect registers, memory, and `RFLAGS`.

---

## G. Reflection
This task demonstrated how x86-64 sub-registers map onto 64-bit registers—specifically why 32-bit writes clear the upper 32 bits of `RAX`—and how array indexing translates into `Base + Index * Scale + Displacement` memory calculations. 
