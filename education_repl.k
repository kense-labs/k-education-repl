namespace education_repl;

import std;
import .internal.education_repl_core;

struct ReplSession {
    eval_count: i64 = 0,
    last_value: i64 = 0,
}

struct EvalResult {
    ok:    bool = false,
    rc:    i64  = 0,
    value: i64  = 0,
}

inline fn repl_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown_repl_operator"; }
    return "division_by_zero_in_repl";
}

inline fn evaluate(sess: ReplSession&, lhs: i64, op: i64, rhs: i64) -> EvalResult {
    // op: 1=add, 2=sub, 3=mul, 4=div
    if !education_repl_core::valid_op(op) {
        return EvalResult { ok: false, rc: 1, value: sess.last_value };
    }
    if op == 4 && rhs == 0 {
        return EvalResult { ok: false, rc: 2, value: sess.last_value };
    }
    var out: i64 = 0;
    if op == 1 { out = lhs + rhs; }
    else if op == 2 { out = lhs - rhs; }
    else if op == 3 { out = lhs * rhs; }
    else { out = lhs / rhs; }
    sess.eval_count += 1;
    sess.last_value = out;
    return EvalResult { ok: true, rc: 0, value: out };
}
