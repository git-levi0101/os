// K5, K6: three CPU-bound children share one CPU
#include "types.h"
#include "user.h"

int
main(void)
{
  for(int i = 0; i < 3; i++){
    if(fork() == 0){
      volatile int x = 0;
      for(int j = 0; j < 1000000000; j++) // busy loop (several seconds): never sleeps
        x++;
      printf(1, "child %d done\n", getpid());
      exit();
    }
  }
  for(int i = 0; i < 3; i++)
    wait();
  exit();
}
