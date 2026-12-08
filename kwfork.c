// K3: fork, exec, wait and the process table
#include "types.h"
#include "user.h"

int
main(void)
{
  int pid = fork();
  if(pid == 0){                       // child
    char *argv[] = { "echo", "child", "ran", "echo", 0 };
    exec("echo", argv);               // replace the child's program
    printf(1, "exec failed\n");
    exit();
  }
  printf(1, "kwfork: parent %d made child %d\n", getpid(), pid);
  wait();
  printf(1, "kwfork: child finished\n");
  exit();
}
