namespace editor_markers;

import std;
import .internal.editor_markers_core;

struct MarkerLayer {
    version: i64 = 1,
    doc_len: i64 = 100,
    total:   i64 = 0,
    errors:  i64 = 0,
}

struct AttachResult {
    ok:     bool = false,
    rc:     i64  = 0,
    total:  i64  = 0,
    errors: i64  = 0,
}

inline fn markers_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "stale_marker_version"; }
    if rc == 2 { return "invalid_marker_span_or_severity"; }
    return "unknown_error";
}

inline fn attach_marker(layer: MarkerLayer&, doc_ver: i64, start: i64, end: i64, severity: i64) -> AttachResult {
    if doc_ver != layer.version {
        return AttachResult { ok: false, rc: 1, total: layer.total, errors: layer.errors };
    }
    if start < 0 || end < start || end > layer.doc_len || !editor_markers_core::valid_severity(severity) {
        return AttachResult { ok: false, rc: 2, total: layer.total, errors: layer.errors };
    }
    layer.total += 1;
    if severity == 3 { layer.errors += 1; }
    return AttachResult { ok: true, rc: 0, total: layer.total, errors: layer.errors };
}
