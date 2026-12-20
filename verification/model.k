import std;
import dsp_delay from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dels: i64[3] = [-1, 1, 4];
    let fbs:  i64[2] = [500, 1000];
    for di in 0..3 {
        for fi in 0..2 {
            let ds = dels[di];
            let fb = fbs[fi];
            var dl = dsp_delay::DelayLine { cap: 4, write_pos: 0, .. };
            let res = dsp_delay::delay_signal(dl, 100, ds, fb);
            let exp = (ds >= 0 && ds < 4) && (abs(fb) < 1000);
            let post = if exp {
                res.rc == 0 && res.next_write_pos == 1
            } else {
                res.rc > 0 && dl.write_pos == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
