import std;
import math;
import linalg_block from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let r1s = [0, 1, 4, 5];
    for i in 0..4 {
        let r1 = r1s[i];
        for r2 in 1..5 {
            for c1 in 1..3 {
                let c2: i64 = 1;
                let rr1 = if r1 < 1 { 1 } else { r1 };
                var tl: f64[>..] = [];
                var tr: f64[>..] = [];
                var bl: f64[>..] = [];
                var br: f64[>..] = [];
                for k in 0..(rr1 * c1) { tl.push(1.0); }
                for k in 0..(rr1 * c2) { tr.push(2.0); }
                for k in 0..(r2 * c1) { bl.push(3.0); }
                for k in 0..(r2 * c2) { br.push(4.0); }
                let res = linalg_block::join_blocks(tl[..], tr[..], bl[..], br[..], r1, r2, c1, c2);
                let exp = r1 >= 1 && (r1 + r2) <= 8;
                let cols = c1 + c2;
                let post = if exp {
                    res.rc == 0 && res.rows == r1 + r2 && res.cols == cols &&
                    abs(res.data[0] - 1.0) < 1.0e-12 &&
                    abs(res.data[c1] - 2.0) < 1.0e-12 &&
                    abs(res.data[r1 * cols] - 3.0) < 1.0e-12 &&
                    abs(res.data[r1 * cols + c1] - 4.0) < 1.0e-12
                } else {
                    res.rc == 1
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
