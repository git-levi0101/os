source kw/gdb/kw.gdb
echo \n=== K2 System call and dual mode: run  kwsys  in the xv6 terminal ===\n
break syscall if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwsys") && cpus[0].proc->tf->eax == 11
commands
  printf "\n>> %s (pid %d) asked for system call number %d (SYS_getpid = 11)\n", cpus[0].proc->name, cpus[0].proc->pid, cpus[0].proc->tf->eax
  printf ">> it was running in ring %d (user mode); the CPU is now in ring %d (kernel mode)\n", cpus[0].proc->tf->cs & 3, $cs & 3
  printf ">> how we got here:\n"
  bt
  printf ">> now type  finish  then  p cpus[0].proc->tf->eax   (the kernel puts the return value, the pid, in eax)\n"
end
echo Type  c  then run  kwsys  in the xv6 window.\n
