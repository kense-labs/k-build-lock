namespace build_lock;

import std;

struct Lock { names: u8[..63][256] = [default<u8[..63]>(); 256], hashes: u8[..40][256] = [default<u8[..40]>(); 256], n: i64 = 0 }
inline fn lookup(l: Lock&, name: const u8[:]) -> i64 { for j in l.n { if l.names[j][..] == name { return j; } } return -1; }
inline fn read_lock(s: const u8[:], l: Lock&) -> bool {
    var tmp = Lock { .. }; for line in split(s, '\n') {
        if line.len == 0 { continue; } let key, sha, ok = split_once(line, 9);
        if !ok || key.len == 0 || key.len > 63 || sha.len != 40 || lookup(tmp, key) >= 0 || tmp.n == 256 { return false; }
        for c in key { if !ascii::is_alnum(c) && c != '-' && c != '_' { return false; } }
        for c in sha { if ascii::hex_value(c) < 0 { return false; } }
        tmp.names[tmp.n] = key; tmp.hashes[tmp.n] = sha; tmp.n += 1; }
    l = tmp; return true;
}
