namespace linalg_block_core;

import std;

inline fn copy_quadrant(src: const f64[:], dst: f64[64]&, sr: i64, sc: i64, off_r: i64, off_c: i64, total_c: i64) {
    for i in 0..sr {
        let dr = (off_r + i) * total_c + off_c;
        let sr_off = i * sc;
        for j in 0..sc {
            let si = sr_off + j;
            dst[(dr + j) & 63] = if si >= 0 && si < src.len { src[si] } else { 0.0 };
        }
    }
}
