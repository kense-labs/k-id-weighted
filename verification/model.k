import std;
import id_weighted from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let ws: i64[4] = [2, 0, 3, 1];
    for roll in -2..9 {
        let want = roll >= 0 && roll < 6;
        var idx: i64 = -1;
        let rc = id_weighted::choose_weighted(ws[..], roll, idx);
        var ok = true;
        if want {
            let exp_i = if roll < 2 { 0 } else { if roll < 5 { 2 } else { 3 } };
            if rc != 0 || idx != exp_i || ws[idx] <= 0 { ok = false; }
        } else {
            if rc == 0 || idx != -1 { ok = false; }
        }
        law(k, want, rc == 0, ok);
        k += 1;
    }
    // Also test invalid weight tables
    let neg_w:  i64[2] = [1, -1];
    let zero_w: i64[2] = [0, 0];
    for j in 2 {
        var idx: i64 = -1;
        let rc = if j == 0 { id_weighted::choose_weighted(neg_w[..], 0, idx) } else { id_weighted::choose_weighted(zero_w[..], 0, idx) };
        law(k, false, rc == 0, idx == -1);
        k += 1;
    }
    // Test WeightedTable
    var tbl = id_weighted::WeightedTable { .. };
    let brc = id_weighted::build_table(ws[..], tbl);
    var ti: i64 = -1;
    var si: i64 = -1;
    let post_t = brc == 0 && id_weighted::total_weight(ws[..]) == 6
        && id_weighted::choose_from_table(tbl, 3, ti) == 0 && ti == 2
        && id_weighted::sample_from_table(tbl, 99, si) == 0 && si >= 0 && si < 4 && ws[si] > 0;
    law(k, true, brc == 0, post_t);
}
