"""Generate publication figures for neumann-string-concave-ratio-sandwich."""
import math
from pathlib import Path
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
from verify_neumann_string import (
    bisect_root,
    mass_dirichlet_eigs,
    neumann_eigs,
    rk4_theta,
)

OUT = Path(__file__).resolve().parent.parent / "figures"
OUT.mkdir(parents=True, exist_ok=True)

BLUE, ORANGE, GREEN, GREY = "#0072B2", "#D55E00", "#009E73", "#555555"
RATIO_TENT = 3.271282991667156

plt.rcParams.update({
    "font.family": "serif",
    "mathtext.fontset": "cm",
    "font.size": 9.5,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "legend.frameon": False,
    "pdf.fonttype": 42,
})


def save(fig, name: str):
    for ext in ("pdf", "png"):
        meta = {"CreationDate": None} if ext == "pdf" else None
        fig.savefig(OUT / f"{name}.{ext}", dpi=220, bbox_inches="tight", metadata=meta)
    plt.close(fig)


def fig1_sandwich_and_apex():
    """Left: two-ramp apex curve (k2/k1)^2 vs l in [0, 0.5] with sandwich band.
    Right: auxiliary phase function h(t) = sin(2*theta)/(2t) on (0, j_{-1/3,1})."""
    ts, ths = rk4_theta(t_max=10.5, h_step=1e-3)
    j_m13 = 1.866350858873895

    fig, (ax, bx) = plt.subplots(1, 2, figsize=(7.0, 3.0))

    ls = np.linspace(0.01, 0.5, 60)
    rats = []
    for l_val in ls:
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
        rats.append((k2 / k1) ** 2)
    rats = np.array(rats)

    ax.axhspan(RATIO_TENT, 4.0, color=BLUE, alpha=0.10, lw=0)
    ax.axhline(4.0, color="black", lw=1.1, ls="--", label="Constant density (4)")
    ax.axhline(RATIO_TENT, color=ORANGE, lw=1.1, ls=":", label=r"Centered tent ($3.2713$)")
    ax.plot(ls, rats, color=BLUE, lw=1.7)
    ax.scatter([0.5], [RATIO_TENT], color=ORANGE, s=26, zorder=5)
    ax.annotate(
        r"$(j_{2/3,1}/j_{-1/3,1})^2 = 3.2713\dots$",
        xy=(0.5, RATIO_TENT),
        xytext=(0.14, 3.12),
        fontsize=8.2,
        arrowprops={"arrowstyle": "->", "color": ORANGE, "lw": 0.9},
    )
    ax.annotate(
        "Constant density upper bound 4",
        xy=(0.25, 4.0),
        xytext=(0.04, 4.05),
        fontsize=8.2,
    )
    ax.set(
        xlim=(0.0, 0.52),
        ylim=(3.05, 4.18),
        xlabel=r"normalized left ramp length $l \in (0, 1/2]$",
        ylabel=r"eigenvalue ratio $\lambda_2 / \lambda_1$",
    )

    t_grid = np.linspace(1e-3, j_m13, 300)
    th_grid = np.interp(t_grid, ts, ths)
    h_grid = np.sin(2.0 * th_grid) / (2.0 * t_grid)

    bx.plot(t_grid, h_grid, color=GREEN, lw=1.7)
    bx.axhline(0.0, color=GREY, lw=0.8, ls=":")
    bx.scatter([0.0, j_m13], [0.75, 0.0], color=ORANGE, s=24, zorder=5)
    bx.annotate(
        r"$h(0^+) = 3/4$",
        xy=(0.0, 0.75),
        xytext=(0.42, 0.77),
        fontsize=8.3,
        arrowprops={"arrowstyle": "->", "color": GREY, "lw": 0.85},
    )
    bx.annotate(
        r"$h(j_{-1/3,1}) = 0$",
        xy=(j_m13, 0.0),
        xytext=(0.95, 0.14),
        fontsize=8.3,
        arrowprops={"arrowstyle": "->", "color": GREY, "lw": 0.85},
    )
    bx.set(
        xlim=(-0.05, 2.02),
        ylim=(-0.05, 0.84),
        xlabel=r"rescaled Bessel argument $t$",
        ylabel=r"$h(t) = \sin(2\theta(t)) / (2t)$",
    )

    fig.tight_layout(w_pad=2.4)
    save(fig, "fig1_sandwich_apex")


