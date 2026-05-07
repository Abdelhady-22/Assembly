##############################################
# Task 2: Even or Odd Checker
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
    msg_enter:  .asciiz "Enter a number: "
    even_msg:   .asciiz "\nThe number is EVEN"
    odd_msg:    .asciiz "\nThe number is ODD"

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

    # ── Read integer from user ──
    li   $v0, 4
    la   $a0, msg_enter
    syscall
    li   $v0, 5
    syscall
    move $t0, $v0           # t0 = input number

    # ── Check Even or Odd using bitwise AND ──
    # If LSB (bit 0) == 0  -> even
    # If LSB (bit 0) == 1  -> odd
    andi $t1, $t0, 1        # t1 = t0 AND 1  (isolate LSB)
    beq  $t1, $zero, even_label   # if t1 == 0 -> even

odd_label:
    # ── Number is ODD ──
    li   $v0, 4
    la   $a0, odd_msg
    syscall
    j    end

even_label:
    # ── Number is EVEN ──
    li   $v0, 4
    la   $a0, even_msg
    syscall

end:
    # ── Exit program ──
    li   $v0, 10
    syscall
