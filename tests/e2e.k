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
    assert(sim_bvh::bvh_diagnostic(0) == "ok");
    assert(sim_bvh::bvh_diagnostic(1) == "invalid_primitive_count");
    assert(sim_bvh::bvh_diagnostic(2) == "invalid_max_leaf_size");
    assert(sim_bvh::bvh_diagnostic(99) == "unknown_error");
    var cov_s_1 = sim_bvh::BvhSpec { primitive_count: 8, max_leaf_size: 0 };
    let cov_r_1 = sim_bvh::build_tree(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
