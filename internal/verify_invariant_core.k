namespace verify_invariant_core;

import std;

inline fn within(v: i64, lo: i64, hi: i64) -> bool {
    return v >= lo && v <= hi;
}
