source kw/gdb/kw.gdb
echo \n=== K7 Virtual memory: run  kwmem  ===\n
echo kwmem prints the address of its variable; both processes print the SAME address.\n
break sys_getpid if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwmem")
commands
  printf "\n>> pid %d, page directory at 0x%x, size %d bytes\n", cpus[0].proc->pid, cpus[0].proc->pgdir, cpus[0].proc->sz
  printf ">> now type:  walk cpus[0].proc->pgdir <address printed by kwmem>\n"
end
echo Type  c  then run  kwmem .\n
