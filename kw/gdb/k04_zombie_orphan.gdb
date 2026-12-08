source kw/gdb/kw.gdb
echo \n=== K4 Zombie and orphan: run  kwzombie , then  kwzombie orphan  ===\n
break exit if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwzombie")
commands
  printf "\n>> pid %d is exiting; its parent is pid %d\n", cpus[0].proc->pid, cpus[0].proc->parent->pid
  ps
end
break wait if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwzombie")
commands
  printf "\n>> parent pid %d finally calls wait(). Look for the ZOMBIE:\n", cpus[0].proc->pid
  ps
end
echo Type  c  then run the program.\n
