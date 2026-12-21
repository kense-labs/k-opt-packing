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

inline fn packing_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid item count or bin capacity"; }
    return "item size invalid or exceeds bin capacity";
}

inline fn pack(items: const i64[:], cap: i64) -> PackResult {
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
        sorted[i & 15] = items[i];
        total += items[i];
    }
    opt_packing_core::sort_desc_i64(sorted, n);
    var out = PackResult { ok: true, rc: 0, total_load: total, .. };
    var used: i64 = 0;
    for i in 0..n {
        let w = sorted[i & 15];
        var placed = false;
        for b in 0..used {
            let bi = b & 15;
            if out.bin_loads[bi] + w <= cap {
                out.bin_loads[bi] += w;
                placed = true;
                break;
            }
        }
        if !placed {
            out.bin_loads[used & 15] = w;
            used += 1;
        }
    }
    out.bins_used = used;
    return out;
}
