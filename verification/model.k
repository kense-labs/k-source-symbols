import std;
import source_symbols from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var sidx = source_symbols::SymbolIndex { .. };
    assert(source_symbols::add_symbol(sidx, "foo_a", 1, 10));
    assert(source_symbols::add_symbol(sidx, "foo_b", 2, 20));
    assert(source_symbols::add_symbol(sidx, "bar_c", 1, 30));
    var idx: i64 = 0;
    for pi in 0..4 {
        for wk in 0..5 {
            let pref = if pi == 0 { "foo" } else if pi == 1 { "bar" } else if pi == 2 { "baz" } else { "" };
            let valid = pi < 3 && wk <= 3;
            let want_m = if !valid { 0 }
                else if pi == 0 { if wk == 0 { 2 } else if wk == 1 || wk == 2 { 1 } else { 0 } }
                else if pi == 1 { if wk == 0 || wk == 1 { 1 } else { 0 } }
                else { 0 };
            let exp = valid && want_m > 0;
            let r = source_symbols::find_symbol(sidx, pref, wk);
            let post = if exp { r.rc == 0 && r.matches == want_m && r.first_line > 0 } else { r.rc > 0 && r.matches == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
