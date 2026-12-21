namespace sim_bvh_core;

import std;

inline fn ceil_log2(n: i64) -> i64 {
    var v: i64 = 1;
    var d: i64 = 0;
    while v < n {
        v *= 2;
        d += 1;
    }
    return d;
}
