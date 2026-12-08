source kw/gdb/kw.gdb
echo \n=== K3 PCB, fork, exec: run  kwfork  ===\n
break fork if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwfork")
commands
  printf "\n>> fork() called by pid %d. Process table BEFORE:\n", cpus[0].proc->pid
  ps
  printf ">> type  finish  to see the child's pid returned to the parent, then  ps\n"
end
break exec if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwfork")
commands
  printf "\n>> pid %d calls exec(\"%s\"): its code will be replaced\n", cpus[0].proc->pid, path
  ps
end
break wait if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwfork")
commands
  printf "\n>> parent pid %d waits for its child\n", cpus[0].proc->pid
  ps
end
echo Type  c  then run  kwfork .\n
