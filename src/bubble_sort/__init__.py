""" "Speed": 44500 ms 🥶"""

import time


def bubble_sort(data: list[int]):
    len: int = data.__len__()
    dirty: bool = False
    while True:
        for i in range(len - 1):
            if data[i] > data[i + 1]:
                data[i], data[i + 1] = data[i + 1], data[i]
                dirty = True

        if not dirty:
            break

        dirty = False


DATA_LEN: int = 32_768


def main() -> None:
    n: int = DATA_LEN
    data: list[int] = list(range(DATA_LEN).__reversed__())

    start = time.perf_counter()
    bubble_sort(data)
    elapsed_ms = (time.perf_counter() - start) * 1000.0
    print(f"Sorted {DATA_LEN} items in {elapsed_ms:.2f} ms")
    print(data)
