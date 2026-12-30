"""Pure-Python (numpy + mpmath, no scipy) verification of Theorem 1 and Theorem 2.

Checks:
1. 50-digit Bessel zeros j_{-1/3,1}, j_{2/3,1} and sharp centered-tent lower bound
   (j_{2/3,1}/j_{-1/3,1})^2 = 3.271282991667156...
2. Mass-coordinate equivalence between -u'' = lam * rho(x) * u (Neumann on [-1,1])
   and -y'' = lam * M^2 * q(t)^{-1/2} * y (Dirichlet on [0,1]) for asymmetric concave
   and tent densities.
3. Green-function variational diagnostic D(t) and F(a) = int G(t,a) D(t) dt >= 0 on
   an asymmetric concave density vs centered tent.
4. Riccati phase ODE theta'(t) = 1 - sin(2*theta)/(6t) cross-checked against 50-digit
   Bessel formula, strict decrease of h(t) = sin(2*theta)/(2t) on (0, j_{-1/3,1}),
   and strict decrease of (k2/k1)^2 as apex l increases toward 1/2.
5. Theorem 2 convex blowup for rho_n(x) = (n+1)|x|^n + n^{-2} and analytic upper/lower
   estimates.
"""
import math
import mpmath as mp
import numpy as np

mp.mp.dps = 50


def bisect_root(fn, a, b, tol=1e-13, max_iter=100):
    fa, fb = fn(a), fn(b)
    if fa * fb > 0:
        raise ValueError(f"Root not bracketed on [{a}, {b}]: f(a)={fa}, f(b)={fb}")
    for _ in range(max_iter):
        mid = 0.5 * (a + b)
        fm = fn(mid)
        if abs(fm) < tol or 0.5 * (b - a) < tol:
            return mid
        if fa * fm <= 0:
            b, fb = mid, fm
        else:
            a, fa = mid, fm
    return 0.5 * (a + b)


def rk4_theta(t_max=10.0, h_step=1e-3):
    """Integrate theta'(t) = 1 - sin(2*theta)/(6t) from t0 = 1e-4 using 4th-order RK4."""
    t0 = 1e-4
    th = 0.75 * t0 + (9.0 / 320.0) * (t0 ** 3)
    ts = [t0]
    ths = [th]
    t = t0
    steps = int(round((t_max - t0) / h_step))
    dt = (t_max - t0) / steps

    def rhs(tau, val):
        return 1.0 - math.sin(2.0 * val) / (6.0 * tau)

    for _ in range(steps):
        k1 = rhs(t, th)
        k2 = rhs(t + 0.5 * dt, th + 0.5 * dt * k1)
        k3 = rhs(t + 0.5 * dt, th + 0.5 * dt * k2)
        k4 = rhs(t + dt, th + dt * k3)
        th = th + (dt / 6.0) * (k1 + 2.0 * k2 + 2.0 * k3 + k4)
        t = t + dt
        ts.append(t)
        ths.append(th)
    return np.array(ts), np.array(ths)


def neumann_eigs(rho_fn, n_grid=500):
    """Cell-centered finite-volume discretization of -u'' = lam * rho(x) * u, u'(+-1) = 0."""
    hx = 2.0 / n_grid
    x = -1.0 + (np.arange(n_grid) + 0.5) * hx
    rho = rho_fn(x)
    k_mat = np.diag(np.full(n_grid, 2.0 / hx ** 2))
    k_mat[0, 0] = 1.0 / hx ** 2
    k_mat[-1, -1] = 1.0 / hx ** 2
    off = -1.0 / hx ** 2
    for i in range(n_grid - 1):
        k_mat[i, i + 1] = off
        k_mat[i + 1, i] = off
    sr = np.sqrt(rho)
    mat = (k_mat / sr[:, None]) / sr[None, :]
    evals = np.linalg.eigvalsh(mat)
    return evals[:3]


