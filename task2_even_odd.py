# ─────────────────────────────────────────────
# Task 2: Even or Odd Checker
# Name   : Abdelhady Ali Mohamed
# Section: 2  |  Scientific Computing
# Course : Computer Architecture
# ─────────────────────────────────────────────

# Read an integer from the user
num = int(input("Enter a number: "))

# Check if even or odd using modulo operator
if num % 2 == 0:
    print(f"{num} is EVEN")
else:
    print(f"{num} is ODD")
