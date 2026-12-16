/// speed: ~250 ms

#include <bits/time.h>
#include <stdbool.h>
#include <stdio.h>
#include <time.h>

#define DATA_LEN 32768

/// The syntax `*(data + i)` is so absolutely abhorrent...
/// Either way: 🫧 sort
void bubble_sort(int *data, int len) {
  bool dirty = false;
  while (1) {
    for (int i = 0; i < len - 1; i++) {
      /* 👇 cheat code 👇 */
      // if (*(data + i) > *(data + i + 1)) {
      //   int tmp = *(data + i);
      //   *(data + i) = *(data + i + 1);
      //   *(data + i + 1) = tmp;

      if (data[i] > data[i + 1]) {
        int tmp = data[i];
        data[i] = data[i + 1];
        data[i + 1] = tmp;
        dirty = true;
      }
    }
    if (!dirty)
      break;
    dirty = false;
  }
}

int main(void) {
  int n = 32768;

  int data[DATA_LEN];
  for (int i = 0; i < DATA_LEN; i++)
    data[i] = DATA_LEN - 1 - i;

  struct timespec t_start, t_end;
  clock_gettime(CLOCK_MONOTONIC, &t_start);

  bubble_sort(data, DATA_LEN);

  clock_gettime(CLOCK_MONOTONIC, &t_end);
  double ms = (t_end.tv_sec - t_start.tv_sec) * 1000.0 +
              (t_end.tv_nsec - t_start.tv_nsec) / 1e6;

  // for (int i = 0; i < DATA_LEN; i++)
  //   printf("%d ", data[i]);
  // printf("\n");
  printf("Sorted %d items in %.2f ms\n", DATA_LEN, ms);
  return 0;
}
