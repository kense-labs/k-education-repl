import std;
import education_repl from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ops:  const i64[4] = [1, 3, 4, 9];
    let rhss: const i64[4] = [0, 2, 5, 10];
    for oi in 0..4 {
        for ri in 0..4 {
            var s = education_repl::ReplSession { eval_count: 0, last_value: 7 };
            let exp = ops[oi] <= 4 && !(ops[oi] == 4 && rhss[ri] == 0);
            let r = education_repl::evaluate(s, 20, ops[oi], rhss[ri]);
            let post = if exp { r.rc == 0 && s.eval_count == 1 } else { r.rc > 0 && s.eval_count == 0 && s.last_value == 7 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
