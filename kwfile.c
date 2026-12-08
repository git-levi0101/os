// K11: file descriptor -> inode -> disk blocks
#include "types.h"
#include "user.h"
#include "fcntl.h"
#include "stat.h"

int
main(void)
{
  char line[] = "operating systems are fun\n";   // 26 bytes
  int fd = open("notes", O_CREATE | O_RDWR);
  for(int i = 0; i < 40; i++)                    // 1040 bytes: crosses a 512-byte block
    write(fd, line, sizeof(line) - 1);
  struct stat st;
  fstat(fd, &st);
  printf(1, "fd %d -> inode %d, size %d bytes, links %d\n", fd, st.ino, st.size, st.nlink);
  close(fd);
  exit();
}
