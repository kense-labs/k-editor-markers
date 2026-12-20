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
    print("E2E OK");
}
