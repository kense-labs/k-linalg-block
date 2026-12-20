import std;
import math;
import linalg_block from "..";

fn main() {
    let tl = [1.0, 2.0];
    let tr = [3.0];
    let bl = [4.0, 5.0];
    let br = [6.0];
    let m = linalg_block::join_blocks(tl[..], tr[..], bl[..], br[..], 1, 1, 2, 1);
    assert(m.ok && m.rows == 2 && m.cols == 3 && abs(m.data[2] - 3.0) < 1.0e-12 && abs(m.data[5] - 6.0) < 1.0e-12);

    let bad = linalg_block::join_blocks(tl[..], tr[..], bl[..], br[..], 0, 1, 2, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(linalg_block::block_diagnostic(bad.rc) == "invalid block dimensions");

    let m2 = linalg_block::join_blocks(tr[..], tr[..], br[..], br[..], 1, 1, 1, 1);
    assert(m2.ok && m2.rows == 2 && m2.cols == 2 && abs(m2.data[0] - 3.0) < 1.0e-12);

    let bad_len = linalg_block::join_blocks(tl[..], tr[..], bl[..], br[..], 1, 1, 1, 1);
    assert(!bad_len.ok && bad_len.rc == 2);
    assert(linalg_block::block_diagnostic(0) == "ok");
    assert(linalg_block::block_diagnostic(2) == "block buffer size mismatch");
    print("E2E OK");
}
