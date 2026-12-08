// K2: one system call, seen from both sides
#include "types.h"
#include "user.h"

int
main(void)
{
  int pid = getpid();          // traps into the kernel: SYS_getpid
  printf(1, "kwsys: my pid is %d\n", pid);
  exit();
}
