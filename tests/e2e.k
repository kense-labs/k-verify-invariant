import std;
import verify_invariant from "..";

fn main() {
    var m = verify_invariant::Monitor { lo: 0, hi: 10, .. };
    assert(verify_invariant::observe_state(m, 5).ok);
    let bad = verify_invariant::observe_state(m, 11);
    assert(!bad.ok && bad.rc == 2 && m.first_bad_step == 2);
    // Latching: subsequent valid value still reports violation!
    let latch = verify_invariant::observe_state(m, 5);
    assert(!latch.ok && latch.rc == 2 && latch.step == 2);
    assert(verify_invariant::invariant_diagnostic(latch.rc) == "invariant_violated");
    assert(verify_invariant::invariant_diagnostic(99) == "unknown_error");
    var bad_m = verify_invariant::Monitor { lo: 10, hi: 5, .. };
    let e1 = verify_invariant::observe_state(bad_m, 7);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
