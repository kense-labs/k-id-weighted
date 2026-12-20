namespace id_weighted_core;
import std;

fn sum_weights(weights: const i64[:]) -> i64 {
    var tot: i64 = 0;
    for i in weights.len {
        if weights[i] < 0 { return -1; }
        tot += weights[i];
    }
    return tot;
}

fn select_bucket(weights: const i64[:], roll: i64) -> i64 {
    var acc: i64 = 0;
    for i in weights.len {
        acc += weights[i];
        if roll < acc { return i; }
    }
    return -1;
}
