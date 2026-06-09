.section .init
.global _start

_start:
    /* Load the stack pointer from the linker script */
    la sp, _stack_top
    
    /* Jump directly to C code */
    call main

freeze:
    j freeze