import std;
import publish_latex from "..";

fn main() {
    let r = publish_latex::layout_formula("x^{2} + y_{i}");
    assert(r.ok && r.max_depth == 1 && r.width_em > 0);

    let bad = publish_latex::layout_formula("x^");
    assert(!bad.ok && bad.rc == 3);
    assert(publish_latex::latex_diagnostic(bad.rc) == "dangling_script_operator");
    print("E2E OK");
}
