import std;
import education_repl from "..";

fn main() {
    var s = education_repl::ReplSession { .. };
    let r = education_repl::evaluate(s, 20, 4, 4);
    assert(r.ok && r.value == 5 && s.eval_count == 1);

    let dz = education_repl::evaluate(s, 20, 4, 0);
    assert(!dz.ok && dz.rc == 2 && s.eval_count == 1);
    assert(education_repl::repl_diagnostic(dz.rc) == "division_by_zero_in_repl");

    let r_add = education_repl::evaluate(s, 3, 1, 4);
    assert(r_add.ok && r_add.value == 7);
    let r_sub = education_repl::evaluate(s, 9, 2, 4);
    assert(r_sub.ok && r_sub.value == 5);
    let r_mul = education_repl::evaluate(s, 3, 3, 4);
    assert(r_mul.ok && r_mul.value == 12);
    let e1 = education_repl::evaluate(s, 1, 9, 1);
    assert(!e1.ok && e1.rc == 1);
    assert(education_repl::repl_diagnostic(0) == "ok");
    assert(education_repl::repl_diagnostic(1) == "unknown_repl_operator");
    print("E2E OK");
}
