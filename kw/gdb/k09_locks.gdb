source kw/gdb/kw.gdb
echo \n=== K9 Spinlocks: run  kwpipe  ===\n
break release if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwpipe") && lk->name != 0 && $_streq(lk->name, "pipe")
commands
  printf "\n>> about to release lock \"%s\": locked = %d, held by cpu %d, interrupts-off depth ncli = %d\n", lk->name, lk->locked, lk->cpu - cpus, cpus[0].ncli
  printf ">> type  finish  then  p ((struct spinlock*)%p)->locked\n", lk
end
echo Type  c  then run  kwpipe .  Also try:  disassemble acquire   and find the xchg instruction.\n
