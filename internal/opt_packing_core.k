namespace opt_packing_core;

import std;

inline fn sort_desc_i64(a: i64[16]&, n: i64) {
    for i in 1..n {
        let key = a[i & 15];
        var j = i - 1;
        while j >= 0 && a[j & 15] < key {
            a[(j + 1) & 15] = a[j & 15];
            j -= 1;
        }
        a[(j + 1) & 15] = key;
    }
}
