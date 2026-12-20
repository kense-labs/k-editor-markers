namespace core;

fn valid_severity(sev: i64) -> bool {
    return sev >= 1 && sev <= 3; // 1=info, 2=warn, 3=error
}
