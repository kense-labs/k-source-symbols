namespace source_symbols;

import std;
import .internal.source_symbols_core;

struct SymbolIndex {
    count: i64         = 0,
    names: u8[..31][8] = [""; 8],
    kinds: i64[8]      = [0; 8],
    lines: i64[8]      = [0; 8],
}

struct QueryResult {
    ok:         bool = false,
    rc:         i64  = 0,
    matches:    i64  = 0,
    first_line: i64  = -1,
}

fn symbols_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_query_or_kind"; }
    if rc == 2 { return "no_matching_symbol"; }
    return "unknown_error";
}

fn add_symbol(idx: SymbolIndex&, name: const u8[:], kind: i64, line: i64) -> bool {
    if idx.count >= 8 || name.len == 0 || kind < 1 || kind > 3 || line <= 0 { return false; }
    let i = idx.count;
    idx.names[i] = name;
    idx.kinds[(i) & 7] = kind;
    idx.lines[(i) & 7] = line;
    idx.count = i + 1;
    return true;
}

fn find_symbol(idx: SymbolIndex&, prefix: const u8[:], want_kind: i64) -> QueryResult {
    if prefix.len == 0 || want_kind < 0 || want_kind > 3 {
        return QueryResult { ok: false, rc: 1, .. };
    }
    var hits:  i64 = 0;
    var first: i64 = -1;
    for i in 0..idx.count {
        let kind_ok = want_kind == 0 || idx.kinds[i] == want_kind;
        if kind_ok && source_symbols_core::match_prefix(idx.names[i][..], prefix) {
            if first < 0 { first = idx.lines[(i) & 7]; }
            hits += 1;
        }
    }
    if hits == 0 {
        return QueryResult { ok: false, rc: 2, matches: 0, first_line: -1 };
    }
    return QueryResult { ok: true, rc: 0, matches: hits, first_line: first };
}
