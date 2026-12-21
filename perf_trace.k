namespace perf_trace;

import std;
import .internal.perf_trace_core;

struct TraceBatch {
    ok:        bool = false,
    rc:        i64  = 0,
    events:    i64  = 0,
    total_dur: i64  = 0,
    max_dur:   i64  = 0,
}

inline fn trace_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty trace batch or inverted event timestamps";
}

inline fn emit_events(starts: const i64[:], ends: const i64[:]) -> TraceBatch {
    if starts.len == 0 || starts.len != ends.len {
        return TraceBatch { ok: false, rc: 1, .. };
    }
    var tot: i64 = 0;
    var mx:  i64 = 0;
    for i in 0..starts.len {
        if starts[i] < 0 || ends[i] < starts[i] {
            return TraceBatch { ok: false, rc: 1, .. };
        }
        let d = perf_trace_core::span_dur(starts[i], ends[i]);
        tot += d;
        if d > mx { mx = d; }
    }
    return TraceBatch { ok: true, rc: 0, events: starts.len, total_dur: tot, max_dur: mx };
}
