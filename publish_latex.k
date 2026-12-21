namespace publish_latex;

import std;
import .internal.publish_latex_core;

struct FormulaBox {
    ok:        bool = false,
    rc:        i64  = 0,
    width_em:  i64  = 0,
    max_depth: i64  = 0,
}

inline fn latex_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_latex_formula"; }
    if rc == 2 { return "unbalanced_latex_braces"; }
    return "dangling_script_operator";
}

inline fn layout_formula(tex: const u8[:]) -> FormulaBox {
    if tex.len == 0 {
        return FormulaBox { ok: false, rc: 1, .. };
    }
    var depth: i64 = 0;
    var max_d: i64 = 0;
    var width: i64 = 0;
    for i in 0..tex.len {
        let c = tex[i];
        if c == 123 { depth += 1; max_d = publish_latex_core::max_i64(max_d, depth); }
        else if c == 125 {
            depth -= 1;
            if depth < 0 { return FormulaBox { ok: false, rc: 2, .. }; }
        } else if c == 94 || c == 95 {
            if i + 1 >= tex.len || tex[i + 1] == 125 {
                return FormulaBox { ok: false, rc: 3, .. };
            }
        } else if c != 32 {
            width += 1;
        }
    }
    if depth != 0 {
        return FormulaBox { ok: false, rc: 2, .. };
    }
    return FormulaBox { ok: true, rc: 0, width_em: width, max_depth: max_d };
}
