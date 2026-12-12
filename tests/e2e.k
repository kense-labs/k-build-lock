import std;
import build_lock from "..";

fn main() {
    var l = build_lock::Lock { .. }; let text = "k-io-buffer\t027ba328849bf3af4653ad72123a3128b5f7f205\n";
    assert(build_lock::read_lock(text, l) && build_lock::lookup(l, "k-io-buffer") == 0);
    let twice = str(text, text); assert(!build_lock::read_lock(twice, l) && l.n == 1);
    print("E2E OK");
}
