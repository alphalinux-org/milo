OUTPUT_FORMAT("ecoff-littlealpha")
ENTRY(__dispatch)
SECTIONS
{
  .text  0x00000000 : {
    *(.text)
  }
  .data  . : {
    *(.data)
  }
  .lita  . : {
    *(.lita)
  }
  .bss  . : {
    *(.bss)
    *(COMMON)
  }
   _END = .;
   _end = .;
   _edata = .;
}
