import std;
import dsp_delay from "..";

fn main() {
    var dl = dsp_delay::DelayLine { cap: 4, write_pos: 0, .. };
    let r1 = dsp_delay::delay_signal(dl, 100, 1, 500);
    let r2 = dsp_delay::delay_signal(dl, 0, 1, 500);
    assert(r1.ok && r1.delayed_sample == 0 && r2.ok && r2.delayed_sample == 100);

    let e = dsp_delay::delay_signal(dl, 10, 1, 1000);
    assert(!e.ok && e.rc == 2);
    assert(dsp_delay::delay_diagnostic(e.rc) == "unstable_feedback_gain");
    assert(dsp_delay::delay_diagnostic(0) == "ok");
    assert(dsp_delay::delay_diagnostic(1) == "delay_out_of_buffer_bounds");
    assert(dsp_delay::delay_diagnostic(2) == "unstable_feedback_gain");
    assert(dsp_delay::delay_diagnostic(99) == "unknown_error");
    var cov_s_1 = dsp_delay::DelayLine { cap: 0, write_pos: 0, .. };
    let cov_r_1 = dsp_delay::delay_signal(cov_s_1, 100, 1, 500);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
