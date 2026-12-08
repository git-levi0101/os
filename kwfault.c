// K8: a bad pointer causes a page fault (trap 14)
#include "types.h"
#include "user.h"

int
main(void)
{
  int *p = (int *)0x5000000;          // far above this program's memory
  printf(1, "kwfault: about to read 0x%x\n", p);
  printf(1, "value %d\n", *p);        // page fault -> kernel kills us
  exit();
}
