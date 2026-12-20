import std;
import opt_packing from "..";

fn main() {
    let items = [4, 8, 1, 4, 2, 1];
    let r = opt_packing::pack(items[..], 10);
    assert(r.ok && r.bins_used == 2 && r.total_load == 20 && r.bin_loads[0] == 10 && r.bin_loads[1] == 10);

    let big = [11, 2];
    let bad = opt_packing::pack(big[..], 10);
    assert(!bad.ok && bad.rc == 2);
    assert(opt_packing::packing_diagnostic(bad.rc) == "item size invalid or exceeds bin capacity");

    let b1 = opt_packing::pack(items[..], 0);
    assert(!b1.ok && b1.rc == 1);
    assert(opt_packing::packing_diagnostic(0) == "ok");
    assert(opt_packing::packing_diagnostic(1) == "invalid item count or bin capacity");
    print("E2E OK");
}
