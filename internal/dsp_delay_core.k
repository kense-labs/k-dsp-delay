namespace dsp_delay_core;

import std;

inline fn read_idx(write_pos: i64, delay: i64, cap: i64) -> i64 {
    let d = write_pos - delay; return if d < 0 { d + cap } else { d };
}
