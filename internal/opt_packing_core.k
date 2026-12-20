namespace opt_packing_core;

import std;

fn sort_desc_i64(a: i64[:], n: i64) {
    for i in 0..n {
        for j in (i + 1)..n {
            if a[j] > a[i] { let t = a[i]; a[i] = a[j]; a[j] = t; }
        }
    }
}
