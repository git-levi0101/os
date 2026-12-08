// K4: zombie and orphan
#include "types.h"
#include "user.h"

int
main(int argc, char *argv[])
{
  int pid = fork();
  if(pid == 0){
    if(argc > 1){                     // "kwzombie orphan": child outlives parent
      sleep(100);
      printf(1, "orphan child %d still running\n", getpid());
    }
    exit();                           // default: child exits at once -> zombie
  }
  if(argc > 1)
    exit();                           // parent leaves first -> orphan
  sleep(300);                         // parent sleeps; child stays a zombie
  wait();
  printf(1, "kwzombie: child %d reaped\n", pid);
  exit();
}
