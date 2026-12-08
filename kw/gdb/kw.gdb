# KernelWatch helper commands for xv6-public (loaded by every kNN.gdb)
set pagination off
# The kernel is 32-bit code. Setting this before creating breakpoints lets GDB
# place them after each function's prologue, so arguments like tf are readable.
set architecture i386
set confirm off
set print pretty on

# $_streq(...) is used in breakpoint conditions so we only stop for OUR program.
# cpus[0].proc is the process running now (the labs use CPUS=1).

define ps
  printf "  --- process table ---\n"
  set $i = 0
  while $i < 64
    set $p = &ptable.proc[$i]
    if $p->state != UNUSED
      printf "  pid %2d  ", $p->pid
      output $p->state
      printf "\t%s\n", $p->name
    end
    set $i = $i + 1
  end
end
document ps
Print every used slot of xv6's process table: pid, state, name (like Ctrl-P).
end

define cur
  if cpus[0].proc == 0
    printf "  no process: the CPU is in the scheduler\n"
  else
    printf "  running: pid %d (%s)\n", cpus[0].proc->pid, cpus[0].proc->name
  end
end
document cur
Show the process the CPU is running right now.
end

define walk
  # walk <pgdir> <virtual address>
  set $va = (uint)($arg1)
  set $pde = ((uint*)($arg0))[$va >> 22]
  if ($pde & 1) == 0
    printf "  va 0x%08x: not mapped (no page table)\n", $va
  else
    set $pt = (uint*)(($pde & 0xFFFFF000) + 0x80000000)
    set $pte = $pt[($va >> 12) & 0x3FF]
    if ($pte & 1) == 0
      printf "  va 0x%08x: not mapped (PTE not present)\n", $va
    else
      printf "  va 0x%08x -> pa 0x%08x   P=%d W=%d U=%d\n", $va, ($pte & 0xFFFFF000) | ($va & 0xFFF), $pte & 1, ($pte >> 1) & 1, ($pte >> 2) & 1
    end
  end
end
document walk
walk <pgdir> <va>: translate a user virtual address with the process's page table.
Example: walk cpus[0].proc->pgdir 0x1000
end

# xv6's .gdbinit treats user mode as CS == 35, but xv6-public's user code
# segment is (SEG_UCODE<<3)|3 = 0x1b. Without this fix, stopping in user code
# switches GDB to 16-bit mode and shows garbage instructions.
define hook-stop
  if $cs == 8 || $cs == 0x1b
    if $lastcs != 8 && $lastcs != 0x1b
      set architecture i386
    end
    x/i $pc
  else
    if $lastcs == -1 || $lastcs == 8 || $lastcs == 0x1b
      set architecture i8086
    end
    printf "[%4x:%4x] ", $cs, $eip
    x/i $cs*16+$eip
  end
  set $lastcs = $cs
end
