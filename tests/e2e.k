import std;
import id_weighted from "..";

fn main() {
    let ws: i64[4] = [2, 0, 3, 1];
    var idx: i64 = -1;
    // 01: roll 0,1 -> 0; roll 2,3,4 -> 2 (skips zero-weight idx 1!); roll 5 -> 3
    assert(id_weighted::choose_weighted(ws[..], 0, idx) == 0 && idx == 0);
    assert(id_weighted::choose_weighted(ws[..], 2, idx) == 0 && idx == 2);
    assert(id_weighted::choose_weighted(ws[..], 5, idx) == 0 && idx == 3);
    assert(id_weighted::total_weight(ws[..]) == 6);

    // 02: roll == total rejected; negative weight rejected
    let rc_r = id_weighted::choose_weighted(ws[..], 6, idx);
    assert(rc_r == 2 && idx == -1 && id_weighted::weighted_diagnostic(rc_r) == "roll out of range 0..total_weight-1");
    let bad_w: i64[2] = [3, -1];
    let rc_w = id_weighted::choose_weighted(bad_w[..], 0, idx);
    assert(rc_w == 1 && id_weighted::weighted_diagnostic(rc_w) == "invalid weights (empty, negative, or zero total)");

    // 03: all-zero weights rejected
    let zeros: i64[2] = [0, 0];
    assert(id_weighted::choose_weighted(zeros[..], 0, idx) == 1);

    // 04: WeightedTable build_table, choose_from_table, sample_from_table
    var tbl = id_weighted::WeightedTable { .. };
    assert(id_weighted::build_table(ws[..], tbl) == 0 && tbl.total == 6);
    assert(id_weighted::choose_from_table(tbl, 0, idx) == 0 && idx == 0);
    assert(id_weighted::choose_from_table(tbl, 2, idx) == 0 && idx == 2);
    assert(id_weighted::choose_from_table(tbl, 5, idx) == 0 && idx == 3);
    assert(id_weighted::choose_from_table(tbl, 6, idx) == 2 && idx == -1);
    assert(id_weighted::sample_from_table(tbl, 42, idx) == 0 && idx >= 0 && idx < 4 && ws[idx] > 0);
    print("E2E OK");
}
