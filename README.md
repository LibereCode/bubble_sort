# bubble sort comparison

Some dude on the youtube-comment-section claimed that ts/js bubble-sort were
faster than one written in c/c++.
He was/is wrong.

## Tests

I include a timer within the script,
so stuff like build-system will not bloat the time.

## Stats

$ Data length == `i16::MAX` == 2^15 == 32768 $

| lang                    | time (ms)   |
| :---------------------- | :---------- |
| 🔧 c                   | 670 ms      |
| 🔧 c -O3 `*(data + i)` | 0.2 ms [^1] |
| 🔧 c -O3 `data[i]`     | 254 ms      |
| 🦀 rust (debug)        | 16500 ms    |
| 🦀 rust cargo flags    | 755 ms      |
| 🦀 rust --release      | 230 ms      |
| 🟨 js 🥯 bun          | 1850 ms     |
| 🟨 js 🟢 node         | 4380 ms     |
| 🔷 ts 🥯 bun          | 1880 ms     |
| 🔷 ts 🟢 node         | 4379 ms     |
| 🐍 python uv           | 44131 ms    |
| 🐍 python              | 44500 ms    |
| 🌚 lua                 | 10930 ms    |

Why is the rust without `--release` flag so god damn slow?

## LICENSE

Copyleft (🄯) 2026 LibereCode. All Rights Reserved.
Licensed under the **EUPL-1.2**. See [the LICENSE](./LICENSE) for details.

[^1]: Not actually that fast, just optimize away the entire sort.
