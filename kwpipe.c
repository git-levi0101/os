// K9, K10: a pipe is a bounded buffer; reader sleeps when it is empty
#include "types.h"
#include "user.h"

int
main(void)
{
  int fd[2];
  char buf[16];
  pipe(fd);
  if(fork() == 0){                    // child = consumer
    close(fd[1]);
    int n;
    while((n = read(fd[0], buf, sizeof(buf))) > 0)
      printf(1, "consumer got %d bytes\n", n);
    exit();
  }
  close(fd[0]);                       // parent = producer
  for(int i = 0; i < 3; i++){
    sleep(30);                        // producer is slow, so the consumer waits
    write(fd[1], "hello", 5);
  }
  close(fd[1]);
  wait();
  exit();
}
