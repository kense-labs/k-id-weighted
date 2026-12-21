namespace id_weighted;
import std;
import .internal.id_weighted_core;

struct WeightStats {
    total_weight: i64 = 0,
}

inline fn weighted_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid weights (empty, negative, or zero total)"; }
    return "roll out of range 0..total_weight-1";
}

inline fn choose_weighted(weights: const i64[:], roll: i64, chosen_idx: i64&) -> i64 {
    chosen_idx = -1;
    if weights.len == 0 { return 1; }
    let total = id_weighted_core::sum_weights(weights);
    if total <= 0 { return 1; }
    if roll < 0 || roll >= total {
        return 2;
    }
    chosen_idx = id_weighted_core::select_bucket(weights, roll);
    return 0;
}
