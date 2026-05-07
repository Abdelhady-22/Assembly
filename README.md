# Computer Architecture — Assembly Task 2025/2026

**Student:** Abdelhady Ali Mohamed
**Department:** Scientific Computing
**Year:** Fourth Year
**Section:** 2
**Course:** Computer Architecture

---

## Project Overview

This project implements three assembly tasks in both Python and MIPS Assembly, along with an extra floating-point task. Each MIPS program stores the student's full name and section in memory and displays the first character of each name part with its ASCII value before performing the main task.

**Name Initials Display (appears in every MIPS program):**
```
A : 65   (Abdelhady)
A : 65   (Ali)
M : 77   (Mohamed)
```

---

## File Structure

```
├── task1_sum_sub.py          # Python  — Sum & Subtraction of 3 numbers
├── task1_sum_sub.asm         # MIPS    — Sum & Subtraction of 3 numbers
│
├── task2_even_odd.py         # Python  — Even or Odd checker
├── task2_even_odd.asm        # MIPS    — Even or Odd checker
│
├── task3_count.py            # Python  — Count from 1 to 50
├── task3_count.asm           # MIPS    — Count from 1 to 50
│
├── extra_float_sum_sub.asm   # MIPS    — Float Sum & Subtraction (extra task)
│
├── doc1_project.docx         # Full project report (Tasks 1, 2, 3)
└── doc2_float_task.docx      # Extra task report (Float Sum/Sub)
```

---

## How to Run

### Python Files — VSCode
1. Open any `.py` file in VSCode
2. Press `F5` or run in terminal:
```bash
python task1_sum_sub.py
python task2_even_odd.py
python task3_count.py
```

### MIPS Assembly Files — MARS
1. Open MARS (MIPS Assembler and Runtime Simulator)
2. Go to **File → Open** and select any `.asm` file
3. Click **Assemble** (F3)
4. Click **Run** (F5)
5. Interact via the **Run I/O** console at the bottom

---

## Task Descriptions

---

### Task 1 — Sum and Subtraction of Three Numbers

**File:** `task1_sum_sub.py` / `task1_sum_sub.asm`

Reads three integers from the user and computes:
- `Sum = a + b + c`
- `Subtraction = a - b - c`

**Sample Run:**
```
Enter first number : 10
Enter second number: 5
Enter third number : 3
Sum         = 18
Subtraction = 2
```

**MIPS Key Instructions:**
| Instruction | Purpose |
|---|---|
| `li $v0, 5` / `syscall` | Read integer from user |
| `move $t0, $v0` | Save input to register |
| `add $t3, $t0, $t1` | Add two registers |
| `sub $t4, $t0, $t1` | Subtract two registers |
| `li $v0, 1` / `syscall` | Print integer |

---

### Task 2 — Even or Odd Checker

**File:** `task2_even_odd.py` / `task2_even_odd.asm`

Reads one integer and checks whether it is even or odd using a **bitwise AND** operation on the Least Significant Bit (LSB).

- If `number AND 1 == 0` → **EVEN**
- If `number AND 1 == 1` → **ODD**

**Sample Run:**
```
Enter a number: 7
The number is ODD

Enter a number: 12
The number is EVEN
```

**MIPS Key Instructions:**
| Instruction | Purpose |
|---|---|
| `andi $t1, $t0, 1` | Isolate LSB (bit 0) |
| `beq $t1, $zero, even_label` | Branch if even |
| `j end` | Jump to exit after odd branch |

---

### Task 3 — Count from 1 to 50

**File:** `task3_count.py` / `task3_count.asm`

Uses a loop to print all integers from 1 to 50, each on a new line.

**Sample Run:**
```
Counting from 1 to 50:
1
2
3
...
50
```

**MIPS Key Instructions:**
| Instruction | Purpose |
|---|---|
| `li $t0, 1` | Initialize counter to 1 |
| `li $t1, 51` | Set loop limit to 51 |
| `beq $t0, $t1, end` | Exit loop when counter reaches 51 |
| `addi $t0, $t0, 1` | Increment counter by 1 |
| `j count_loop` | Jump back to loop start |

---

### Extra Task — Float Sum and Subtraction

**File:** `extra_float_sum_sub.asm`

Reads two **floating-point** numbers and computes their sum and subtraction using MIPS FPU (floating-point coprocessor) registers and instructions.

**Sample Run:**
```
Enter first float number: 3.5
Enter second float number: 1.2
Sum = 4.7
Subtraction = 2.3
```

**MIPS FPU Key Instructions:**
| Instruction | Purpose |
|---|---|
| `li $v0, 6` / `syscall` | Read float (result in `$f0`) |
| `mov.s $f2, $f0` | Copy float to register |
| `add.s $f6, $f2, $f4` | Float addition |
| `sub.s $f8, $f2, $f4` | Float subtraction |
| `mov.s $f12, $f6` | Move to print register |
| `li $v0, 2` / `syscall` | Print float from `$f12` |

---

## MIPS Syscall Reference

| Code | Service | Argument | Result |
|---|---|---|---|
| 1 | Print Integer | `$a0` = integer | — |
| 2 | Print Float | `$f12` = float | — |
| 4 | Print String | `$a0` = string address | — |
| 5 | Read Integer | — | `$v0` = integer |
| 6 | Read Float | — | `$f0` = float |
| 10 | Exit | — | — |

---

## MIPS Register Reference

| Register | Name | Usage |
|---|---|---|
| `$v0` | Value 0 | Syscall code / return value |
| `$a0` | Argument 0 | Syscall argument (string address / integer) |
| `$t0–$t9` | Temporaries | General-purpose computation |
| `$f0` | Float 0 | Float syscall result |
| `$f2, $f4` | Float temps | Store float inputs |
| `$f6, $f8` | Float temps | Store float results |
| `$f12` | Float arg | Float print argument |

---

## Data Segment Layout (all programs)

Every MIPS program stores the following in the `.data` section:

| Label | Content |
|---|---|
| `full_name` | `"Abdelhady Ali Mohamed"` |
| `section` | `"Section: 2"` |
| `dept` | `"Scientific Computing"` |
| `char_A1` | `"A"` — first char of Abdelhady (ASCII 65) |
| `char_A2` | `"A"` — first char of Ali (ASCII 65) |
| `char_M` | `"M"` — first char of Mohamed (ASCII 77) |
