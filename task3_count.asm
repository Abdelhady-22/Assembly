##############################################
# Task 3: Count from 1 to 50
# Name   : Abdelhady Ali Mohamed
# Section: 2
# Dept   : Scientific Computing
# Course : Computer Architecture
##############################################

.data
    # ── Store student info in memory ──
    full_name:  .asciiz "Abdelhady Ali Mohamed"
    section:    .asciiz "Section: 2"
    dept:       .asciiz "Scientific Computing"

    # ── First character of each name part ──
    char_A1:    .asciiz "A"       # Abdelhady -> ASCII 65
    char_A2:    .asciiz "A"       # Ali       -> ASCII 65
    char_M:     .asciiz "M"       # Mohamed   -> ASCII 77
    sep:        .asciiz " : "
    newline:    .asciiz "\n"
    ascii_hdr:  .asciiz "\n--- Name Initials ---\n"

    # ── Header message ──
    header_msg: .asciiz "\nCounting from 1 to 50:\n"

.text
.globl main

main:
    # ── Display name initials and ASCII values ──
    li   $v0, 4
    la   $a0, ascii_hdr
    syscall

    # Print  A : 65  (Abdelhady)
    li   $v0, 4
    la   $a0, char_A1
    syscall
    li   $v0, 4
    la   $a0, sep
    syscall
    li   $v0, 1
    li   $a0, 65
    syscall
    li   $v0, 4
    la   $a0, newline
    syscall

    # Print  A : 65  (Ali)
    li   $v0, 4
    la   $a0, char_A2
    syscall
    li   $v0, 4
    la   $a0, sep
    syscall
    li   $v0, 1
    li   $a0, 65
    syscall
    li   $v0, 4
    la   $a0, newline
    syscall

    # Print  M : 77  (Mohamed)
    li   $v0, 4
    la   $a0, char_M
    syscall
    li   $v0, 4
    la   $a0, sep
    syscall
    li   $v0, 1
    li   $a0, 77
    syscall
    li   $v0, 4
    la   $a0, newline
    syscall

    # ── Print header ──
    li   $v0, 4
    la   $a0, header_msg
    syscall

    # ── Initialize loop registers ──
    li   $t0, 1             # t0 = counter (starts at 1)
    li   $t1, 51            # t1 = limit   (loop stops at 51)

count_loop:
    # ── Check loop exit condition ──
    beq  $t0, $t1, end      # if t0 == 51 -> exit loop

    # ── Print current counter value ──
    li   $v0, 1
    move $a0, $t0
    syscall

    # ── Print newline after each number ──
    li   $v0, 4
    la   $a0, newline
    syscall

    # ── Increment counter by 1 ──
    addi $t0, $t0, 1        # t0 = t0 + 1

    # ── Jump back to loop start ──
    j    count_loop

end:
    # ── Exit program ──
    li   $v0, 10
    syscall
