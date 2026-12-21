namespace perf_trace_core;

import std;

inline fn span_dur(start: i64, end: i64) -> i64 {
    return end - start;
}
