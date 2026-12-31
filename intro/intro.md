---
title: "Free ends and sharp pitches: an introduction to eigenvalue ratios of concave vibrating strings"
description: "A plain-language introduction to the paper: why a free-ended string with a concave density always keeps its first two vibration frequencies within a sharp universal band, whereas a convex density can stretch the ratio arbitrarily high."
author: "Michaël Perreault"
date: "2026-12-31"
format: "article"
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
toc: false
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
header_title: "Neumann concave string eigenvalue ratios"
---

**Abstract.** A vibrating string whose ends are free to slide vertically has a fundamental constant mode at energy zero followed by a ladder of positive vibration frequencies. When the mass density is uniform, the second positive eigenvalue is four times the first. A classical question in spectral geometry asks how far the ratio of the second positive eigenvalue to the first can move when the density varies without symmetry, subject only to being concave or convex. This text explains the sharp two-sided theorem proved in the accompanying research paper: for every continuous nonnegative concave density on an interval (positive in the interior, with no symmetry assumption), the ratio always lies between a Bessel constant near $3.271283$ and $4$. The upper bound $4$ is attained only by uniform strings, and the lower bound is attained uniquely (up to scale) by the symmetric triangular tent density. By contrast, convex densities that concentrate mass near the endpoints drive the ratio to infinity.

**Keywords.** vibrating string; Neumann eigenvalues; eigenvalue ratio; concave density; Bessel functions; Sturm-Liouville theory.

