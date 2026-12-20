namespace linalg_block_core;

import std;

fn copy_quadrant(src: const f64[:], dst: f64[:], sr: i64, sc: i64, off_r: i64, off_c: i64, total_c: i64) {
    for i in 0..sr {
        for j in 0..sc {
            dst[(off_r + i) * total_c + (off_c + j)] = src[i * sc + j];
        }
    }
}
