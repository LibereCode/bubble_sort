//! speed: (--release) ~230 ms | (cargo flags) ~755 ms | (debug) ~16500 ms

use std::time::Instant;

/// Loop over the buffer, comparing adjecant items, moving if unordered.
/// Loop until does one complete "clean" loop.
fn bubble_sort(data: &mut [i32]) {
    let len = data.len();
    let mut dirty = false;
    loop {
        for i in 0..(len - 1) {
            if data[i] > data[i + 1] {
                data.swap(i, i + 1); // <- WARN really slow, but fixed with `--release` flag

                // let tmp = data[i];      // complains about "manual swap"
                // data[i] = data[i + 1];
                // data[i + 1] = tmp;

                dirty = true;
            }
        }
        if !dirty {
            break;
        }
        dirty = false;
    }
}

const DATA_LEN: i32 = 32_768; // i32::from(i16::MAX)

fn main() {
    // let mut argv = args();
    // let _ = argv.next();
    // let data_len = argv.next().expect("Type data length as arg 1");
    // let n: i32 = data_len.parse().expect("Write a valid i32.");

    let n: i32 = DATA_LEN;
    // worst case for bubble sort (reversed order)
    let mut data: Vec<i32> = (0..n).rev().collect();

    let start = Instant::now();
    bubble_sort(&mut data); // replace with your sorting function
    let elapsed = start.elapsed();

    println!("Sorted {n} items in {elapsed:?}");
}
