import std;
import editor_markers from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dv in 0..2 {
        for s_i in 0..3 {
            for e_i in 0..3 {
                for sev in 0..4 {
                    let s = if s_i == 0 { -1 } else if s_i == 1 { 5 } else { 20 };
                    let e = if e_i == 0 { 4 } else if e_i == 1 { 15 } else { 40 };
                    var l = editor_markers::MarkerLayer { version: 1, doc_len: 30, total: 0, errors: 0 };
                    let exp = dv == 1 && s >= 0 && e >= s && e <= 30 && sev >= 1 && sev <= 3;
                    let r = editor_markers::attach_marker(l, dv, s, e, sev);
                    let post = if exp {
                        r.rc == 0 && l.total == 1 && l.errors == (if sev == 3 { 1 } else { 0 })
                    } else {
                        r.rc > 0 && l.total == 0 && l.errors == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
