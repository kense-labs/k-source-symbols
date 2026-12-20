import std;
import source_symbols from "..";

fn main() {
    var idx = source_symbols::SymbolIndex { .. };
    assert(source_symbols::add_symbol(idx, "parse_int", 1, 10));
    assert(source_symbols::add_symbol(idx, "parse_cfg", 2, 25));

    let r1 = source_symbols::find_symbol(idx, "parse", 0);
    assert(r1.ok && r1.matches == 2 && r1.first_line == 10);
    let r2 = source_symbols::find_symbol(idx, "parse", 2);
    assert(r2.ok && r2.matches == 1 && r2.first_line == 25);

    let miss = source_symbols::find_symbol(idx, "parse", 3);
    assert(!miss.ok && miss.rc == 2);
    assert(source_symbols::symbols_diagnostic(miss.rc) == "no_matching_symbol");
    assert(source_symbols::symbols_diagnostic(99) == "unknown_error");
    let e1 = source_symbols::find_symbol(idx, "", 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
