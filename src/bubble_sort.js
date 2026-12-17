/// speed: (bun) ~1850 ms | (node) ~4380 ms

/// Will sort the list `data` with the shitty ass algorithm *bubble-sort*.
function bubble_sort(data) {
    const len = data.length;
    var dirty = false;
    while (true) {
        for (let i = 0; i < (len - 1); i++) {
            if (data[i] > data[i + 1]) {
                [data[i], data[i + 1]] = [data[i + 1], data[i]];
                dirty = true;
            }
        }
        if (!dirty) {
            break;
        }
        dirty = false;
    }
}

const n = 32_768;
const data = Array.from({ length: n }, (_, i) => n - 1 - i);

const start = performance.now();
bubble_sort(data); // replace with your sorting function
const elapsedMs = performance.now() - start;

console.log(`Sorted ${n} items in ${elapsedMs.toFixed(3)} ms`);