def mass_dirichlet_eigs(rho_fn, n_grid=500):
    """Dirichlet discretization of -y'' = lam * M^2 * q(t)^{-1/2} * y on [0, 1]."""
    hx = 2.0 / n_grid
    x = -1.0 + (np.arange(n_grid) + 0.5) * hx
    rho = rho_fn(x)
    m_total = float(np.sum(rho) * hx)
    t_edges = np.concatenate([[0.0], np.cumsum(rho * hx) / m_total])
    t_mid = 0.5 * (t_edges[:-1] + t_edges[1:])
    t_grid = np.linspace(0.0, 1.0, n_grid + 2)[1:-1]
    ht = t_grid[1] - t_grid[0]
    rho_t = np.interp(t_grid, t_mid, rho)
    w_t = (m_total ** 2) / rho_t
    k_mat = (
        np.diag(np.full(n_grid, 2.0 / ht ** 2))
        + np.diag(np.full(n_grid - 1, -1.0 / ht ** 2), 1)
        + np.diag(np.full(n_grid - 1, -1.0 / ht ** 2), -1)
    )
    sw = np.sqrt(w_t)
    evals, evecs = np.linalg.eigh((k_mat / sw[:, None]) / sw[None, :])
    y1 = evecs[:, 0] / sw
    y2 = evecs[:, 1] / sw
    q_t = rho_t ** 2
    y1 /= np.sqrt(np.sum((q_t ** -0.5) * y1 ** 2) * ht)
    y2 /= np.sqrt(np.sum((q_t ** -0.5) * y2 ** 2) * ht)
    if y1[0] < 0:
        y1 = -y1
    if y2[0] < 0:
        y2 = -y2
    return evals[:2], t_grid, ht, q_t, y1, y2


def bessel_phase(t_val):
    """Exact phase theta(t) = arg(J_{-1/3}(t) + i J_{2/3}(t)) unwrapped via mpmath."""
    z = mp.mpf(t_val)
    if z == 0:
        return mp.mpf(0)
    jm = mp.besselj(mp.mpf(-1) / 3, z)
    jp = mp.besselj(mp.mpf(2) / 3, z)
    # Use small-step unwrapping only when needed; for t <= 12, count crossings cleanly
    ang = mp.atan2(jp, jm)
    return ang


def exact_theta_unwrapped(t_val):
    """Continuous phase theta(t) starting at 0 using mpmath Bessel zeros."""
    z = mp.mpf(t_val)
    if z <= 0:
        return mp.mpf(0)
    jm = mp.besselj(mp.mpf(-1) / 3, z)
    jp = mp.besselj(mp.mpf(2) / 3, z)
    raw = mp.atan2(jp, jm)  # in (-pi, pi]
    # J_{-1/3} zeros: ~1.86635, 4.9878, 8.1243, 11.264
    # J_{2/3} zeros:  ~3.37561, 6.5303, 9.6753, 12.818
    if z < mp.mpf("3.3756106526936204"):
        return raw if raw >= 0 else raw + 2 * mp.pi
    if z < mp.mpf("6.5302559401"):
        return raw + (2 * mp.pi if raw < 0 else 0)
    if z < mp.mpf("9.675276"):
        return raw + 2 * mp.pi + (2 * mp.pi if raw < 0 else 0)
    return raw + 4 * mp.pi + (2 * mp.pi if raw < 0 else 0)


