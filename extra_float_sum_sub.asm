##############################################
# Extra Task: Float Sum and Subtraction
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

    # ── Prompt and result messages ──
    msg1:       .asciiz "Enter first float number: "
    msg2:       .asciiz "Enter second float number: "
    sumMsg:     .asciiz "\nSum = "
    subMsg:     .asciiz "\nSubtraction = "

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

    # ── Print first prompt and read first float ──
    li   $v0, 4
    la   $a0, msg1
    syscall
    li   $v0, 6             # syscall 6 = read float
    syscall
    mov.s $f2, $f0          # f2 = first float input

    # ── Print second prompt and read second float ──
    li   $v0, 4
    la   $a0, msg2
    syscall
    li   $v0, 6             # syscall 6 = read float
    syscall
    mov.s $f4, $f0          # f4 = second float input

    # ── Calculate Sum ──
    add.s $f6, $f2, $f4     # f6 = f2 + f4

    # ── Calculate Subtraction ──
    sub.s $f8, $f2, $f4     # f8 = f2 - f4

    # ── Print Sum result ──
    li   $v0, 4
    la   $a0, sumMsg
    syscall
    li   $v0, 2             # syscall 2 = print float
    mov.s $f12, $f6         # move sum to $f12 for printing
    syscall

    # ── Print Subtraction result ──
    li   $v0, 4
    la   $a0, subMsg
    syscall
    li   $v0, 2             # syscall 2 = print float
    mov.s $f12, $f8         # move result to $f12 for printing
    syscall

    # ── Exit program ──
    li   $v0, 10
    syscall
