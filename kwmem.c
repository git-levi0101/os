// K7: same virtual address, different physical page
#include "types.h"
#include "user.h"

int shared = 100;                     // global: lives in the data segment

int
main(void)
{
  int pid = fork();
  if(pid == 0)
    shared = 200;                     // child changes ITS copy
  else
    sleep(50);                        // let the child go first
  printf(1, "pid %d: &shared = 0x%x, shared = %d\n", getpid(), &shared, shared);
  getpid();                           // GDB stops here (sys_getpid)
  if(pid != 0)
    wait();
  exit();
}
