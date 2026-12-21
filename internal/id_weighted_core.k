namespace id_weighted_core;
import std;

inline fn splitmix64(state: u64&) -> u64 {
    state += 0x9e3779b97f4a7c15;
    var z = state;
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9;
    z = (z ^ (z >> 27)) * 0x94d049bb133111eb;
    return z ^ (z >> 31);
}

inline fn sum_weights(weights: const i64[:]) -> i64 {
    let n = weights.len;
    if n == 0 { return -1; }
    var tot: i64 = 0;
    for i in 0..n {
        let w = weights[i];
        if w < 0 { return -1; }
        tot += w;
    }
    return tot;
}
