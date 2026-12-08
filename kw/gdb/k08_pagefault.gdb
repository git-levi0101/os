source kw/gdb/kw.gdb
echo \n=== K8 Page fault: run  kwfault  ===\n
break trap.c:39 if tf->trapno == 14 && cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwfault")
commands
  printf "\n>> PAGE FAULT (trap 14) in pid %d (%s)\n", cpus[0].proc->pid, cpus[0].proc->name
  printf ">> faulting instruction eip 0x%x, ring %d, error code %d\n", tf->eip, tf->cs & 3, tf->err
  printf ">> process size is %d bytes; try:  walk cpus[0].proc->pgdir 0x5000000\n", cpus[0].proc->sz
end
echo Type  c  then run  kwfault .\n
