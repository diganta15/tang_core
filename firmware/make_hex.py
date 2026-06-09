import sys

with open("firmware.bin", "rb") as f:
    data = f.read()

if len(data) % 4 != 0:
    data += b'\x00' * (4 - (len(data) % 4))

with open("firmware.hex", "w") as f:
    # Tell Verilog to explicitly start loading at address 0
    f.write("@00000000\n")

with open("firmware.hex", "w") as f:
    for i in range(0, len(data), 4):
        word = data[i:i+4]
        # RISC-V is Little Endian: Byte 3 is MSB, Byte 0 is LSB
        f.write(f"{word[3]:02x}{word[2]:02x}{word[1]:02x}{word[0]:02x}\n")