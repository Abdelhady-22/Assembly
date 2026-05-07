##############################################
# Task 1: Sum and Subtraction of Three Numbers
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

    # ── Prompt messages ──
    msg1:       .asciiz "Enter first number : "
    msg2:       .asciiz "Enter second number: "
    msg3:       .asciiz "Enter third number : "
    sum_msg:    .asciiz "\nSum         = "
    sub_msg:    .asciiz "\nSubtraction = "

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

    # ── Read first integer ──
    li   $v0, 4
    la   $a0, msg1
    syscall
    li   $v0, 5
    syscall
    move $t0, $v0           # t0 = first number

    # ── Read second integer ──
    li   $v0, 4
    la   $a0, msg2
    syscall
    li   $v0, 5
    syscall
    move $t1, $v0           # t1 = second number

    # ── Read third integer ──
    li   $v0, 4
    la   $a0, msg3
    syscall
    li   $v0, 5
    syscall
    move $t2, $v0           # t2 = third number

    # ── Calculate Sum ──
    add  $t3, $t0, $t1      # t3 = t0 + t1
    add  $t3, $t3, $t2      # t3 = t3 + t2  (total sum)

    # ── Calculate Subtraction ──
    sub  $t4, $t0, $t1      # t4 = t0 - t1
    sub  $t4, $t4, $t2      # t4 = t4 - t2  (total subtraction)

    # ── Print Sum result ──
    li   $v0, 4
    la   $a0, sum_msg
    syscall
    li   $v0, 1
    move $a0, $t3
    syscall

    # ── Print Subtraction result ──
    li   $v0, 4
    la   $a0, sub_msg
    syscall
    li   $v0, 1
    move $a0, $t4
    syscall

    # ── Exit program ──
    li   $v0, 10
    syscall
