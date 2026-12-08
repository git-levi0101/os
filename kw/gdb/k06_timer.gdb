source kw/gdb/kw.gdb
echo \n=== K6 Timer interrupt and preemption: run  kwspin  ===\n
echo Each stop = one timer tick that interrupted kwspin while it ran USER code (ring 3).\n
break trap.c:39 if tf->trapno == 32 && (tf->cs & 3) == 3 && cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwspin")
commands
  printf "\n>> timer tick %d interrupted pid %d at user eip 0x%x (ring %d)\n", ticks, cpus[0].proc->pid, tf->eip, tf->cs & 3
  printf ">> type  c : you will stop in yield(), forced by THIS tick. Then  bt  and  c  again.\n"
  tbreak yield
end
echo Type  c  then run  kwspin .\n
