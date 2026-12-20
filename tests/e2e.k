import std;
import education_repl from "..";

fn main() {
    var s = education_repl::ReplSession { .. };
    let r = education_repl::evaluate(s, 20, 4, 4);
    assert(r.ok && r.value == 5 && s.eval_count == 1);

    let dz = education_repl::evaluate(s, 20, 4, 0);
    assert(!dz.ok && dz.rc == 2 && s.eval_count == 1);
    assert(education_repl::repl_diagnostic(dz.rc) == "division_by_zero_in_repl");
    print("E2E OK");
}