*Version 1.0.1, 2026-12-31. DOI: [10.5281/zenodo.25822996](https://doi.org/10.5281/zenodo.25822996). This text is licensed under CC BY 4.0.*

# Free ends versus clamped ends {#sec.free}

Consider a thin elastic string stretched along the interval $[-1, 1]$ with linear mass density $\rho(x) \ge 0$. Its pure standing-wave modes $u(x)$ satisfy the Sturm-Liouville equation $-u'' = \lambda \rho(x) u$, where $\lambda$ is proportional to the square of the vibration frequency.

If the two ends are clamped fixed ($u(-1) = u(1) = 0$, Dirichlet boundary conditions), the lowest eigenvalue $\lambda_1$ is strictly positive. In 1999, Min-Jei Huang [Hua99] proved that for any concave density on a fixed-end string, the ratio $\lambda_2 / \lambda_1$ is *at least* $4$, with equality for a uniform string.

If the two ends are instead free to slide vertically ($u'(-1) = u'(1) = 0$, Neumann boundary conditions), the string admits a rigid constant displacement $u_0 \equiv 1$ at eigenvalue $\lambda_0 = 0$. The physically interesting vibration modes are therefore the first two *positive* eigenvalues $\lambda_1(\rho) < \lambda_2(\rho)$. For a uniform string ($\rho \equiv 1$), the positive modes are $\cos(\pi(x+1)/2)$ and $\cos(\pi(x+1))$, giving $\lambda_1 = \pi^2/4$, $\lambda_2 = \pi^2$, and ratio $\lambda_2/\lambda_1 = 4$. What happens when the density is concave but otherwise arbitrary and possibly asymmetric?

# The concave sandwich and why the tent wins {#sec.sandwich}

The accompanying research paper proves that concavity reverses Huang's fixed-end direction and locks $\lambda_2(\rho)/\lambda_1(\rho)$ inside a sharp two-sided sandwich:
$$\left(\frac{j_{2/3, 1}}{j_{-1/3, 1}}\right)^2 = 3.271282991667\dots \le \frac{\lambda_2(\rho)}{\lambda_1(\rho)} \le 4,$$
where $j_{\nu, 1}$ denotes the first positive zero of the Bessel function $J_\nu$. No symmetry of $\rho$ is assumed. Equality on the right holds if and only if $\rho$ is constant, and equality on the left holds if and only if $\rho(x) = c(1 - |x|)$ is the centered triangular tent.

![Left: eigenvalue ratio $\lambda_2 / \lambda_1$ as a function of the normalized left ramp length $0 < l \le 1/2$ for two-ramp tent densities, decreasing strictly from the one-sided ramp value near $3.7424$ to the centered-tent minimum $(j_{2/3,1}/j_{-1/3,1})^2 \approx 3.2713$. Right: the auxiliary phase quotient $h(t) = \sin(2\theta(t))/(2t)$ decreasing strictly from $3/4$ to $0$ on $(0, j_{-1/3,1})$.](../figures/fig1_sandwich_apex.png){width=90%}

<!-- audio-description
Figure 1 has two panels. Left panel: eigenvalue ratio lambda_2 / lambda_1 plotted against normalized left ramp length l from 0 to 0.5, showing a smooth blue curve starting near 3.742 at l = 0 and decreasing monotonically to an orange dot at l = 0.5 on the dotted horizontal lower bound 3.2713, inside a pale blue shaded band bounded above by the dashed black constant-density line at 4.0. Right panel: a green decreasing curve for h(t) = sin(2 theta(t)) / (2t) versus rescaled Bessel argument t from 0 to 1.866, starting at an orange dot h(0+) = 3/4 and ending at an orange dot h(j_{-1/3,1}) = 0.
-->

The proof proceeds in three transparent steps without assuming symmetry:

1. **Mass-coordinate duality:** Changing variables to the cumulative mass $t = \frac{1}{M}\int_{-1}^x \rho(\xi)\,d\xi \in [0, 1]$ and setting $y(t) = u'(x)$ eliminates the zero mode $\lambda_0 = 0$ identically and converts the free-end problem into a *fixed-end* Dirichlet string $-y'' = \lambda M^2 q(t)^{-1/2} y$ with $y(0) = y(1) = 0$ and concave $q(t) = \rho(x)^2$. After smoothing $q$ with Bernstein polynomials plus $1/m$, a Liouville transformation yields a nonnegative Schrödinger potential whenever $q$ is concave, Prüfer phase comparison proves $\lambda_2/\lambda_1 \le 4$, and passing the Ashbaugh-Benguria Schrödinger inequality [AB87] to the limit gives strict inequality whenever $\rho$ is nonconstant.
2. **Eliminating curvature everywhere except one corner:** Differentiating $\log(\lambda_2/\lambda_1)$ along concave perturbations produces a signed weight $D(t)$ whose Wronskian structure forces it to be negative in at most one middle interval and positive on the flanks (or with a missing flank when a single crossing occurs). Representing $q$ via the Dirichlet Green function $G(t, a) = \min(t, a) - t a$ confines any minimizer's curvature to a single interior point, reducing the search to piecewise-linear two-ramp tent densities with zero endpoint density (and checking separately that affine one-ramp densities satisfy the lower bound strictly at $3.7424\dots > 3.2713\dots$ and therefore fail minimality).
3. **Sliding the tent apex to the center:** On a two-ramp tent with left length $l \in (0, 1/2]$ and right length $r = 1 - l$, exact Bessel solutions match at the apex through a continuous Riccati phase angle $\theta(kl) + \theta(kr) = n\pi$, where $\theta'(t) = 1 - \sin(2\theta)/(6t)$. Because $h(t) = \sin(2\theta)/(2t)$ decreases strictly on $(0, j_{-1/3,1})$, the logarithmic rate $\partial_l \log k_n = h(k_n l)/(3r)$ forces $(k_2/k_1)^2$ to decrease strictly as $l$ increases toward $1/2$, as illustrated in Figure 1.

Together, these three steps show that no asymmetric or smooth concave profile can undercut the symmetric triangular tent.

# Why convex densities blow up {#sec.convex}

Concavity is essential for both sides of the sandwich. If $\rho$ is instead convex and concentrates mass near the endpoints, for instance $\rho_n(x) = (n+1)|x|^n + n^{-2}$, testing the antisymmetric linear trial function $u(x) = x$ yields $\lambda_1(\rho_n) \le (n+3)/(n+1) \le 2$, whereas any three-dimensional trial space must contain a nonzero trial function vanishing at both endpoints whose mass lives in the light interior, driving $\lambda_2(\rho_n)$ up at least linearly in $n$ so $\lambda_2(\rho_n)/\lambda_1(\rho_n) \to \infty$.

# Scope {#sec.scope}

The theorems apply to one-dimensional continuous nonnegative concave densities on a compact interval (positive in the open interior) with homogeneous Neumann boundary conditions, and to the explicit convex family $\rho_n(x) = (n+1)|x|^n + n^{-2}$. Higher-dimensional domains, Robin or mixed boundary conditions, and sign-changing weights lie outside the scope of this work.

# How the work is checked {#sec.check}

All analytical proofs are written in full in the accompanying research paper. Structural algebraic and conditional calculus lemmas (`tent_support_unique`, `four_sin_sq_sub_sin_two_sq`, `phase_drop`, `apex_log_rate`, and `apex_ratio_decreasing`) together with the convex blowup divergence (`convex_blowup_ratio_lower`, `convex_blowup_unbounded`) are formalized in three `sorry`-free Lean 4 proof modules on Mathlib (`lean/`, alongside the compact `lean/Challenge.lean` statement-stub file), verified with standard axioms only via `AxiomsCheck.lean`, `lean-challenge-check`, and `leanchecker`. Pure-Python scripts in `code/` independently check the Bessel roots (with 50-digit `mpmath` working precision, printing 30 digits), mass-coordinate equivalence, Green variation, Riccati phase ODE, apex monotonicity, convex blowup, and boundary hypotheses across finite grids.

# Use of AI {#sec.ai .unnumbered}

Gemini (Google), Grok (xAI), Qwen (Alibaba) and ChatGPT (OpenAI) were used in December 2026, under the author's direction, for drafting, figures and checks.

# Read the research paper {#sec.read .unnumbered}

*Sharp Two-Sided Concave Eigenvalue Ratio Sandwich and Convex Blowup for the Neumann Vibrating String*, Michaël Perreault. Research paper, version 1.0, 2026-12-30 (in the same archive as this text). It contains the full statements, proofs, Lean 4 formalization, verification scripts, and figures.

# References {#sec.refs .unnumbered}

- **[AB87]** M. S. Ashbaugh, R. D. Benguria, *Best constant for the ratio of the first two eigenvalues of one-dimensional Schrödinger operators with positive potentials*, Proc. Amer. Math. Soc. **99** (1987), no. 3, 598-599, doi:10.1090/S0002-9939-1987-0875408-4.
- **[AB89]** M. S. Ashbaugh, R. D. Benguria, *Optimal lower bound for the gap between the first two eigenvalues of one-dimensional Schrödinger operators with symmetric single-well potentials*, Proc. Amer. Math. Soc. **105** (1989), no. 2, 419-424, doi:10.1090/S0002-9939-1989-0942630-X.
- **[Ban61]** D. Banks, *Upper bounds for the eigenvalues of some vibrating systems*, Pacific J. Math. **11** (1961), no. 4, 1183-1203, doi:10.2140/pjm.1961.11.1183.
- **[Hed21]** J. Hedhly, *Eigenvalue ratios for vibrating string equations with single-well densities*, arXiv:2111.01728 (2021).
- **[HK06]** M. Horváth, M. Kiss, *A bound for ratios of eigenvalues of Schrödinger operators with single-well potentials*, Proc. Amer. Math. Soc. **134** (2006), no. 5, 1425-1434, doi:10.1090/S0002-9939-05-08100-1.
- **[HL96]** Y. L. Huang, C. K. Law, *Eigenvalue ratios for the regular Sturm-Liouville system*, Proc. Amer. Math. Soc. **124** (1996), no. 5, 1427-1436, doi:10.1090/S0002-9939-96-03396-5.
- **[Hua99]** M.-J. Huang, *On the eigenvalue ratio for vibrating strings*, Proc. Amer. Math. Soc. **127** (1999), no. 6, 1805-1813, doi:10.1090/S0002-9939-99-05015-7.
- **[Kis06]** M. Kiss, *Eigenvalue ratios of vibrating strings*, Acta Math. Hungar. **110** (2006), no. 3, 253-259, doi:10.1007/s10474-006-0020-1.
- **[Lav94]** R. Lavine, *The eigenvalue gap for one-dimensional convex potentials*, Proc. Amer. Math. Soc. **121** (1994), no. 3, 815-821, doi:10.2307/2160281.
