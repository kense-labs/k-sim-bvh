import std;
import sim_bvh from "..";

fn main() {
    var s = sim_bvh::BvhSpec { primitive_count: 8, max_leaf_size: 2 };
    let r = sim_bvh::build_tree(s);
    assert(r.ok && r.leaf_count == 4 && r.total_nodes == 7 && r.depth == 2);

    var bad = sim_bvh::BvhSpec { primitive_count: 0, max_leaf_size: 1 };
    let e = sim_bvh::build_tree(bad);
    assert(!e.ok && e.rc == 1);
    assert(sim_bvh::bvh_diagnostic(e.rc) == "invalid_primitive_count");
    print("E2E OK");
}
