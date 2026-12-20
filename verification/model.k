import std;
import sim_bvh from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pcs: i64[4] = [0, 1, 8, 16];
    let lfs: i64[2] = [0, 2];
    for pi in 0..4 {
        for li in 0..2 {
            let pc = pcs[pi];
            let lf = lfs[li];
            var s = sim_bvh::BvhSpec { primitive_count: pc, max_leaf_size: lf };
            let res = sim_bvh::build_tree(s);
            let exp = (pc > 0) && (lf > 0);
            let post = if exp {
                res.rc == 0 && res.total_nodes == 2 * res.leaf_count - 1 && res.leaf_count >= 1
            } else {
                res.rc > 0 && res.total_nodes == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
