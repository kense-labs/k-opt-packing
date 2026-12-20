import std;
import opt_packing from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cap in 3..7 {
        for x in 1..6 {
            let items = [x, 2, 3];
            let res = opt_packing::pack(items[..], cap);
            let expected = x <= cap && 3 <= cap;
            var post = !expected && res.rc == 2;
            if expected {
                var sum_b: i64 = 0;
                var all_le = true;
                for b in 0..res.bins_used {
                    sum_b += res.bin_loads[b];
                    if res.bin_loads[b] > cap { all_le = false; }
                }
                post = res.rc == 0 && all_le && sum_b == (x + 5) && res.bins_used * cap >= (x + 5);
            }
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
