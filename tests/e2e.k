import std;
import perf_trace from "..";

fn main() {
    let st = [10, 20, 30];
    let en = [10, 25, 100];
    let r = perf_trace::emit_events(st[..], en[..]);
    assert(r.ok && r.events == 3 && r.total_dur == 75 && r.max_dur == 70);

    let inv_e = [5, 25, 100];
    let bad = perf_trace::emit_events(st[..], inv_e[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(perf_trace::trace_diagnostic(bad.rc) == "empty trace batch or inverted event timestamps");
    print("E2E OK");
}
