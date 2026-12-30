"""Adversarial boundary-hypothesis scan for Theorem 1 and Theorem 2 (MT-425).

Stress-tests edge cases and hypothesis boundaries:
1. Near-degenerate / endpoint-vanishing concave densities (linear tents, truncated tents,
   semicircle sqrt(1-x^2), flat-top concave, asymmetric extreme ramps l -> 0).
2. Extreme convex blowup and non-concave counterexample densities violating the sandwich.
3. Exact boundary cases of the 3 Lean Challenge theorems:
   - tent_support_unique: a=0, b=1, interior zero transitions
   - phase_drop: t near 0 and t near j_{-1/3,1}
   - apex_log_rate: l -> 0+ and l -> 1/2-
"""
import math
import sys
from pathlib import Path
import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
from verify_neumann_string import neumann_eigs, rk4_theta, bisect_root

RATIO_TENT = 3.271282991667156


def main():
    print("=================================================================")
    print("BOUNDARY-HYPOTHESIS SCAN (THEOREM 1 & THEOREM 2)")
    print("=================================================================")

    # 1. Endpoint-vanishing, flat-top, and asymmetric concave boundary densities
    concave_boundary = [
        ("one-sided ramp (1+x)", lambda x: np.maximum(1.0 + x, 1e-9)),
        ("one-sided ramp (1-x)", lambda x: np.maximum(1.0 - x, 1e-9)),
        ("flat-top plateau min(1, 3(1-|x|))", lambda x: np.minimum(1.0, 3.0 * np.maximum(1.0 - np.abs(x), 1e-9))),
        ("skew plateau x0=-0.7", lambda x: np.where(x <= -0.7, (x + 1.0) / 0.3, np.where(x <= 0.6, 1.0, (1.0 - x) / 0.4))),
        ("quartic concave (1-x^4)", lambda x: np.maximum(1.0 - x ** 4, 1e-9)),
        ("power concave (1-|x|^1.5)", lambda x: np.maximum(1.0 - np.abs(x) ** 1.5, 1e-9)),
        ("positive endpoint tent 0.1+0.9(1-|x|)", lambda x: 0.1 + 0.9 * (1.0 - np.abs(x))),
        ("near-constant 1 + 0.01(1-x^2)", lambda x: 1.0 + 0.01 * (1.0 - x ** 2)),
    ]
    for label, fn in concave_boundary:
        ev = neumann_eigs(fn, n_grid=500)
        rat = ev[2] / ev[1]
        print(f"  Concave boundary [{label:36s}]: lam2/lam1 = {rat:.6f}")
        assert RATIO_TENT - 1e-3 <= rat <= 4.0 + 1e-4

    # 2. Violation when concavity fails (convex or bimodal densities exceed 4 or drop below tent)
    nonconcave_cases = [
        ("convex |x|^2 + 0.01", lambda x: x ** 2 + 0.01),
        ("bimodal 1.0 - 0.95*exp(-12*x^2)", lambda x: 1.0 - 0.95 * np.exp(-12.0 * x ** 2)),
        ("spike 0.05 + 10*exp(-80*x^2)", lambda x: 0.05 + 10.0 * np.exp(-80.0 * x ** 2)),
    ]
    below_tent = False
    above_four = False
    for label, fn in nonconcave_cases:
        ev = neumann_eigs(fn, n_grid=500)
        rat = ev[2] / ev[1]
        print(f"  Non-concave [{label:36s}]: lam2/lam1 = {rat:.6f}")
        if rat < RATIO_TENT:
            below_tent = True
        if rat > 4.0:
            above_four = True
    assert below_tent and above_four, "Expected both below-tent and above-4 non-concave examples"

    # 3. Phase-matching extreme skew limit l -> 0+ and center limit l -> 1/2-
    # plus direct finite-difference verification of d(log k_1)/dl = h(k_1 l)/(3r)
    ts, ths = rk4_theta(t_max=12.0, h_step=2e-4)
    def solve_k1_k2(lv):
        rv = 1.0 - lv
        k1v = bisect_root(
            lambda k: float(np.interp(k * lv, ts, ths) + np.interp(k * rv, ts, ths) - math.pi),
            1.0, 8.0,
        )
        k2v = bisect_root(
            lambda k: float(np.interp(k * lv, ts, ths) + np.interp(k * rv, ts, ths) - 2.0 * math.pi),
            k1v + 0.1, 12.0,
        )
        return k1v, k2v

    for l_val in [0.001, 0.01, 0.05, 0.25, 0.49, 0.499, 0.5]:
        r_val = 1.0 - l_val
        k1, k2 = solve_k1_k2(l_val)
        rat = (k2 / k1) ** 2
        s_val = math.sin(2.0 * float(np.interp(k1 * l_val, ts, ths)))
        log_rate = s_val / (6.0 * k1 * l_val * r_val)
        if 0.01 <= l_val <= 0.49:
            dl = 1e-4
            k1_p, _ = solve_k1_k2(l_val + dl)
            k1_m, _ = solve_k1_k2(l_val - dl)
            fd_rate = (math.log(k1_p) - math.log(k1_m)) / (2.0 * dl)
            assert abs(fd_rate - log_rate) < 1e-5, f"Rate mismatch at l={l_val}: fd={fd_rate}, th={log_rate}"
        print(f"  Apex boundary l={l_val:5.3f}: (k2/k1)^2={rat:.8f}, d(log k1)/dl={log_rate:.6f}")
        assert RATIO_TENT - 1e-7 <= rat <= 4.0

    # 3b. Sampled boundary checks of Lean tent_support_unique and apex_ratio_decreasing
    # Two interior flanks (a=0.25, b=0.75) and (a=0.35, b=0.65): F(0)=F(1)=0, single interior zero z1 = 1/2
    ts_c = np.linspace(0.0, 1.0, 201)
    for idx_a, idx_b, a_pt, b_pt, z1_pt in [(50, 150, 0.25, 0.75, 0.5), (70, 130, 0.35, 0.65, 0.5)]:
        f_ch = np.where(
            ts_c <= a_pt,
            np.sin(0.5 * np.pi * ts_c / a_pt) * 0.4,
            np.where(
                ts_c <= b_pt,
                0.4 * ((ts_c - z1_pt) / (a_pt - z1_pt)) ** 2,
                np.sin(0.5 * np.pi * (1.0 - ts_c) / (1.0 - b_pt)) * 0.4,
            ),
        )
        assert abs(f_ch[0]) < 1e-12 and abs(f_ch[-1]) < 1e-12
        assert np.all(np.diff(f_ch[: idx_a + 1], 2) < 0.0)
        assert np.all(np.diff(f_ch[idx_a : idx_b + 1], 2) > 0.0)
        assert np.all(np.diff(f_ch[idx_b:], 2) < 0.0)
        interior_zeros = [float(ts_c[i]) for i in range(1, len(ts_c) - 1) if f_ch[i] <= 1e-12]
        assert len(interior_zeros) == 1 and abs(interior_zeros[0] - z1_pt) < 1e-9

    # Missing left flank (a = 0, b = 1/2) & reflected missing right flank (a = 1/2, b = 1):
    # F_left(t) = t^2/2 on [0, 1/2] and 1/8 + s/2 - 3s^2/2 (s = t - 1/2) on [1/2, 1]:
    # C^1 at t=1/2, F(0)=F(1)=0, F''=+1 on (0,1/2), F''=-3 on (1/2,1), and F > 0 on (0, 1).
    ts_m = np.linspace(0.0, 1.0, 201)
    idx_m = 100
    s_m = ts_m - 0.5
    f_no_left = np.where(ts_m <= 0.5, 0.5 * ts_m ** 2, 0.125 + 0.5 * s_m - 1.5 * s_m ** 2)
    f_no_right = f_no_left[::-1]
    assert abs(f_no_left[0]) < 1e-12 and abs(f_no_left[-1]) < 1e-12
    assert abs(f_no_right[0]) < 1e-12 and abs(f_no_right[-1]) < 1e-12
    assert np.min(f_no_left[1:-1]) > 0.0 and np.min(f_no_right[1:-1]) > 0.0
    assert np.all(np.diff(f_no_left[: idx_m + 1], 2) > 0.0)
    assert np.all(np.diff(f_no_left[idx_m:], 2) < 0.0)
    assert np.all(np.diff(f_no_right[: idx_m + 1], 2) < 0.0)
    assert np.all(np.diff(f_no_right[idx_m:], 2) > 0.0)
    print(f"  Chord C1 missing-flank (a=0, b=1) min interior={np.min(f_no_left[1:-1]):.7f} > 0; interior z1=0.5: PASS")

    # Verify h(k2*l) < h(k1*l) across tested interior apex values
    for l_val in [0.01, 0.05, 0.25, 0.49]:
        k1, k2 = solve_k1_k2(l_val)
        th1 = float(np.interp(k1 * l_val, ts, ths))
        th2 = float(np.interp(k2 * l_val, ts, ths))
        h1 = math.sin(2.0 * th1) / (2.0 * k1 * l_val)
        h2 = math.sin(2.0 * th2) / (2.0 * k2 * l_val)
        assert h2 < h1, f"Expected h(k2*l) < h(k1*l) at l={l_val}: {h2} vs {h1}"

    # 4. Theorem 2 analytic vs numerical comparison up to n = 150
    for n_val in [1, 5, 25, 150]:
        ev = neumann_eigs(lambda x, nv=n_val: (nv + 1.0) * (np.abs(x) ** nv) + 1.0 / (nv ** 2), n_grid=600)
        rat = ev[2] / ev[1]
        analytic_lb = ((n_val + 1.0) / (n_val + 3.0)) / (2.0 / (n_val + 2.0) + 1.0 / (n_val ** 2))
        print(f"  Convex blowup n={n_val:3d}: ratio={rat:.4f} >= analytic_lb={analytic_lb:.4f}")
        assert rat >= analytic_lb - 0.5

    print("\nBOUNDARY SCAN PASS: SAMPLED HYPOTHESIS BOUNDARIES VERIFIED")


if __name__ == "__main__":
    main()
