namespace source_symbols_core;

import std;

inline fn match_prefix(name: const u8[:], prefix: const u8[:]) -> bool {
    return starts_with(name, prefix);
}
