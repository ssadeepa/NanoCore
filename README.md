# NanoCore

# NanoCore — 32-bit RISC-V System-on-Chip in Verilog

Designed and implemented a 32-bit RISC-V (RV32I) System-on-Chip in synthesisable Verilog, integrating the FemtoRV32 Quark processor core with a combinational memory-mapped bus fabric, a GPIO controller, and a UART transmitter operating at 115200 baud. Developed bare-metal C firmware compiled with a cross-toolchain targeting a 1 KB flat memory model, including a handwritten assembly reset vector and linker script. Verified system behaviour through RTL simulation with waveform analysis in GTKWave.

---

## Features

- **32-bit RISC-V RV32I** processor core (FemtoRV32 Quark)
- **Memory-mapped peripheral bus** with a combinational address decoder
- **GPIO peripheral** — drives LEDs via a 32-bit CSR register
- **UART TX peripheral** — 115200 baud serial output, 8N1 framing
- **1 KB on-chip SRAM** initialised from a `.hex` firmware image
- **Bare-metal C firmware** compiled with `riscv32-unknown-elf-gcc` 
- **Verilog simulation** testbench with VCD waveform output
- Clean **register-map header files** generated with [Corsair](https://github.com/esynr3z/corsair) for firmware/hardware co-design

---

## Repository Structure

```
NanoCore/
├── src/                        # RTL source (Verilog)
│   ├── top.v                   # Top-level SoC integration
│   ├── femtorv32_quark.v       # RISC-V processor core
│   ├── Memory.v                # Single-port SRAM (1 KB)
│   ├── device_select.v         # Address decoder / bus fabric
│   ├── gpio_ip.v               # GPIO peripheral (Corsair-generated)
│   ├── uart_ip.v               # UART IP wrapper
│   ├── regs_uart.v             # UART register block (Corsair-generated)
│   └── uart_tx.v               # UART TX datapath (8N1 framing)
├── firmware/
│   ├── inc/
│   │   ├── gpio_regs.h         # GPIO register map (Corsair-generated)
│   │   └── uart_regs.h         # UART register map (Corsair-generated)
│   ├── src/
│   │   ├── main.c              # Application firmware
│   │   └── start.S             # Reset vector & stack initialisation
│   ├── sections.lds            # Linker script (1 KB flat memory)
│   ├── makehex.py              # ELF → Verilog hex converter
│   └── Makefile                # Firmware build system
├── sim/
│   └── tb_processor.v          # Simulation testbench
└── README.md
```
