source kw/gdb/kw.gdb
echo \n=== K11 File descriptor -> inode -> disk blocks: run  kwfile  ===\n
dprintf bmap,">> inode %d needs a NEW disk block for byte range %d-%d of the file\n", ip->inum, bn*512, bn*512+511
condition $bpnum cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwfile") && ip->type == 2 && bn < 12 && ip->addrs[bn] == 0
break filestat if cpus[0].proc != 0 && $_streq(cpus[0].proc->name, "kwfile")
commands
  printf "\n>> fstat on inode %d: type %d, size %d bytes, links %d\n", f->ip->inum, f->ip->type, f->ip->size, f->ip->nlink
  printf ">> disk blocks used (addrs[0..3]): %d %d %d %d\n", f->ip->addrs[0], f->ip->addrs[1], f->ip->addrs[2], f->ip->addrs[3]
  printf ">> the process's fd 3 points to inode %d\n", cpus[0].proc->ofile[3]->ip->inum
end
echo Type  c  then run  kwfile .  (Run it twice: what changes?)\n
