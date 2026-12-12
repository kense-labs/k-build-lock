import std;
import build_lock from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 86 { let n = i % 43; var s = str("a\t", "012345678901234567890123456789012345678901"[..n]); if i >= 43 && n > 0 { s[2] = 103; }
        var l = build_lock::Lock { .. }; let ok = build_lock::read_lock(s, l);
        law(i, i == 40, ok, if ok { l.n == 1 && l.hashes[0].len == 40 } else { l.n == 0 }); }
}
