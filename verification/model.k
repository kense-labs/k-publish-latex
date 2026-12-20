import std;
import publish_latex from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let exprs: const u8[:][16] = [
        "a+b",
        "x^2",
        "x_{i}",
        "\\frac{a}{b}",
        "e^{x_{0}}",
        "x^",
        "x_",
        "{x^}",
        "{a+b",
        "a+b}",
        "",
        "\\sum_{i=1}^{n} i",
        "f(x)=0",
        "a_{1}+b^{2}",
        "a_{",
        "x_}",
    ];
    let exps: const bool[16] = [
        true, true, true, true, true,
        false, false, false, false, false, false,
        true, true, true, false, false,
    ];
    for i in 0..16 {
        let r = publish_latex::layout_formula(exprs[i]);
        let post = if exps[i] { r.rc == 0 && r.width_em > 0 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
