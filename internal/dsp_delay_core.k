namespace dsp_delay_core;

import std;

fn read_idx(write_pos: i64, delay: i64, cap: i64) -> i64 {
    return (write_pos - delay + cap) % cap;
}
