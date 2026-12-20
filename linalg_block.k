namespace linalg_block;

import std;
import .internal.linalg_block_core;

struct BlockMatrix {
    ok:   bool    = false,
    rc:   i64     = 0,
    rows: i64     = 0,
    cols: i64     = 0,
    data: f64[64] = [0.0; 64],
}

fn block_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid block dimensions"; }
    return "block buffer size mismatch";
}

fn join_blocks(tl: const f64[:], tr: const f64[:], bl: const f64[:], br: const f64[:], r1: i64, r2: i64, c1: i64, c2: i64) -> BlockMatrix {
    if r1 < 1 || r2 < 1 || c1 < 1 || c2 < 1 || (r1 + r2) > 8 || (c1 + c2) > 8 {
        return BlockMatrix { ok: false, rc: 1, .. };
    }
    if tl.len != r1 * c1 || tr.len != r1 * c2 || bl.len != r2 * c1 || br.len != r2 * c2 {
        return BlockMatrix { ok: false, rc: 2, .. };
    }
    let rows = r1 + r2;
    let cols = c1 + c2;
    var out = BlockMatrix { ok: true, rc: 0, rows: rows, cols: cols, .. };
    linalg_block_core::copy_quadrant(tl, out.data[..], r1, c1, 0, 0, cols);
    linalg_block_core::copy_quadrant(tr, out.data[..], r1, c2, 0, c1, cols);
    linalg_block_core::copy_quadrant(bl, out.data[..], r2, c1, r1, 0, cols);
    linalg_block_core::copy_quadrant(br, out.data[..], r2, c2, r1, c1, cols);
    return out;
}
