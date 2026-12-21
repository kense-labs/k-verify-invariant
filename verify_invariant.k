namespace verify_invariant;

import std;
import .internal.verify_invariant_core;

struct Monitor {
    lo:             i64  = 0,
    hi:             i64  = 100,
    steps:          i64  = 0,
    violated:       bool = false,
    first_bad_step: i64  = -1,
}

struct ObserveOut {
    ok:   bool = false,
    rc:   i64  = 0,
    step: i64  = 0,
}

inline fn invariant_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_invariant_bounds"; }
    if rc == 2 { return "invariant_violated"; }
    return "unknown_error";
}

inline fn observe_state(mon: Monitor&, val: i64) -> ObserveOut {
    if mon.lo > mon.hi || mon.steps < 0 {
        return ObserveOut { ok: false, rc: 1, step: mon.steps };
    }
    mon.steps += 1;
    if mon.violated {
        return ObserveOut { ok: false, rc: 2, step: mon.first_bad_step };
    }
    if !verify_invariant_core::within(val, mon.lo, mon.hi) {
        mon.violated = true;
        mon.first_bad_step = mon.steps;
        return ObserveOut { ok: false, rc: 2, step: mon.steps };
    }
    return ObserveOut { ok: true, rc: 0, step: mon.steps };
}
