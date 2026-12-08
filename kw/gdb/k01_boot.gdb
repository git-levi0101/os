source kw/gdb/kw.gdb
echo \n=== K1 Boot: from the first instruction to the kernel's main() ===\n
echo Stops: (1) 0x7c00 boot sector, 16-bit real mode  (2) start32, now in 32-bit protected mode\n
echo        (3) bootmain(), C code that loads the kernel from disk  (4) the kernel's main()\n
echo At each stop try:  info registers cs eip cr0   and   bt\n
add-symbol-file bootblock.o 0x7c00
break *0x7c00
break start32
break bootmain
break main
echo Type  c  to power on.\n
