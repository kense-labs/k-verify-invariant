import std;
import verify_invariant from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for v_prev in 0..2 {
        for hi in 0..3 {
            for val in -1..4 {
                var m = verify_invariant::Monitor { lo: 0, hi: hi, steps: 1, violated: v_prev == 1, first_bad_step: if v_prev == 1 { 1 } else { -1 } };
                let exp = v_prev == 0 && val >= 0 && val <= hi;
                let r = verify_invariant::observe_state(m, val);
                let post = if exp {
                    r.rc == 0 && !m.violated && m.steps == 2
                } else {
                    r.rc == 2 && m.violated && m.first_bad_step == (if v_prev == 1 { 1 } else { 2 })
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