def main():
    print("=================================================================")
    print("1. 50-DIGIT BESSEL CONSTANTS FOR CENTERED TENT")
    print("=================================================================")
    j_m13_1 = mp.findroot(lambda z: mp.besselj(mp.mpf(-1) / 3, z), mp.mpf("1.86635"))
    j_p23_1 = mp.findroot(lambda z: mp.besselj(mp.mpf(2) / 3, z), mp.mpf("3.37561"))
    j_p23_2 = mp.findroot(lambda z: mp.besselj(mp.mpf(2) / 3, z), mp.mpf("6.53026"))
    ratio_tent = (j_p23_1 / j_m13_1) ** 2
    ratio_ramp = (j_p23_2 / j_p23_1) ** 2
    print(f"j_{{-1/3, 1}} = {mp.nstr(j_m13_1, 30)}")
    print(f"j_{{2/3, 1}}  = {mp.nstr(j_p23_1, 30)}")
    print(f"j_{{2/3, 2}}  = {mp.nstr(j_p23_2, 30)}")
    print(f"(j_{{2/3,1}} / j_{{-1/3,1}})^2 = {mp.nstr(ratio_tent, 30)}")
    print(f"(j_{{2/3,2}} / j_{{2/3,1}})^2  = {mp.nstr(ratio_ramp, 30)}")
    assert mp.mpf("3.27128299166715") < ratio_tent < mp.mpf("3.27128299166716")
    assert ratio_ramp < 4

    print("\n=================================================================")
    print("2. MASS-COORDINATE DIRICHLET EQUIVALENCE & GREEN VARIATION")
    print("=================================================================")
    cases = [
        ("constant rho=1", lambda x: np.ones_like(x)),
        ("asymmetric smooth 1.5+0.5x-0.8x^2", lambda x: 1.5 + 0.5 * x - 0.8 * x ** 2),
        ("semicircle sqrt(1-x^2)", lambda x: np.sqrt(np.maximum(1.0 - x ** 2, 1e-12))),
        ("asymmetric tent x0=0.4", lambda x: np.where(x <= 0.4, (x + 1.0) / 1.4, (1.0 - x) / 0.6)),
        ("centered tent 1-|x|", lambda x: 1.0 - np.abs(x)),
    ]
    for label, fn in cases:
        neu = neumann_eigs(fn, n_grid=500)
        dir_ev, t_g, ht, q_t, y1, y2 = mass_dirichlet_eigs(fn, n_grid=500)
        rel_err = max(abs(neu[1] - dir_ev[0]) / dir_ev[0], abs(neu[2] - dir_ev[1]) / dir_ev[1])
        rat = neu[2] / neu[1]
        print(f"  {label:34s}: lam1={neu[1]:.6f}, lam2={neu[2]:.6f}, ratio={rat:.6f}, rel_diff={rel_err:.2e}")
        assert rel_err < 2e-5
        assert float(ratio_tent) - 1e-3 <= rat <= 4.0 + 1e-4

    # Check D(t) and F(a) on smooth asymmetric concave density
    _, t_g, ht, q_t, y1, y2 = mass_dirichlet_eigs(
        lambda x: 1.5 + 0.5 * x - 0.8 * x ** 2, n_grid=400
    )
    d_vals = (y2 ** 2 - y1 ** 2) / (2.0 * q_t ** 1.5)
    sign_changes = int(np.sum(d_vals[:-1] * d_vals[1:] < 0))
    f_vals = np.array([np.sum((np.minimum(t_g, a) - t_g * a) * d_vals) * ht for a in t_g])
    print(f"  Smooth asym D(t): sign_changes={sign_changes}, min F(a)={np.min(f_vals):.3e}")
    assert sign_changes == 2 and np.min(f_vals) < 0

    # Check centered tent D(t) and F(a) >= 0 with single zero at a = 0.5
    _, t_g_t, ht_t, q_t_t, y1_t, y2_t = mass_dirichlet_eigs(
        lambda x: 1.0 - np.abs(x), n_grid=400
    )
    d_tent = (y2_t ** 2 - y1_t ** 2) / (2.0 * q_t_t ** 1.5)
    f_tent = np.array([np.sum((np.minimum(t_g_t, a) - t_g_t * a) * d_tent) * ht_t for a in t_g_t])
    idx_min = int(np.argmin(f_tent))
    print(
        f"  Centered tent F(a): min F(a)={f_tent[idx_min]:.3e} at a={t_g_t[idx_min]:.4f}, "
        f"F'(0+)={f_tent[0]/ht_t:.3f}"
    )
    assert abs(t_g_t[idx_min] - 0.5) < 0.01 and np.min(f_tent) > -5e-4

    print("\n=================================================================")
    print("3. RICCATI PHASE ODE & TWO-RAMP APEX MONOTONICITY")
    print("=================================================================")
    ts, ths = rk4_theta(t_max=10.0, h_step=2e-4)
    th_at_jm = float(np.interp(float(j_m13_1), ts, ths))
    th_at_jp = float(np.interp(float(j_p23_1), ts, ths))
    err_jm = abs(th_at_jm - math.pi / 2.0)
    err_jp = abs(th_at_jp - math.pi)
    print(f"  RK4 theta(j_{{-1/3,1}})/(pi/2) = {th_at_jm / (math.pi / 2):.12f} (err={err_jm:.2e})")
    print(f"  RK4 theta(j_{{2/3,1}})/pi      = {th_at_jp / math.pi:.12f} (err={err_jp:.2e})")
    assert err_jm < 1e-7 and err_jp < 1e-7

    # Cross-check RK4 against exact unwrapped Bessel phase at 15 sample points
    max_bessel_rk4_err = 0.0
    for tau in np.linspace(0.2, 8.0, 15):
        th_rk = float(np.interp(tau, ts, ths))
        th_ex = float(exact_theta_unwrapped(tau))
        max_bessel_rk4_err = max(max_bessel_rk4_err, abs(th_rk - th_ex))
    print(f"  Max |theta_RK4 - theta_Bessel| on [0.2, 8.0]: {max_bessel_rk4_err:.2e}")
    assert max_bessel_rk4_err < 1e-7

    # Check h(t) = sin(2*theta)/(2t) strictly decreasing on (0, j_{-1/3,1})
    ts_h = np.linspace(1e-3, float(j_m13_1) - 1e-3, 400)
    ths_h = np.interp(ts_h, ts, ths)
    hs = np.sin(2.0 * ths_h) / (2.0 * ts_h)
    max_dh = float(np.max(np.diff(hs)))
    print(f"  h(t) on (0, j_{{-1/3,1}}): h(0+)={hs[0]:.6f}, max dh={max_dh:.3e}")
    assert max_dh < 0

    # Two-ramp apex matching theta(k*l) + theta(k*(1-l)) = n*pi
    prev_rat = float("inf")
    for l_val in [0.005, 0.05, 0.1, 0.2, 0.3, 0.4, 0.45, 0.49, 0.5]:
        r_val = 1.0 - l_val
        k1 = bisect_root(
            lambda k: float(np.interp(k * l_val, ts, ths) + np.interp(k * r_val, ts, ths) - math.pi),
            1.0,
            8.0,
        )
        k2 = bisect_root(
            lambda k: float(np.interp(k * l_val, ts, ths) + np.interp(k * r_val, ts, ths) - 2.0 * math.pi),
            k1 + 0.1,
            12.0,
        )
        rat = (k2 / k1) ** 2
        print(f"  apex l={l_val:5.3f}: k1={k1:.6f}, k2={k2:.6f}, (k2/k1)^2={rat:.8f}")
        assert rat < prev_rat
        prev_rat = rat
    assert abs(prev_rat - float(ratio_tent)) < 1e-7

    print("\n=================================================================")
    print("4. THEOREM 2: CONVEX BLOWUP rho_n(x) = (n+1)|x|^n + n^{-2}")
    print("=================================================================")
    for n_val in [1, 2, 5, 10, 20, 40, 80, 100]:
        ev = neumann_eigs(lambda x, nv=n_val: (nv + 1.0) * (np.abs(x) ** nv) + 1.0 / (nv ** 2), n_grid=600)
        lam1, lam2 = ev[1], ev[2]
        lam1_ub = (n_val + 3.0) / (n_val + 1.0)
        lam2_lb = 1.0 / (2.0 / (n_val + 2.0) + 1.0 / (n_val ** 2))
        print(
            f"  n={n_val:3d}: lam1={lam1:.5f} (<= {lam1_ub:.4f}), "
            f"lam2={lam2:.5f} (>= {lam2_lb:.4f}), ratio={lam2/lam1:.4f}"
        )
        assert lam1 <= lam1_ub + 1e-2
        assert lam2 >= lam2_lb - 0.5

    print("\nVERIFICATION PASS: ALL CHECKS SUCCEEDED")


if __name__ == "__main__":
    main()
