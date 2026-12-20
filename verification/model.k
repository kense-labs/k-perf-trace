import std;
import perf_trace from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let s0s = [-1, 0, 10];
    let e0s = [0, 5, 10, 25];
    for si in 0..3 {
        for ei in 0..4 {
            let s0 = s0s[si];
            let e0 = e0s[ei];
            let st = [s0, 20];
            let en = [e0, 50];
            let exp = s0 >= 0 && e0 >= s0;
            let d0 = e0 - s0;
            let r = perf_trace::emit_events(st[..], en[..]);
            let post = if exp { r.rc == 0 && r.total_dur == d0 + 30 && r.max_dur == max(d0, 30) } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
