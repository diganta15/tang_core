#!/bin/bash

# Added -O2 for hardware register optimization
riscv64-unknown-elf-gcc -march=rv32i -mabi=ilp32 -O2 -nostdlib -T linker.ld start.S main.c -o firmware.elf

riscv64-unknown-elf-objcopy -O binary firmware.elf firmware.bin

python3 make_hex.py

echo "Build complete! firmware.hex is ready."