namespace sim_bvh;

import std;
import .internal.sim_bvh_core;

struct BvhSpec {
    primitive_count: i64 = 8,
    max_leaf_size:   i64 = 1,
}

struct BvhStats {
    ok:          bool = false,
    rc:          i64  = 0,
    leaf_count:  i64  = 0,
    total_nodes: i64  = 0,
    depth:       i64  = 0,
}

inline fn bvh_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_primitive_count"; }
    if rc == 2 { return "invalid_max_leaf_size"; }
    return "unknown_error";
}

inline fn build_tree(req: BvhSpec&) -> BvhStats {
    if req.primitive_count <= 0 || req.primitive_count > 1024 {
        return BvhStats { ok: false, rc: 1, .. };
    }
    if req.max_leaf_size <= 0 || req.max_leaf_size > 16 {
        return BvhStats { ok: false, rc: 2, .. };
    }
    let leaves = (req.primitive_count + req.max_leaf_size - 1) / req.max_leaf_size;
    return BvhStats {
        ok:          true,
        rc:          0,
        leaf_count:  leaves,
        total_nodes: 2 * leaves - 1,
        depth:       sim_bvh_core::ceil_log2(leaves),
    };
}
