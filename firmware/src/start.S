// reset vector — lands at 0x0 on power-up
// just set the stack pointer and jump to main.
// if main ever returns, ebreak will halt the processor.

.equ MEM_SIZE, 0x400   // 1 KB, so sp starts at the top

    .section .text
    .globl start

start:
    li   sp, MEM_SIZE   // stack grows downward from here
    call main
    ebreak              // shouldn't get here