def fig2_green_and_blowup():
    """Left: Green variation F(a) for asymmetric smooth concave vs centered tent.
    Right: Convex blowup lam2(rho_n)/lam1(rho_n) vs analytic lower bound and concave ceiling."""
    fig, (ax, bx) = plt.subplots(1, 2, figsize=(7.0, 3.0))

    # Left: F(a) for asymmetric smooth concave vs centered tent
    _, t_a, ht_a, q_a, y1_a, y2_a = mass_dirichlet_eigs(
        lambda x: 1.5 + 0.5 * x - 0.8 * x ** 2, n_grid=350
    )
    d_a = (y2_a ** 2 - y1_a ** 2) / (2.0 * q_a ** 1.5)
    f_a = np.array([np.sum((np.minimum(t_a, a) - t_a * a) * d_a) * ht_a for a in t_a])

    _, t_t, ht_t, q_t, y1_t, y2_t = mass_dirichlet_eigs(
        lambda x: 1.0 - np.abs(x), n_grid=350
    )
    d_t = (y2_t ** 2 - y1_t ** 2) / (2.0 * q_t ** 1.5)
    f_t = np.array([np.sum((np.minimum(t_t, a) - t_t * a) * d_t) * ht_t for a in t_t])

    ax.axhline(0.0, color=GREY, lw=0.85, ls=":")
    ax.plot(t_t, f_t * 100.0, color=BLUE, lw=1.6, label="Centered tent")
    ax.plot(t_a, f_a * 100.0, color=ORANGE, lw=1.5, ls="--", label="Asymmetric smooth")
    ax.scatter([0.5], [0.0], color=BLUE, s=26, zorder=5)
    ax.annotate(
        r"unique interior zero $a = 1/2$",
        xy=(0.5, 0.0),
        xytext=(0.52, 0.65),
        fontsize=8.1,
        arrowprops={"arrowstyle": "->", "color": BLUE, "lw": 0.85},
    )
    ax.legend(loc="lower center", fontsize=8.3)
    ax.set(
        xlim=(0.0, 1.0),
        xlabel=r"mass coordinate $a \in [0, 1]$",
        ylabel=r"$10^2 F(a) = 10^2 \int_0^1 G(t,a) D(t)\,dt$",
    )

    # Right: Convex blowup vs concave band
    ns = np.array([1, 2, 4, 8, 15, 25, 40, 65, 100])
    ratios = []
    lbs = []
    for n_val in ns:
        ev = neumann_eigs(
            lambda x, nv=int(n_val): (nv + 1.0) * (np.abs(x) ** nv) + 1.0 / (nv ** 2),
            n_grid=500,
        )
        ratios.append(ev[2] / ev[1])
        lbs.append(((n_val + 1.0) / (n_val + 3.0)) / (2.0 / (n_val + 2.0) + 1.0 / (n_val ** 2)))

    bx.axhspan(RATIO_TENT, 4.0, color=BLUE, alpha=0.14, lw=0)
    bx.axhline(4.0, color=BLUE, lw=1.0, ls=":")
    bx.axhline(RATIO_TENT, color=BLUE, lw=1.0, ls=":")
    bx.plot(ns, ratios, color=ORANGE, lw=1.7, marker="o", ms=3.8, label=r"Convex $\rho_n$")
    bx.plot(ns, lbs, color=GREEN, lw=1.3, ls="--", label="Analytic lower bound")
    bx.annotate(
        "Concave band",
        xy=(18.0, 3.65),
        xytext=(14.0, 6.2),
        fontsize=8.0,
        color=BLUE,
        arrowprops={"arrowstyle": "->", "color": BLUE, "lw": 0.8},
    )
    bx.legend(loc="upper left", fontsize=8.2)
    bx.set(
        xscale="log",
        yscale="log",
        xlim=(1.0, 115.0),
        ylim=(2.4, 600.0),
        xlabel=r"exponent $n$ in $\rho_n(x) = (n+1)|x|^n + n^{-2}$",
        ylabel=r"eigenvalue ratio $\lambda_2 / \lambda_1$",
    )

    fig.tight_layout(w_pad=2.4)
    save(fig, "fig2_green_blowup")


if __name__ == "__main__":
    fig1_sandwich_and_apex()
    fig2_green_and_blowup()
    print("FIGURES GENERATED SUCCESSFULLY")
