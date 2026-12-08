source kw/gdb/kw.gdb
echo \n=== K10 Pipe = bounded buffer, sleep and wakeup: run  kwpipe  ===\n
break piperead if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwpipe")
commands
  printf "\n>> pid %d reads the pipe: nwrite = %d, nread = %d, so %d bytes are waiting (buffer holds %d)\n", cpus[0].proc->pid, p->nwrite, p->nread, p->nwrite - p->nread, 512
end
break sleep if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwpipe") && chan != &ticks
commands
  printf "\n>> pid %d goes to SLEEP on channel 0x%x (the pipe is empty)\n", cpus[0].proc->pid, chan
  ps
end
break pipewrite if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwpipe")
commands
  printf "\n>> pid %d writes %d bytes into the pipe; afterwards it calls wakeup(0x%x), the channel &p->nread\n", cpus[0].proc->pid, n, &p->nread
end
echo Type  c  then run  kwpipe .\n
