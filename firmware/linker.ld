OUTPUT_ARCH( "riscv" )
ENTRY( _start )

MEMORY {
  ram (rwx) : ORIGIN = 0x00000000, LENGTH = 32K
}

SECTIONS {
  .text : {
    *(.init)
    *(.text*)
    *(.rodata*)
  } > ram

  .data : {
    *(.data*)
    *(.sdata*)
  } > ram

  .bss : {
    *(.bss*)
    *(.sbss*)
  } > ram

  /* Set stack pointer to the absolute top of the 32KB RAM (0x8000) */
  PROVIDE(_stack_top = ORIGIN(ram) + LENGTH(ram));
}