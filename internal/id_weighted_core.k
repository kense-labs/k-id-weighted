namespace id_weighted_core;
import std;

inline fn sum_weights(weights: const i64[:]) -> i64 {
    var tot: i64 = 0;
    for i in weights.len {
        if weights[i] < 0 { return -1; }
        tot += weights[i];
    }
    return tot;
}

inline fn select_bucket(weights: const i64[:], roll: i64) -> i64 {
    var acc:    i64 = 0;
    var chosen: i64 = -1;
    for i in weights.len {
        acc += weights[i];
        if chosen < 0 && roll < acc { chosen = i; }
    }
    return chosen;
}
