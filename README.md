# bubble sort comparison

<!-- rumdl-disable MD013 -->

Some dude on the youtube-comment-section claimed that ts/js bubble-sort were
faster than one written in c/c++.
He was/is wrong.

## Tests

I include a timer within the script,
so stuff like build-system will not bloat the time.

## Stats

$ Data length == `i16::MAX` == 2^15 == 0x8000 == 32768 $

| lang                 | cli cmd                         | time (ms) old | time (ms)[^1] | vs c  |
| :------------------- | :------------------------------ | :------------ | ------------- | ----- |
| ⚡ zig (fast)       | `zig build run -Doptimize=fast` | _N/A_         | 147 ms        | 0.886 |
| ⚡ zig (dev)        | `zig build run`                 | _N/A_         | 2820 ms       |       |
| 🔧 c `*(data+i)`    | `make run`                      | 0.2 ms [^2]   | 166 ms        | 1.000 |
| 🔧 c `data[i]`      | `make run`[^3]                  | 254 ms        | 170 ms        |       |
| 🔧 c -O0            | `make slow`                     | 670 ms        | 890 ms        |       |
| 🦀 rust release     | `cargo run --release`           | 230 ms        | 195 ms        | 1.175 |
| 🦀 rust cargo flags | `cargo run`                     | 755 ms        | 205 ms        |       |
| 🦀 rust (dev)       | `cargo run`[^4]                 | 16500 ms      | 3230 ms       |       |
| 🐹 go               | `go run ./src/`                 | _N/A_         | 263 ms        | 1.584 |
| 🔷 ts 🥯 bun       | `bun run src/bubble_sort.ts`    | 1880 ms [^5]  | 2900 ms       | 17.50 |
| 🟨 js 🥯 bun       | `bun run src/bubble_sort.js`    | 1850 ms [^5]  | 3040 ms       | 18.31 |
| 🔷 ts 🟢 node      | `node src/bubble_sort.ts`       | 4379 ms       | 3900 ms       | 23.49 |
| 🟨 js 🟢 node      | `node src/bubble_sort.js`       | 4380 ms       | 4250 ms       | 25.60 |
| 🌚 lua              | `lua src/bubble_sort.lua`       | 10930 ms      | 8040 ms       | 48.43 |
| 🐍 python uv        | `uv run bubble_sort`            | 44131 ms      | 36000 ms      | 217.9 |
| 🐍 python           | `python -m src.bubble_sort`     | 44500 ms      | 36900 ms      | 222.3 |

## LICENSE

Copyleft (🄯) 2026 LibereCode. All Rights Reserved.
Licensed under the **EUPL-1.2**. See [the LICENSE](./LICENSE) for details.

## Feet

[^1]: Old version used a worse algorithm, but didn't print each (while-loop) iteration.

[^2]: Not actually that fast, just optimize away the entire sort.

[^3]: Need to edit <./src/bubble_sort.c>

[^4]: README.md#stats Need to edit <./Cargo.toml>

[^5]: Bun maybe cheated a little before?
