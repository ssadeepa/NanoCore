# build firmware for NanoCore
#
# toolchain path defaults to /opt/riscv32i/bin — override if yours is elsewhere:
# make RISCV_TOOLCHAIN_DIR=/your/path/bin

RISCV_TOOLCHAIN_DIR ?= /opt/riscv32i/bin

GCC      := $(RISCV_TOOLCHAIN_DIR)/riscv32-unknown-elf-gcc
OBJ_DUMP := $(RISCV_TOOLCHAIN_DIR)/riscv32-unknown-elf-objdump
OBJ_COPY := $(RISCV_TOOLCHAIN_DIR)/riscv32-unknown-elf-objcopy

SRC_DIR  := src
INC_DIR  := inc
MEM_SIZE := 1024

# bare-metal flags — no stdlib, no OS
CFLAGS := -mabi=ilp32 -march=rv32i -ffreestanding -nostdlib

.PHONY: all clean

all: firmware.hex dumpfile

firmware.hex: firmware.bin makehex.py
	python3 makehex.py $< $(MEM_SIZE) > $@

firmware.bin: firmware.elf
	$(OBJ_COPY) -O binary $< $@

dumpfile: firmware.elf
	$(OBJ_DUMP) -d $< > $@

firmware.elf: $(SRC_DIR)/main.o $(SRC_DIR)/start.o sections.lds
	$(GCC) $(CFLAGS) -Og -o $@ \
	    -Wl,--build-id=none,-Bstatic,-T,sections.lds,-Map,firmware.map,--strip-debug \
	    $(SRC_DIR)/start.o $(SRC_DIR)/main.o -lgcc

$(SRC_DIR)/main.o: $(SRC_DIR)/main.c
	$(GCC) -c $(CFLAGS) -Og --std=c99 -I$(INC_DIR) -o $@ $<

$(SRC_DIR)/start.o: $(SRC_DIR)/start.S
	$(GCC) -c $(CFLAGS) -o $@ $<

clean:
	rm -f $(SRC_DIR)/*.o firmware.elf firmware.bin firmware.hex firmware.map dumpfile
