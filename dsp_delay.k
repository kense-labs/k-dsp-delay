namespace dsp_delay;

import std;
import .internal.dsp_delay_core;

struct DelayLine {
    cap:       i64    = 8,
    write_pos: i64    = 0,
    buf:       i64[8] = [0; 8],
}

struct DelayOut {
    ok:             bool = false,
    rc:             i64  = 0,
    delayed_sample: i64  = 0,
    next_write_pos: i64  = 0,
}

fn delay_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "delay_out_of_buffer_bounds"; }
    if rc == 2 { return "unstable_feedback_gain"; }
    return "unknown_error";
}

fn delay_signal(dl: DelayLine&, input: i64, delay_samples: i64, feedback_milli: i64) -> DelayOut {
    if dl.cap <= 0 || dl.cap > 8 || delay_samples < 0 || delay_samples >= dl.cap {
        return DelayOut { ok: false, rc: 1, .. };
    }
    if abs(feedback_milli) >= 1000 {
        return DelayOut { ok: false, rc: 2, .. };
    }
    let ridx = dsp_delay_core::read_idx(dl.write_pos, delay_samples, dl.cap);
    let out = if delay_samples == 0 { input } else { dl.buf[ridx] };
    dl.buf[dl.write_pos] = input + (out * feedback_milli) / 1000;
    dl.write_pos = (dl.write_pos + 1) % dl.cap;
    return DelayOut { ok: true, rc: 0, delayed_sample: out, next_write_pos: dl.write_pos };
}
