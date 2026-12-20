namespace opt_packing;

import std;
import .internal.opt_packing_core;

struct PackResult {
    ok:         bool    = false,
    rc:         i64     = 0,
    bins_used:  i64     = 0,
    total_load: i64     = 0,
    bin_loads:  i64[16] = [0; 16],
}

fn packing_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid item count or bin capacity"; }
    return "item size invalid or exceeds bin capacity";
}

fn pack(items: const i64[:], cap: i64) -> PackResult {
    let n = items.len;
    if n < 1 || n > 16 || cap < 1 {
        return PackResult { ok: false, rc: 1, .. };
    }
    var sorted: i64[16] = [0; 16];
    var total:  i64     = 0;
    for i in 0..n {
        if items[i] <= 0 || items[i] > cap {
            return PackResult { ok: false, rc: 2, .. };
        }
        sorted[i] = items[i];
        total += items[i];
    }
    opt_packing_core::sort_desc_i64(sorted[..], n);
    var out = PackResult { ok: true, rc: 0, total_load: total, .. };
    for i in 0..n {
        let w = sorted[i];
        var placed = false;
        for b in 0..out.bins_used {
            if out.bin_loads[b] + w <= cap {
                out.bin_loads[b] += w;
                placed = true;
                break;
            }
        }
        if !placed {
            out.bin_loads[out.bins_used] = w;
            out.bins_used += 1;
        }
    }
    return out;
}
