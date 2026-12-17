""" "Speed": 44500 ms 🥶"""

import time

DATA_LEN: int = 32_768
"""Length of data list."""


def bubble_sort(data: list[int]) -> None:
    """Will sort the list `data` with the shitty ass algorithm *bubble-sort*."""
    length: int = len(data)
    dirty: bool = False

    while True:
        for i in range(length - 1):
            if data[i] > data[i + 1]:
                data[i], data[i + 1] = data[i + 1], data[i]
                dirty = True

        if not dirty:
            break

        dirty = False


def main() -> None:
    n: int = DATA_LEN
    data: list[int] = list(range(DATA_LEN).__reversed__())
    """Reversed: worst case scenario for *bubble-sort*"""

    start = time.perf_counter()
    bubble_sort(data)
    elapsed_ms = (time.perf_counter() - start) * 1000.0

    # print(data)
    print(f"Sorted {DATA_LEN} items in {elapsed_ms:.2f} ms")
