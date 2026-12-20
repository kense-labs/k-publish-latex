import std;
import publish_latex from "..";

fn main() {
    let r = publish_latex::layout_formula("x^{2} + y_{i}");
    assert(r.ok && r.max_depth == 1 && r.width_em > 0);

    let bad = publish_latex::layout_formula("x^");
    assert(!bad.ok && bad.rc == 3);
    assert(publish_latex::latex_diagnostic(bad.rc) == "dangling_script_operator");

    let e1 = publish_latex::layout_formula("");
    assert(!e1.ok && e1.rc == 1);
    let e2a = publish_latex::layout_formula("x^{2");
    assert(!e2a.ok && e2a.rc == 2);
    let e2b = publish_latex::layout_formula("x}");
    assert(!e2b.ok && e2b.rc == 2);
    assert(publish_latex::latex_diagnostic(0) == "ok");
    assert(publish_latex::latex_diagnostic(1) == "empty_latex_formula");
    assert(publish_latex::latex_diagnostic(2) == "unbalanced_latex_braces");
    print("E2E OK");
}
