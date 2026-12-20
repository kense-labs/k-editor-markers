import std;
import editor_markers from "..";

fn main() {
    var l = editor_markers::MarkerLayer { version: 3, doc_len: 50, total: 0, errors: 0 };
    let r = editor_markers::attach_marker(l, 3, 5, 12, 3);
    assert(r.ok && r.total == 1 && r.errors == 1);

    let st = editor_markers::attach_marker(l, 2, 5, 12, 3);
    assert(!st.ok && st.rc == 1 && l.total == 1);
    assert(editor_markers::markers_diagnostic(st.rc) == "stale_marker_version");

    let w = editor_markers::attach_marker(l, 3, 15, 20, 2);
    assert(w.ok && w.total == 2 && w.errors == 1);
    assert(editor_markers::markers_diagnostic(0) == "ok");
    assert(editor_markers::markers_diagnostic(1) == "stale_marker_version");
    assert(editor_markers::markers_diagnostic(2) == "invalid_marker_span_or_severity");
    assert(editor_markers::markers_diagnostic(99) == "unknown_error");
    var cov_sp_1 = editor_markers::MarkerLayer { version: 3, doc_len: 50, total: 0, errors: 0 };
    let cov_r_1 = editor_markers::attach_marker(cov_sp_1, 3, -1, 12, 3);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
