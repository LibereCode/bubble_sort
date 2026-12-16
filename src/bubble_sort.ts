/// speed: (bun) ~1880 ms | (node) ~4350 ms

function ts_bubble_sort(data: number[]) {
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

const ts_n: number = 32_768;
const ts_data: number[] = Array.from({ length: ts_n }, (_, i) => ts_n - 1 - i);

const ts_start = performance.now();
ts_bubble_sort(ts_data); // replace with your sorting function
const ts_elapsedMs = performance.now() - ts_start;

console.log(`Sorted ${ts_n} items in ${ts_elapsedMs.toFixed(3)} ms`);
