source kw/gdb/kw.gdb
echo \n=== K5 Scheduler and context switch: run  kwspin  ===\n
echo Step 1: type  c , run  kwspin  in xv6, wait 2 seconds, then press Ctrl-C here.\n
echo Step 2: type  ps   (how many kwspin processes? which one is RUNNING?)\n
echo Step 3: type  enable 1  then  c : every line is one context switch. GDB stops by itself after 12.\n
echo Step 4: type  enable 2  then  c : you stop inside swtch(). Try  bt  and  info registers esp eip\n
echo         bt shows the scheduler's side first; type  c  and  bt  again for the process's side (sched <- yield <- trap).\n
# Step 3 stops by itself: Ctrl-C during a flood of printed lines often doesn't stop GDB (tested 2026-12-05).
set $kw_n = 0
break switchuvm if $_streq(p->name, "kwspin")
commands
  silent
  printf ">> switch to pid %d (%s)\n", p->pid, p->name
  set $kw_n = $kw_n + 1
  if $kw_n < 12
    continue
  end
  printf ">> that was 12 switches. For 12 more:  set $kw_n = 0   enable 1   c\n"
  disable 1
end
disable 1
break swtch if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwspin")
disable 2
