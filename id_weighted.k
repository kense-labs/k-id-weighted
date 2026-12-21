namespace id_weighted;
import std;
import .internal.id_weighted_core;

struct WeightStats {
    total_weight: i64 = 0,
}

struct WeightedTable {
    len:    i64     = 0,
    total:  i64     = 0,
    prefix: i64[64] = [0; 64],
}

inline fn weighted_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid weights (empty, negative, or zero total)"; }
    return "roll out of range 0..total_weight-1";
}

inline fn total_weight(weights: const i64[:]) -> i64 {
    return id_weighted_core::sum_weights(weights);
}

inline fn choose_weighted(weights: const i64[:], roll: i64, chosen_idx: i64&) -> i64 {
    chosen_idx = -1;
    let n = weights.len;
    if n == 0 { return 1; }
    var tot: i64 = 0;
    var chosen: i64 = -1;
    for i in 0..n {
        let w = weights[i];
        if w < 0 { return 1; }
        tot += w;
        if chosen < 0 && roll >= 0 && roll < tot {
            chosen = i;
        }
    }
    if tot <= 0 { return 1; }
    if roll < 0 || roll >= tot { return 2; }
    chosen_idx = chosen;
    return 0;
}

inline fn build_table(weights: const i64[:], tbl: WeightedTable&) -> i64 {
    tbl.len = 0;
    tbl.total = 0;
    let n = weights.len;
    if n == 0 || n > 64 { return 1; }
    var tot: i64 = 0;
    for i in 0..n {
        let w = weights[i];
        if w < 0 { return 1; }
        tot += w;
        tbl.prefix[i] = tot;
    }
    if tot <= 0 { return 1; }
    tbl.len = n;
    tbl.total = tot;
    return 0;
}

inline fn choose_from_table(tbl: const WeightedTable&, roll: i64, chosen_idx: i64&) -> i64 {
    chosen_idx = -1;
    if tbl.len <= 0 || tbl.total <= 0 { return 1; }
    if roll < 0 || roll >= tbl.total { return 2; }
    var lo: i64 = 0;
    var hi: i64 = tbl.len - 1;
    while lo < hi {
        let mid = (lo + hi) >> 1;
        if roll < tbl.prefix[mid] {
            hi = mid;
        } else {
            lo = mid + 1;
        }
    }
    chosen_idx = lo;
    return 0;
}

inline fn sample_from_table(tbl: const WeightedTable&, seed: u64, chosen_idx: i64&) -> i64 {
    chosen_idx = -1;
    if tbl.len <= 0 || tbl.total <= 0 { return 1; }
    var st = seed;
    let roll = (id_weighted_core::splitmix64(st) % (tbl.total as u64)) as i64;
    return choose_from_table(tbl, roll, chosen_idx);
}
