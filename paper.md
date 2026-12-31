---
title: "Sharp Two-Sided Concave Eigenvalue Ratio Sandwich and Convex Blowup for the Neumann Vibrating String"
description: "Sharp universal two-sided bounds on the ratio of the first two positive Neumann eigenvalues of an inhomogeneous vibrating string with continuous nonnegative concave density and no symmetry assumption, contrasted with blowup for symmetric convex densities."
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

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** Consider the one-dimensional inhomogeneous Neumann vibrating string $-u'' = \lambda \rho(x) u$ on $[-1, 1]$ with free-end boundary conditions $u'(-1) = u'(1) = 0$, where the mass density $\rho \in C([-1, 1])$ is concave, nonnegative, and strictly positive on $(-1, 1)$, with no symmetry assumption. Let $0 = \lambda_0(\rho) < \lambda_1(\rho) < \lambda_2(\rho) < \dots$ be the ordered Neumann eigenvalues. We prove the sharp universal two-sided sandwich $(j_{2/3, 1} / j_{-1/3, 1})^2 = 3.271282991667\dots \le \lambda_2(\rho)/\lambda_1(\rho) \le 4$, where $j_{\nu, 1}$ denotes the first positive zero of the Bessel function $J_\nu$. Equality in the upper bound holds if and only if $\rho$ is constant, and equality in the lower bound holds if and only if $\rho$ is the centered triangular tent $\rho(x) = c(1 - |x|)$ ($c > 0$). The proof reduces the Neumann problem to a Dirichlet string $-y'' = \lambda M^2 q(t)^{-1/2} y$ in normalized mass coordinates ($q = \rho^2$ concave), establishes the upper bound via a Liouville-Prüfer phase comparison and strictness via Ashbaugh-Benguria's Schrödinger gap inequality on Bernstein approximants, localizes any minimizer to a two-ramp tent using the Dirichlet Green representation and a Wronskian $+,-,+$ sign profile, and proves strict monotonicity toward the centered apex via the Riccati phase equation $\theta' = 1 - \sin(2\theta)/(6t)$. By contrast, the symmetric convex densities $\rho_n(x) = (n+1)|x|^n + n^{-2}$ drive $\lambda_2(\rho_n)/\lambda_1(\rho_n)$ to infinity at least linearly in $n$.

**Keywords.** Sturm-Liouville theory, Neumann vibrating string, eigenvalue ratio, concave density, Bessel functions, convex blowup.

**MSC 2020.** 34L15 (primary); 34B24, 49R05 (secondary).

*Version 1.0.1, 2026-12-31. DOI: [10.5281/zenodo.25822996](https://doi.org/10.5281/zenodo.25822996). Research paper. The text is licensed under CC BY 4.0; the accompanying code is MIT-licensed.*

```{=latex}
\newtheorem{proposition}[theorem]{Proposition}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}
```

# Introduction {#sec.intro}

## The question and main results {#sec.results}

Consider the one-dimensional inhomogeneous vibrating string with free ends,
$$-u'' = \lambda \rho(x) u \quad \text{on } (-1, 1), \qquad u'(-1) = u'(1) = 0, \tag{1}$$
where the mass density $\rho$ belongs to the admissible concave cone
$$\mathcal C := \big\{\rho \in C([-1, 1]) : \rho \text{ concave},\ \rho \ge 0 \text{ on } [-1, 1],\ \rho > 0 \text{ on } (-1, 1)\big\}. \tag{2}$$
Notice that **no symmetry hypothesis** is imposed on $\rho \in \mathcal C$, and $\rho$ is permitted to vanish at either or both endpoints $\pm 1$. Because $\rho \in C([-1, 1])$ is strictly positive on $(-1, 1)$, the Rayleigh quotient
$$\mathcal R_\rho(u) = \frac{\int_{-1}^1 |u'(x)|^2\,dx}{\int_{-1}^1 \rho(x) u(x)^2\,dx}$$
on $\big\{u \in H^1((-1, 1)) : \int_{-1}^1 \rho(x) u(x)\,dx = 0\big\}$ has compact embedding $H^1((-1, 1)) \hookrightarrow L^2((-1, 1), \rho\,dx)$ and yields a discrete, simple spectrum of Neumann eigenvalues
$$0 = \lambda_0(\rho) < \lambda_1(\rho) < \lambda_2(\rho) < \dots \to \infty.$$
For a constant density $\rho \equiv c > 0$, the positive modes are $u_k(x) = \cos\big(k\pi(x+1)/2\big)$ with $\lambda_k = k^2\pi^2/(4c)$, so $\lambda_2(\rho)/\lambda_1(\rho) = 4$.

In the clamped Dirichlet case $u(\pm 1) = 0$, Min-Jei Huang [Hua99] proved that concave densities satisfy $\lambda_2/\lambda_1 \ge 4$ with equality for constant densities, reversing the direction of constant-density extremality relative to convex/single-well Schrödinger and string bounds [AB87; AB89; HK06; Kis06]. For the Neumann string (1), concavity reverses the bound once again: $\lambda_2(\rho)/\lambda_1(\rho) \le 4$ holds universally on $\mathcal C$, and the central question is to identify the sharp universal lower bound and its extremizers without assuming symmetry.

```{=latex}
\begin{theorem}[Sharp two-sided concave ratio sandwich]\label{thm:sandwich}
```

Let $\rho \in \mathcal C$. Then the first two positive Neumann eigenvalues of (1) satisfy
$$\left(\frac{j_{2/3, 1}}{j_{-1/3, 1}}\right)^2 = 3.271282991667\dots \le \frac{\lambda_2(\rho)}{\lambda_1(\rho)} \le 4, \tag{3}$$
where $j_{\nu, 1}$ denotes the first positive zero of the Bessel function $J_\nu$ of the first kind. Moreover:

1. Equality on the right ($\lambda_2(\rho)/\lambda_1(\rho) = 4$) holds if and only if $\rho$ is constant on $[-1, 1]$.
2. Equality on the left ($\lambda_2(\rho)/\lambda_1(\rho) = (j_{2/3, 1}/j_{-1/3, 1})^2$) holds if and only if $\rho(x) = c(1 - |x|)$ for some constant $c > 0$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.sandwich
label: PROVED
-->

If one restricts $\mathcal C$ to strictly positive concave densities $\rho > 0$ on $[-1, 1]$, the lower bound $(j_{2/3, 1}/j_{-1/3, 1})^2$ remains a sharp infimum, approached arbitrarily closely by $c(1 - |x|) + \varepsilon$ as $\varepsilon \downarrow 0$, and is attained in the closure $\mathcal C$.

Concavity is essential for both inequalities in Theorem \ref{thm:sandwich}. When concavity is replaced by convexity, the ratio can be arbitrarily large.

```{=latex}
\begin{theorem}[Convex blowup]\label{thm:blowup}
```

For each integer $n \ge 1$, let $\rho_n(x) = (n + 1)|x|^n + n^{-2}$ on $[-1, 1]$. Then $\rho_n$ is smooth on $[-1, 1]\setminus\{0\}$, continuous, even, strictly positive, and convex, and its first two positive Neumann eigenvalues satisfy
$$\lambda_1(\rho_n) \le \frac{n + 3}{n + 1}, \qquad \lambda_2(\rho_n) \ge \left(\frac{2}{n + 2} + \frac{1}{n^2}\right)^{-1} \ge \frac{n}{3}. \tag{4}$$
Consequently, $\lambda_2(\rho_n)/\lambda_1(\rho_n) \ge \frac{n+1}{n+3}\left(\frac{2}{n+2} + \frac{1}{n^2}\right)^{-1} \to \infty$ at least linearly in $n$ as $n \to \infty$ (with the lower bound asymptotic to $n/2$).

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.blowup
label: PROVED
-->

Conversely, if mass is concentrated in a narrow central spike (a non-concave density), $\lambda_2/\lambda_1$ drops below $(j_{2/3, 1}/j_{-1/3, 1})^2$: for example, $\rho(x) = 0.05 + 10 e^{-80 x^2}$ gives finite-grid ratio $\lambda_2/\lambda_1 \approx 2.5615$ ($N = 500$ cells; $2.5617$ by adaptive shooting).

## Relation to earlier work {#sec.related}

Eigenvalue ratios of one-dimensional Sturm-Liouville problems have a long history. Banks [Ban61] obtained upper bounds for individual eigenvalues and fixed-end vibrating systems. Ashbaugh and Benguria [AB87] proved the sharp upper bound $\lambda_2/\lambda_1 \le 4$ and the quantitative gap estimate $4\lambda_1 - \lambda_2 \ge 3\int Q Y_1^4 / \int Y_1^4$ for 1D Schrödinger operators with nonnegative potentials using commutation and Rayleigh-Ritz with the squared ground state, and in [AB89] obtained optimal gap lower bounds for symmetric single-well potentials. Subsequent ratio bounds include Huang and Law [HL96] (regular Sturm-Liouville ratios), Min-Jei Huang [Hua99] ($\lambda_2/\lambda_1 \ge 4$ for clamped Dirichlet strings with concave density), Horváth and Kiss [HK06], Kiss [Kis06], and Hedhly [Hed21] (who obtained upper bounds on the first Dirichlet single-well eigenvalue ratio $\lambda_2/\lambda_1$ for general transition points when the transformed density stays bounded and positive at both ends, whereas higher-index single-well pairs exhibit exceptions noted in [Cho26]; in our mass-coordinate image (6), $q^{-1/2}$ is convex and can diverge at the endpoints, requiring $L^1$ domination and Bernstein regularization). Lavine [Lav94] proved fundamental-gap lower bounds $\lambda_2 - \lambda_1$ for convex potentials, Tourigny [Tou11] surveyed the classical Kac-Krein dual string transformation for inverse spectral problems, and Choi [Cho26] classified higher-index Dirichlet record sets for positive real analytic symmetric single-well strings. None of these works establishes the sharp Neumann concave lower bound $(j_{2/3, 1}/j_{-1/3, 1})^2$ or the asymmetric apex-monotonicity reduction proved here.

# Mass-coordinate reduction and upper bound {#sec.mass}

## Mass-coordinate equivalence {#sec.reduction}

The first step eliminates the zero mode $\lambda_0 = 0$ and removes the $x$-coordinate derivative boundary conditions cleanly.

```{=latex}
\begin{lemma}[Mass-coordinate Dirichlet reduction]\label{lem:mass}
```

Let $\rho \in \mathcal C$ with total mass $M := \int_{-1}^1 \rho(x)\,dx > 0$. Define the cumulative mass coordinate
$$t(x) := \frac{1}{M}\int_{-1}^x \rho(\xi)\,d\xi \in [0, 1], \qquad q(t(x)) := \rho(x)^2. \tag{5}$$
Then:

1. $t : [-1, 1] \to [0, 1]$ is a strictly increasing homeomorphism and a $C^1$-diffeomorphism $(-1, 1) \to (0, 1)$.
2. The function $q \in C([0, 1])$ is concave, satisfies $q > 0$ on $(0, 1)$ and $q(t) \ge \big(\max_{[0,1]} q\big)\min(t, 1-t)$, so $q^{-1/2} \in L^1((0, 1))$.
3. The positive Neumann spectrum $\{\lambda_k(\rho)\}_{k \ge 1}$ of (1) coincides identically (with multiplicity) with the Dirichlet spectrum $\{\mu_k(q)\}_{k \ge 1}$ of
   $$-y''(t) = \lambda M^2 q(t)^{-1/2} y(t) \quad \text{on } (0, 1), \qquad y(0) = y(1) = 0, \tag{6}$$
   via the correspondence $y(t(x)) = u'(x)$ and $u(x) = -(\lambda M)^{-1} y'(t(x))$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.mass
label: PROVED
-->

*Proof of Lemma \ref{lem:mass}.* Since $\rho \in C([-1, 1])$ and $\rho > 0$ on $(-1, 1)$, $t'(x) = \rho(x)/M > 0$ on $(-1, 1)$, establishing (1). For $t \in (0, 1)$, the left and right derivatives of $q$ satisfy
$$q'_\pm(t) = \frac{2\rho(x)\rho'_\pm(x)}{\rho(x)/M} = 2M\rho'_\pm(x).$$
Because $\rho$ is concave and $x(t)$ is strictly increasing, $q'_+$ and $q'_-$ are nonincreasing on $(0, 1)$, so $q$ is concave on $[0, 1]$. Let $t_m \in [0, 1]$ attain $\max_{[0, 1]} q = q(t_m) > 0$ (which may be an endpoint, as for $q(t) = t$). Whenever $t_m > 0$, concavity and $q(0) \ge 0$ give $q(t) \ge q(t_m)(t/t_m) \ge q(t_m)t$ on $[0, t_m]$; whenever $t_m < 1$, concavity and $q(1) \ge 0$ give $q(t) \ge q(t_m)(1-t)/(1-t_m) \ge q(t_m)(1-t)$ on $[t_m, 1]$. Hence $q(t) \ge q(t_m)\min(t, 1-t)$ for all $t \in [0, 1]$, and $q^{-1/2}(t) \le q(t_m)^{-1/2}\min(t, 1-t)^{-1/2} \in L^1((0, 1))$, proving (2).

For (3), if $u$ solves (1) with $\lambda > 0$, then $u \in C^1([-1, 1]) \cap H^2((-1, 1))$ with $u'(\pm 1) = 0$. Setting $y(t(x)) := u'(x)$ gives $y \in C([0, 1])$ with $y(0) = y(1) = 0$, and on $(0, 1)$ we have
$$y'(t) = \frac{u''(x)}{t'(x)} = \frac{-\lambda \rho(x) u(x)}{\rho(x)/M} = -\lambda M u(x),$$
and differentiating once more yields
$$y''(t) = -\lambda M \frac{u'(x)}{\rho(x)/M} = -\lambda M^2 q(t)^{-1/2} y(t).$$
Since $q^{-1/2} \in L^1((0, 1))$ and $y$ is bounded, $y'' \in L^1((0, 1))$, so $y \in H^1_0((0, 1)) \cap C^1([0, 1])$ solves (6). Conversely, if $y \in H^1_0((0, 1))$ is a weak solution of (6) for $\lambda > 0$, then $y'' \in L^1((0, 1))$ implies $y \in C^1([0, 1])$, and setting $u(x) := -(\lambda M)^{-1} y'(t(x))$ gives $u \in C([-1, 1])$ with distributional derivative $u'(x) = -(\lambda M)^{-1} y''(t(x)) (\rho(x)/M) = y(t(x))$ on $(-1, 1)$. Hence $u \in C^1([-1, 1])$ with $u'(\pm 1) = y(0) = y(1) = 0$ and $-u''(x) = -y'(t(x))(\rho(x)/M) = \lambda \rho(x) u(x)$, establishing a bijection between positive Neumann eigenfunctions of (1) and Dirichlet eigenfunctions of (6). $\square$

Conversely, for any concave $q \in C([0, 1])$ with $q > 0$ on $(0, 1)$, integrating $dx/dt = M/\sqrt{q(t)}$ and choosing $M = 2/\int_0^1 q(t)^{-1/2}\,dt$ recovers a unique density $\rho \in \mathcal C$ on $[-1, 1]$ satisfying $\rho'(x) = q'(t)/(2M)$ nonincreasing. In particular, an affine segment of $q$ corresponds to a linear ramp of $\rho$ in $x$, and a single-corner tent in $q$ corresponds to a two-ramp tent in $\rho$.

## Liouville-Prüfer upper bound {#sec.upper}

We now prove $\lambda_2(\rho)/\lambda_1(\rho) \le 4$ for every $\rho \in \mathcal C$, with strict inequality whenever $\rho$ is nonconstant.

```{=latex}
\begin{proposition}[Concave upper bound]\label{prop:upper}
```

For every $\rho \in \mathcal C$, $\lambda_2(\rho)/\lambda_1(\rho) \le 4$, with equality if and only if $\rho$ is constant on $[-1, 1]$.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop.upper
label: PROVED
-->

*Proof of Proposition \ref{prop:upper}.* By Lemma \ref{lem:mass} and scale invariance of $\lambda_2/\lambda_1$, we analyze (6) for concave $q \in C([0, 1])$ with $q > 0$ on $(0, 1)$, normalized to $\max_{[0, 1]} q = 1$, absorbing $M^2$ into the spectral parameter $\tilde\lambda := \lambda M^2$ (still written $\lambda$ below).

*Step 1: Smooth positive case.* Assume first that $q \in C^2([0, 1])$ with $q > 0$ and $q'' \le 0$ on $[0, 1]$. Perform the Liouville change of variables
$$s(t) = \int_0^t q(\tau)^{-1/4}\,d\tau \in [0, S], \qquad S := \int_0^1 q(\tau)^{-1/4}\,d\tau, \qquad y(t) = q(t)^{1/8} Y(s).$$
A direct computation gives
$$-Y''(s) + Q(s) Y(s) = \lambda Y(s) \quad \text{on } (0, S), \qquad Y(0) = Y(S) = 0, \tag{7}$$
where the potential is
$$Q(s) = -q(t)^{3/8} \frac{d^2}{dt^2}\big(q(t)^{1/8}\big) = \frac{7}{64} q(t)^{-3/2} q'(t)^2 - \frac{1}{8} q(t)^{-1/2} q''(t) \ge 0. \tag{8}$$
Notice that both terms in (8) are pointwise nonnegative because $q > 0$ and $q'' \le 0$.

For $k = \sqrt{\lambda} > 0$, define the Prüfer angle $\theta(s; k)$ by $\theta(0; k) = 0$ and $\tan\theta(s; k) = k Y(s)/Y'(s)$ (continuously unwrapped along $Y(0) = 0, Y'(0) = 1$). Then $\theta$ satisfies
$$\theta'(s; k) = k - \frac{Q(s)}{k}\sin^2\theta(s; k), \qquad \theta(0; k) = 0. \tag{9}$$
Differentiating (9) with respect to $k$ gives $\partial_s(\partial_k \theta) + \frac{Q(s)}{k}\sin(2\theta)\partial_k\theta = 1 + \frac{Q(s)}{k^2}\sin^2\theta \ge 1$ with $\partial_k\theta(0; k) = 0$, so $\theta(S; k)$ is strictly increasing in $k$, and the $m$-th Dirichlet eigenvalue $\lambda_m = k_m^2$ is uniquely characterized by $\theta(S; k_m) = m\pi$. Setting $\theta_1(s) := \theta(s; k_1)$ and $\psi(s) := \theta(s; 2k_1) - 2\theta_1(s)$, we have $\psi(0) = 0$ and, using the elementary trigonometric identity $4\sin^2 a - \sin^2(2a) = 4\sin^4 a$ (verified in Lean 4 as `four_sin_sq_sub_sin_two_sq`),
$$\psi'(s) + m(s)\psi(s) = \frac{2Q(s)}{k_1}\sin^4\theta_1(s) \ge 0, \qquad |m(s)| \le \frac{Q(s)}{2k_1}, \tag{10}$$
where $m(s) := \frac{Q(s)}{2k_1}\frac{\sin^2\theta(s; 2k_1) - \sin^2(2\theta_1(s))}{\theta(s; 2k_1) - 2\theta_1(s)}$ (with $m(s) = \frac{Q(s)}{2k_1}\sin(4\theta_1(s))$ when $\psi(s) = 0$) is bounded since $|\frac{d}{du}\sin^2 u| = |\sin(2u)| \le 1$. By the integrating-factor formula $\psi(s) = \int_0^s \exp\big(-\int_\tau^s m(\sigma)\,d\sigma\big)\frac{2Q(\tau)}{k_1}\sin^4\theta_1(\tau)\,d\tau \ge 0$, we obtain $\theta(S; 2k_1) \ge 2\theta_1(S) = 2\pi = \theta(S; k_2)$, whence $k_2 \le 2k_1$, i.e. $\lambda_2/\lambda_1 \le 4$.

Moreover, by the Ashbaugh-Benguria Schrödinger inequality [AB87, eq. (1)] applied to (7) with $Q \ge 0$, the first two Dirichlet eigenvalues satisfy
$$4\lambda_1 - \lambda_2 \ge \frac{3\int_0^S Q(s) Y_1(s)^4\,ds}{\int_0^S Y_1(s)^4\,ds}. \tag{10a}$$

*Step 2: General concave $q$ and strict inequality when nonconstant.* For arbitrary concave $q \in C([0, 1])$ with $\max_{[0, 1]} q = 1$ and $q > 0$ on $(0, 1)$, introduce the Bernstein polynomial approximants
$$q_m(t) := \sum_{j=0}^m \binom{m}{j} t^j (1 - t)^{m - j} q(j/m) + \frac{1}{m}, \qquad m \ge 1.$$
Because $q$ is concave on $[0, 1]$, each $q_m \in C^\infty([0, 1])$ is concave ($q_m'' \le 0$), satisfies $q_m \ge 1/m > 0$ and $q_m \to q$ uniformly on $[0, 1]$ (with $\max_{[0,1]} q_m \to \max_{[0,1]} q = 1$), and therefore obeys the uniform chord bound $q_m(t) \ge (\max_{[0,1]} q_m)\min(t, 1-t) \ge \frac{1}{2}\min(t, 1-t)$ for all large $m$ by Lemma \ref{lem:mass}(2) applied to $q_m$. By dominated convergence, $q_m^{-1/2} \to q^{-1/2}$ in $L^1((0, 1))$, so the compact inverse operators $T_m = (-\Delta_D)^{-1/2} q_m^{-1/2} (-\Delta_D)^{-1/2}$ on $L^2((0, 1))$ converge in operator norm to $T = (-\Delta_D)^{-1/2} q^{-1/2} (-\Delta_D)^{-1/2}$ (using $\|f\|_\infty \le \|f'\|_2$ on $H^1_0((0, 1))$). Thus $\lambda_j(q_m) \to \lambda_j(q)$ for $j = 1, 2$, yielding $\lambda_2(q)/\lambda_1(q) \le 4$.

Now suppose $q$ is nonconstant, and fix an interior interval $[t_1, t_2] \subset (0, 1)$ with $q(t_1) \neq q(t_2)$. Normalize the first Dirichlet eigenfunction $y_{1, m}$ of (6) for $q_m$ by fixed initial slope $y_{1, m}(0) = 0$, $y_{1, m}'(0) = 1$, and $y_1$ for $q$ likewise. From the Volterra integral equation
$$y_{1, m}(t) = t - \lambda_1(q_m) \int_0^t (t - \tau) q_m(\tau)^{-1/2} y_{1, m}(\tau)\,d\tau$$
and uniform $L^1$ convergence $q_m^{-1/2} \to q^{-1/2}$, Gronwall's lemma gives $y_{1, m} \to y_1$ in $C^1([0, 1])$ (and $|y_{1, m}(t)| \le C_0 \min(t, 1-t)$ uniformly). Transforming (10a) back to $t \in [0, 1]$ via $ds = q_m(t)^{-1/4}\,dt$ and $Y_{1, m}(s) = q_m(t)^{-1/8} y_{1, m}(t)$, the denominator is
$$\int_0^{S_m} Y_{1, m}(s)^4\,ds = \int_0^1 q_m(t)^{-3/4} y_{1, m}(t)^4\,dt,$$
which stays uniformly bounded above by $\int_0^1 2^{3/4} C_0^4 \min(t, 1-t)^{13/4}\,dt < \infty$ and converges to $\int_0^1 q(t)^{-3/4} y_1(t)^4\,dt \in (0, \infty)$. For the numerator, because both terms of $Q_m$ in (8) are nonnegative and $q_m \le 2$ on $[0, 1]$, we have $y_1 \ge c_2 > 0$ on $[t_1, t_2]$ (hence $y_{1, m} \ge c_2/2$ for large $m$) and Cauchy-Schwarz yields
$$\int_0^{S_m} Q_m(s) Y_{1, m}(s)^4\,ds \ge \frac{7}{64} \int_{t_1}^{t_2} q_m(t)^{-9/4} q_m'(t)^2 y_{1, m}(t)^4\,dt \ge \frac{7 \cdot 2^{-9/4} (c_2/2)^4}{64(t_2 - t_1)} \big(q_m(t_2) - q_m(t_1)\big)^2.$$
Passing $m \to \infty$ in (10a) gives $4\lambda_1(q) - \lambda_2(q) \ge \frac{21 \cdot 2^{-9/4} (c_2/2)^4 (q(t_2) - q(t_1))^2}{64(t_2 - t_1)\int_0^1 q^{-3/4} y_1^4\,dt} > 0$, so $\lambda_2(q)/\lambda_1(q) < 4$. Conversely, if $\rho$ is constant, $\lambda_2/\lambda_1 = 4$. $\square$

# Variational tent uniqueness {#sec.tent}

## Existence of a concave minimizer {#sec.existence}

Let $\mathcal Q := \big\{q \in C([0, 1]) : q \text{ concave},\ \max_{[0, 1]} q = 1,\ q \ge 0 \text{ on } [0, 1]\big\}$. Since every $q \in \mathcal Q$ satisfies $q(t) \ge \min(t, 1-t)$, the family $\mathcal Q$ is equicontinuous on any compact subinterval $[\delta, 1-\delta] \subset (0, 1)$ (by concavity, $|q'_\pm(t)| \le \delta^{-1}$ on $[\delta, 1-\delta]$) and bounded in $C([0, 1])$. Let $\{q_k\} \subset \mathcal Q$ be a minimizing sequence for $\lambda_2(q)/\lambda_1(q)$ in (6) (with $M$ absorbed into $\lambda$), and let $t_{m,k} \in [0, 1]$ attain $q_k(t_{m,k}) = 1$. By Arzelà-Ascoli and a diagonal argument, passing to a subsequence we obtain $t_{m,k} \to t_\infty \in [0, 1]$ and a concave function $q_*$ on $(0, 1)$ with $q_*(t) \ge \min(t, 1-t)$ such that $q_k \to q_*$ locally uniformly on $(0, 1)$. Note that if $t_\infty \in (0, 1)$, then $q_*(t_\infty) = 1$; if $t_\infty = 0$, then $q_k(t) \ge (1-t)/(1-t_{m,k})$ on $[t_{m,k}, 1]$ yields $q_*(t) \ge 1 - t$ on $(0, 1)$, so $\sup_{(0,1)} q_* = 1$; and symmetrically if $t_\infty = 1$, $q_*(t) \ge t$ gives $\sup_{(0,1)} q_* = 1$. Extending $q_*$ to $[0, 1]$ by its one-sided limits $q_*(0) = \lim_{t \to 0^+} q_*(t)$ and $q_*(1) = \lim_{t \to 1^-} q_*(t)$ yields $q_* \in \mathcal Q$ (resetting endpoint values does not alter the $L^1$ weight $q_*^{-1/2}$). By dominated convergence against $\min(t, 1-t)^{-1/2} \in L^1((0, 1))$, $q_k^{-1/2} \to q_*^{-1/2}$ in $L^1((0, 1))$, so the compact inverse operators converge in operator norm and $\lambda_2(q_*)/\lambda_1(q_*) = \inf_{q \in \mathcal Q} \lambda_2(q)/\lambda_1(q)$.

## Green-function variation and Wronskian sign profile {#sec.green}

At the minimizer $q = q_* \in \mathcal Q$, let $y_1, y_2 \in C^1([0, 1])$ be the first two Dirichlet eigenfunctions of $-y'' = \lambda q^{-1/2} y$ on $(0, 1)$, normalized by
$$\int_0^1 q(t)^{-1/2} y_i(t)^2\,dt = 1 \qquad (i = 1, 2), \tag{11}$$
and oriented so that $y_1 > 0$ on $(0, 1)$ and $y_2 > 0$ on $(0, t_0)$, $y_2 < 0$ on $(t_0, 1)$, where $t_0 \in (0, 1)$ is the unique interior zero of $y_2$. Define the variational kernel
$$D(t) := \frac{y_2(t)^2 - y_1(t)^2}{2 q(t)^{3/2}}, \qquad t \in (0, 1). \tag{12}$$
Because $y_i \in C^1([0, 1])$ with $y_i(0) = y_i(1) = 0$ and $q(t) \ge \min(t, 1-t)$, we have $|D(t)| \le C \min(t, 1-t)^{1/2}$, so $D \in L^1((0, 1))$ and $D$ is continuous on $(0, 1)$.

```{=latex}
\begin{lemma}[Variational inequality and Wronskian profile]\label{lem:variation}
```

At the minimizer $q \in \mathcal Q$:

1. For every bounded concave perturbation $h \in C([0, 1])$ such that $q + \delta h$ is concave and nonnegative for small $\delta > 0$, $\int_0^1 h(t) D(t)\,dt \ge 0$. Moreover, $\int_0^1 q(t) D(t)\,dt = 0$.
2. There exist $0 \le a < t_0 < b \le 1$ (with at least one of $a > 0$ or $b < 1$) such that $D > 0$ on $(0, a) \cup (b, 1)$ and $D < 0$ on $(a, b)$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.variation
label: PROVED
-->

*Proof of Lemma \ref{lem:variation}.* Let $h \in C([0, 1])$ be bounded and concave such that $q + \delta_0 h \ge 0$ on $[0, 1]$ for some $\delta_0 > 0$. For $0 < \delta \le \delta_0/2$, convexity gives $q + \delta h = (1 - \delta/\delta_0) q + (\delta/\delta_0)(q + \delta_0 h) \ge \frac{1}{2} q$ on $[0, 1]$, so $w_\delta := (q + \delta h)^{-1/2}$ satisfies
$$\left|\frac{w_\delta(t) - w_0(t)}{\delta}\right| \le \frac{|h(t)|}{\min(q(t), q(t)+\delta h(t))^{3/2}} \le 2^{3/2} \|h\|_\infty q(t)^{-3/2}.$$
Because every $u, v \in H^1_0((0, 1))$ satisfies $|u(t) v(t)| \le \min(t, 1-t) \|u'\|_2 \|v'\|_2$ (by Cauchy-Schwarz from $0$ and $1$) and $q(t) \ge \min(t, 1-t)$, the quadratic-form difference quotient is uniformly dominated by $2^{3/2}\|h\|_\infty \min(t, 1-t)^{-1/2} \|u'\|_2 \|v'\|_2 \in L^1((0, 1))$. Hence the compact self-adjoint operators $T_\delta = (-\Delta_D)^{-1/2} w_\delta (-\Delta_D)^{-1/2}$ satisfy $(T_\delta - T_0)/\delta \to T'$ in operator norm, where $\langle (-\Delta_D)^{1/2} u, T' (-\Delta_D)^{1/2} v\rangle = -\frac{1}{2}\int_0^1 h(t) q(t)^{-3/2} u(t) v(t)\,dt$ (with $h q^{-3/2} y_i^2 \in L^1$ since $|y_i(t)| \le C \min(t, 1-t)$). Since $\mu_i = 1/\lambda_i$ are simple isolated eigenvalues of $T_0$, simple-eigenvalue perturbation gives
$$\left.\frac{d}{d\delta}\right|_{\delta=0^+} \log \frac{\lambda_2(q + \delta h)}{\lambda_1(q + \delta h)} = \int_0^1 h(t) \frac{y_2(t)^2 - y_1(t)^2}{2 q(t)^{3/2}}\,dt = \int_0^1 h(t) D(t)\,dt \ge 0.$$
Taking $h = q$ scales the problem without changing $\lambda_2/\lambda_1$, and directly from (11)-(12), $\int_0^1 q D = \frac{1}{2}\int_0^1 q^{-1/2}(y_2^2 - y_1^2) = 0$, proving (1).

For (2), define the Wronskian $\widetilde W(t) := y_2'(t) y_1(t) - y_2(t) y_1'(t)$. Then $\widetilde W(0) = \widetilde W(1) = 0$ and
$$\widetilde W'(t) = y_2''(t) y_1(t) - y_2(t) y_1''(t) = -(\lambda_2 - \lambda_1) q(t)^{-1/2} y_1(t) y_2(t).$$
On $(0, t_0)$, $y_1 > 0$ and $y_2 > 0$, so $\widetilde W' < 0$, which forces $\widetilde W(t) < 0$ on $(0, t_0]$. On $(t_0, 1)$, $y_1 > 0$ and $y_2 < 0$, so $\widetilde W' > 0$, which forces $\widetilde W(t) < 0$ on $[t_0, 1)$ since $\widetilde W(1) = 0$. Therefore $(y_2/y_1)' = \widetilde W / y_1^2 < 0$ everywhere on $(0, 1)$, so $R(t) := y_2(t)/y_1(t)$ is strictly decreasing on $(0, 1)$ with $R(0^+) = y_2'(0)/y_1'(0) > 0$, $R(t_0) = 0$, and $R(1^-) = y_2'(1)/y_1'(1) < 0$. Setting $a \in [0, t_0)$ to be the unique point where $R(a) = 1$ (or $a = 0$ if $R(0^+) \le 1$) and $b \in (t_0, 1]$ to be the unique point where $R(b) = -1$ (or $b = 1$ if $R(1^-) \ge -1$), the identity $D = \frac{y_1^2}{2q^{3/2}}(R^2 - 1)$ gives $D > 0$ on $(0, a) \cup (b, 1)$ and $D < 0$ on $(a, b)$. If both $a = 0$ and $b = 1$, then $|R| < 1$ on $(0, 1)$, contradicting $\int_0^1 q^{-1/2}(y_2^2 - y_1^2) = 0$. $\square$

Let $G(t, \alpha) := \min(t, \alpha) - t \alpha$ be the Dirichlet Green function on $[0, 1]$, and define
$$F(\alpha) := \int_0^1 G(t, \alpha) D(t)\,dt, \qquad \alpha \in [0, 1]. \tag{13}$$
Since $G(\cdot, \alpha)$ is nonnegative and concave on $[0, 1]$ with $G(0, \alpha) = G(1, \alpha) = 0$, Lemma \ref{lem:variation}(1) gives $F(\alpha) \ge 0$ for all $\alpha \in [0, 1]$, while $F(0) = F(1) = 0$ and $F''(\alpha) = -D(\alpha)$ on $(0, 1)$.

```{=latex}
\begin{proposition}[Tent characterization of the minimizer]\label{prop:tent}
```

Any minimizer $q \in \mathcal Q$ is either a centered or skew two-ramp tent $q(t) = \min\big(t/t_*, (1-t)/(1-t_*)\big)$ for some $t_* \in (0, 1)$, or a limiting one-sided affine ramp $q(t) = t$ or $q(t) = 1 - t$.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop.tent
label: PROVED
-->

*Proof of Proposition \ref{prop:tent}.* On any compact interior interval $[a_j, b_j] \subset (0, 1)$ ($a_j \downarrow 0$, $b_j \uparrow 1$), $q$ is concave and Lipschitz, so integrating by parts against the Dirichlet Green kernel $G_{[a_j, b_j]}(t, \alpha)$ yields $q(t) = q(a_j)\frac{b_j - t}{b_j - a_j} + q(b_j)\frac{t - a_j}{b_j - a_j} + \int_{(a_j, b_j)} G_{[a_j, b_j]}(t, \alpha)\,d\mu(\alpha)$, where $\mu = -q''$ is a nonnegative Radon measure on $(0, 1)$. Because $0 \le G_{[a_j, b_j]}(t, \alpha) \uparrow G(t, \alpha)$ pointwise on $(0, 1)^2$ and $q \in C([0, 1])$, monotone convergence gives the exact Green representation
$$q(t) = q(0)(1 - t) + q(1) t + \int_{(0, 1)} G(t, \alpha)\,d\mu(\alpha), \qquad t \in [0, 1], \tag{14}$$
even if $\mu((0, 1)) = \infty$. By Tonelli's theorem applied to (14), $\int_{(0, 1)} G(t, \alpha)\,d\mu(\alpha) = q(t) - q(0)(1-t) - q(1) t \le q(t)$, whence
$$\int_0^1 \int_{(0, 1)} G(t, \alpha) |D(t)|\,d\mu(\alpha)\,dt \le \int_0^1 q(t) |D(t)|\,dt \le \|D\|_1 < \infty.$$
Fubini's theorem therefore applies unconditionally in $\int_0^1 q(t) D(t)\,dt = 0$, giving
$$0 = q(0)\int_0^1 (1 - t) D(t)\,dt + q(1)\int_0^1 t D(t)\,dt + \int_{(0, 1)} F(\alpha)\,d\mu(\alpha). \tag{15}$$
Notice that $F'(0^+) = \int_0^1 (1-t) D(t)\,dt$ and $F'(1^-) = -\int_0^1 t D(t)\,dt$. Because $F \ge 0$ and $F(0) = F(1) = 0$, we have $F'(0^+) \ge 0$ and $-F'(1^-) \ge 0$, so all three terms on the right-hand side of (15) are nonnegative and must vanish individually:
$$q(0) F'(0^+) = 0, \qquad q(1) F'(1^-) = 0, \qquad \int_{(0, 1)} F(\alpha)\,d\mu(\alpha) = 0.$$
By Lemma \ref{lem:variation}(2) and $-F'' = D$, $F$ is strictly concave on $[0, a]$, strictly convex on $[a, b]$, and strictly concave on $[b, 1]$. By the Lean-verified chord theorem `tent_support_unique`, if $F$ has any interior zero $z_1 \in (0, 1)$, then $0 < a$, $b < 1$, and $z_1$ is the unique interior zero of $F$. Moreover, since $a > 0$, $F$ is strictly concave on $[0, a]$ with $F(0) = 0$ and $F \ge 0$, which forces $F'(0^+) > 0$ and hence $q(0) = 0$; symmetrically $b < 1$ forces $F'(1^-) < 0$ and hence $q(1) = 0$. Therefore $\mathrm{supp}(\mu) = \{z_1\}$ (since $\mu \equiv 0$ with $q(0)=q(1)=0$ is impossible for $q \in \mathcal Q$), making $q$ a two-ramp tent with apex $z_1 \in (0, 1)$.

If instead $F > 0$ everywhere on $(0, 1)$, then $\mu = 0$, so $q$ is affine on $[0, 1]$. By Lemma \ref{lem:variation}(2), at least one of $a > 0$ or $b < 1$ holds, forcing at least one of $q(0) = 0$ or $q(1) = 0$. Since $\max_{[0,1]} q = 1$, $q$ is the one-sided ramp $q(t) = t$ or $q(t) = 1 - t$. $\square$

# Riccati phase ODE and apex monotonicity {#sec.apex}

By Lemma \ref{lem:mass} and Proposition \ref{prop:tent}, any minimizer in $\mathcal C$ is (up to constant scale and reflection) a two-ramp density on an interval of normalized length $1$, say $[0, 1]$, with apex at $l \in (0, 1/2]$ and right length $r = 1 - l \in [1/2, 1)$:
$$\rho_l(x) = \begin{cases} x / l, & 0 \le x \le l, \\ (1 - x) / r, & l \le x \le 1, \end{cases} \tag{16}$$
together with the limiting one-sided ramp $1 - x$ as $l \to 0^+$ (isospectral by reflection to $\rho_0(x) = x$).

## Bessel solutions and Riccati phase matching {#sec.bessel}

On the left ramp $[0, l]$, $-u'' = \lambda (x/l) u$ with $u'(0) = 0$. Setting $k := \frac{2}{3}\sqrt{\lambda} > 0$ and $z(x) := \frac{2}{3}\sqrt{\lambda/l}\, x^{3/2} = k l (x/l)^{3/2}$, the regular solution satisfying $u'(0) = 0$ is proportional to $p(z) := z^{1/3} J_{-1/3}(z)$, and setting $q_B(z) := z^{1/3} J_{2/3}(z)$, both $p$ and $q_B$ extend as entire functions to $\mathbb R$ via the Bessel power series (with $p(0) = 2^{1/3}/\Gamma(2/3) > 0$ and $q_B(0) = 0$). Using $p'(z) = -q_B(z)$ and noting $z'(l) = \sqrt{\lambda}$, the boundary values at the apex $x = l$ are
$$\big(u(l),\, -u'(l)/\sqrt{\lambda}\big) = C_L \big(p(kl),\, q_B(kl)\big).$$
Reflecting the right ramp $[l, 1]$ via $x \mapsto 1 - x$ reverses the sign of $u'(l)$, giving
$$\big(u(l),\, +u'(l)/\sqrt{\lambda}\big) = C_R \big(p(kr),\, q_B(kr)\big).$$
Matching $(u, u')$ at $x = l$ yields the nonsingular Wronskian/determinant equation
$$p(kl) q_B(kr) + q_B(kl) p(kr) = 0. \tag{17}$$

Define the continuous phase angle $\theta(t)$ for $t \ge 0$ by $\theta(0) = 0$ and $(p(t), q_B(t)) = R_B(t)(\cos\theta(t), \sin\theta(t))$ with $R_B(t) = \sqrt{p(t)^2 + q_B(t)^2}$. Because $(p, q_B)$ solves the linear system $p' = -q_B$, $q_B' = p - q_B/(3t)$ (for $t > 0$, from $(t^{2/3}J_{2/3}(t))' = t^{2/3}J_{-1/3}(t)$) with initial data $(p(0), q_B(0)) = (p(0), 0) \neq (0, 0)$ and $\big(R_B^2\big)' = -2 q_B^2/(3t)$ implies $R_B(t) > 0$ for all $t \ge 0$ (if $R_B(t_0) = 0$ at $t_0 > 0$, uniqueness for the regular-singular system forces $p \equiv q_B \equiv 0$, impossible), $\theta$ is smooth and satisfies the Riccati phase ODE
$$\theta'(t) = \frac{q_B' p - p' q_B}{p^2 + q_B^2} = 1 - \frac{\sin(2\theta(t))}{6t}, \qquad \theta(0) = 0, \qquad \theta'(0) = \frac{3}{4}. \tag{18}$$
At any first point $t_0 > 0$ where $\theta'(t_0) = 0$, we would have $\sin(2\theta(t_0)) = 6t_0 > 0$ and $\theta''(t_0) = \sin(2\theta(t_0))/(6t_0^2) = 1/t_0 > 0$, which is impossible; thus $\theta'(t) > 0$ for all $t > 0$. Furthermore $\theta'(t) \ge 1 - \frac{1}{6t}$ implies $\theta(t) \to \infty$ as $t \to \infty$. Consequently, $\theta$ strictly increases from $0$ to $\infty$, taking the values $\theta(j_{-1/3, 1}) = \pi/2$ and $\theta(j_{2/3, 1}) = \pi$, and (17) reads $R_B(kl) R_B(kr) \sin(\theta(kl) + \theta(kr)) = 0$, which is equivalent (even at zeros of $J_{-1/3}$) to
$$\theta(k_n l) + \theta(k_n r) = n\pi \qquad (n = 1, 2, \dots). \tag{19}$$
At the centered tent $l = r = 1/2$, (19) gives $\theta(k_1/2) = \pi/2$ and $\theta(k_2/2) = \pi$, so $k_1 = 2j_{-1/3, 1}$, $k_2 = 2j_{2/3, 1}$, and
$$\frac{\lambda_2(\rho_{1/2})}{\lambda_1(\rho_{1/2})} = \left(\frac{k_2}{k_1}\right)^2 = \left(\frac{j_{2/3, 1}}{j_{-1/3, 1}}\right)^2 = 3.271282991667156\dots$$
At the one-sided ramp $l = 0$, $r = 1$ (corresponding to $\rho_0(x) = x$ on $[0, 1]$, or $\rho(x) = 1 - x$ up to reflection), (19) gives $k_1 = j_{2/3, 1}$ and $k_2 = j_{2/3, 2}$, yielding $(j_{2/3, 2}/j_{2/3, 1})^2 = 3.742447\dots$

## Monotonicity of the phase auxiliary and apex decrease {#sec.monotonicity}

```{=latex}
\begin{proposition}[Strict decrease toward the centered apex]\label{prop:apex}
```

Define $h(t) := \frac{\sin(2\theta(t))}{2t}$ for $t > 0$, with $h(0^+) = 3/4$. Then:

1. $h$ is strictly decreasing on $(0, j_{-1/3, 1})$.
2. For each $n \ge 1$ and $l \in (0, 1/2)$, the phase-matched wavenumber $k_n(l)$ solving (19) satisfies
   $$\frac{\partial_l k_n(l)}{k_n(l)} = \frac{h(k_n(l) l)}{3 r}, \qquad r = 1 - l. \tag{20}$$
3. The ratio $\lambda_2(\rho_l)/\lambda_1(\rho_l) = (k_2(l)/k_1(l))^2$ is strictly decreasing on $(0, 1/2)$, attaining its unique minimum $(j_{2/3, 1}/j_{-1/3, 1})^2$ at $l = 1/2$.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop.apex
label: PROVED
-->

*Proof of Proposition \ref{prop:apex}.* For (1), let $T = j_{-1/3, 1}$. On $(0, T)$, we have $0 < \theta(t) < \pi/2$ and $\theta'(t) = 1 - h(t)/3 > 0$. Differentiating $2t h(t) = \sin(2\theta(t))$ gives $t h'(t) = (1 - h(t)/3)\cos(2\theta(t)) - h(t)$, and differentiating once more yields
$$t h''(t) + \left(2 + \frac{\cos(2\theta(t))}{3}\right) h'(t) = -2\big(\theta'(t)\big)^2 \sin(2\theta(t)) < 0 \quad \text{on } (0, T). \tag{21}$$
From the Bessel power series, $p$, $q_B$, and hence $\theta(t)$ and $h(t)$ are analytic on a neighborhood of $0$, so differentiating the small-$t$ Taylor expansion of (18) yields $\theta(t) = \frac{3}{4}t + \frac{9}{320}t^3 + O(t^5)$ and $h(t) = \frac{3}{4} - \frac{81}{320}t^2 + O(t^4)$, whence $h'(t) < 0$ on an initial interval $(0, \delta)$. By (21), at any first zero $t_* \in (0, T)$ of $h'$, we would have $h''(t_*) \ge 0$ from the left yet $t_* h''(t_*) < 0$ from (21), a contradiction. Thus $h' < 0$ on $(0, T)$, formalized in Lean 4 as `phase_drop` (with the initial sign $h' < 0$ on $(0, \delta)$ and phase bounds supplied by the analytic argument above).

For (2), differentiating (19) with respect to $l$ ($r = 1-l$, $v = \partial_l k_n$) and setting $s := \sin(2\theta(k_n l))$, note that $\theta(k_n r) = n\pi - \theta(k_n l)$ implies $\sin(2\theta(k_n r)) = -s$. Hence $A := \theta'(k_n l) = 1 - s/(6 k_n l) > 0$ and $B := \theta'(k_n r) = 1 + s/(6 k_n r) > 0$ satisfy
$$A(l v + k_n) + B(r v - k_n) = 0.$$
Because $A l + B r = l + r = 1$ identically, solving for $v$ yields $v/k_n = B - A = s/(6 k_n l r) = h(k_n l)/(3r)$, formalized in Lean 4 as `apex_log_rate`.

For (3), let $l \in (0, 1/2)$, so $l < r$. Since $\theta$ is strictly increasing and $\theta(k_1 l) + \theta(k_1 r) = \pi$, we have $\theta(k_1 l) < \pi/2$, hence $0 < k_1 l < j_{-1/3, 1}$ and $h(k_1 l) > 0$. Likewise $\theta(k_2 l) + \theta(k_2 r) = 2\pi$ implies $\theta(k_2 l) < \pi$. Either $\theta(k_2 l) \in [\pi/2, \pi)$, in which case $\sin(2\theta(k_2 l)) \le 0$ and $h(k_2 l) \le 0 < h(k_1 l)$; or $\theta(k_2 l) \in (0, \pi/2)$, in which case $0 < k_1 l < k_2 l < j_{-1/3, 1}$ and part (1) gives $h(k_2 l) < h(k_1 l)$. Thus $h(k_2 l) < h(k_1 l)$ for all $l \in (0, 1/2)$. By (20) and `apex_ratio_decreasing` in Lean 4, $(k_2/k_1)^2$ is strictly decreasing on $(0, 1/2)$ and extends continuously to $l = 0$ and $l = 1/2$, uniquely minimized at $l = 1/2$. $\square$

Figure \ref{fig:apex} displays the monotone decrease of the eigenvalue ratio for asymmetric two-ramp tents as the apex approaches the midpoint, together with the strictly decreasing phase auxiliary on the fundamental Bessel interval.

![Left: eigenvalue ratio $\lambda_2(\rho_l)/\lambda_1(\rho_l)$ versus normalized left ramp length $0 < l \le 1/2$, decreasing strictly inside the concave sandwich band ($3.2713$ to $4$) to the unique centered-tent minimum $(j_{2/3, 1}/j_{-1/3, 1})^2 \approx 3.27128$. Right: strictly decreasing phase auxiliary $h(t) = \sin(2\theta(t))/(2t)$ on $(0, j_{-1/3, 1})$ from $h(0^+) = 3/4$ to $h(j_{-1/3, 1}) = 0$.\label{fig:apex}](figures/fig1_sandwich_apex.png){width=90%}

<!-- audio-description
Figure 1 has two panels. Left panel: eigenvalue ratio lambda_2 / lambda_1 plotted against normalized left ramp length l from 0 to 0.5, showing a smooth blue curve decreasing strictly inside the shaded concave band [3.2713, 4.0] to an orange dot at l = 0.5 on the dotted lower bound 3.2713. Right panel: a green decreasing curve for h(t) = sin(2 theta(t)) / (2t) versus rescaled Bessel argument t from 0 to 1.866, starting at an orange dot h(0+) = 3/4 and ending at an orange dot h(j_{-1/3,1}) = 0.
-->

*Proof of Theorem \ref{thm:sandwich}.* Proposition \ref{prop:upper} establishes the upper bound $\le 4$ and its equality characterization. Lemma \ref{lem:mass}, Section \ref{sec.existence}, Proposition \ref{prop:tent}, and Proposition \ref{prop:apex} show that $\inf_{\mathcal C} \lambda_2/\lambda_1$ is attained uniquely (up to constant scale) at the centered tent $c(1 - |x|)$ with minimum $(j_{2/3, 1}/j_{-1/3, 1})^2$. $\square$

# Proof of convex blowup {#sec.blowup}

*Proof of Theorem \ref{thm:blowup}.* Let $\rho_n(x) = (n + 1)|x|^n + n^{-2}$ on $[-1, 1]$ for $n \ge 1$. Testing the odd function $u(x) = x$, which satisfies $\int_{-1}^1 \rho_n(x) x\,dx = 0$ by symmetry, in the variational characterization of $\lambda_1(\rho_n)$ gives
$$\int_{-1}^1 |u'(x)|^2\,dx = 2, \qquad \int_{-1}^1 \rho_n(x) x^2\,dx = 2\int_0^1 \big((n+1)x^{n+2} + n^{-2} x^2\big)\,dx = \frac{2(n+1)}{n+3} + \frac{2}{3n^2},$$
so
$$\lambda_1(\rho_n) \le \frac{2}{\frac{2(n+1)}{n+3} + \frac{2}{3n^2}} \le \frac{n + 3}{n + 1}.$$
For $\lambda_2(\rho_n)$, let $V \subset H^1((-1, 1))$ be any three-dimensional subspace. Because point evaluations $u \mapsto u(-1)$ and $u \mapsto u(1)$ are two linear functionals on $V$, there exists a nonzero function $u \in V \cap H^1_0((-1, 1))$. For any $x \in [-1, 1]$, Cauchy-Schwarz gives
$$u(x)^2 = \left(\int_{-1}^x u'\right)^2 \le (1 + x)\int_{-1}^x |u'|^2, \qquad u(x)^2 = \left(\int_x^1 u'\right)^2 \le (1 - x)\int_x^1 |u'|^2,$$
whence $u(x)^2 \le (1 - |x|)\int_{-1}^1 |u'|^2\,d\xi$ for all $x \in [-1, 1]$. Integrating against $\rho_n$ yields
$$\int_{-1}^1 \rho_n(x) u(x)^2\,dx \le \left(2\int_0^1 \big((n+1)x^n(1-x) + n^{-2}(1-x)\big)\,dx\right)\int_{-1}^1 |u'|^2\,dx = \left(\frac{2}{n+2} + \frac{1}{n^2}\right)\int_{-1}^1 |u'|^2\,dx.$$
By the min-max principle over three-dimensional subspaces $V$,
$$\lambda_2(\rho_n) \ge \left(\frac{2}{n+2} + \frac{1}{n^2}\right)^{-1} \ge \frac{n}{3}.$$
Dividing by $\lambda_1(\rho_n) \le (n+3)/(n+1)$ establishes (4) and $\lambda_2(\rho_n)/\lambda_1(\rho_n) \to \infty$ at least linearly in $n$ (with the conditional ratio bound and unbounded divergence formalized in Lean 4 as `convex_blowup_ratio_lower` and `convex_blowup_unbounded`). $\square$

Figure \ref{fig:green_blowup} illustrates both the Green variation function $F(a)$ of Section \ref{sec.green} (showing the unique interior zero at $a = 1/2$ for the centered tent versus sign change for an asymmetric smooth concave density) and the at least linear growth of Theorem \ref{thm:blowup} compared with the universal concave sandwich band of Theorem \ref{thm:sandwich}.

![Left: rescaled Green variation $10^2 F(a)$ of (13) evaluated on a finite $N = 350$ grid for the centered tent $1 - |x|$ (solid blue, analytically nonnegative with unique interior zero at $a = 1/2$ and $F'(0^+) > 0$, up to $O(N^{-2})$ quadrature discretization near the corner of size $-1.1 \times 10^{-6}$ at $N = 350$) and the asymmetric smooth concave density $1.5 + 0.5x - 0.8x^2$ (dashed orange, dipping negative). Right: finite-grid ($N = 500$) convex blowup ratio $\lambda_2(\rho_n)/\lambda_1(\rho_n)$ (orange circles) and analytic lower bound (4) (dashed green) rising above the shaded concave sandwich band ($3.2713$ to $4$) on log-log axes.\label{fig:green_blowup}](figures/fig2_green_blowup.png){width=90%}

<!-- audio-description
Figure 2 has two panels. Left panel: 10^2 F(a) plotted against mass coordinate a in [0, 1]. The solid blue curve for the centered tent stays analytically nonnegative with two symmetric peaks near 2.6 and touches zero at its unique interior zero a = 1/2; the dashed orange curve for the asymmetric smooth concave density 1.5 + 0.5x - 0.8x^2 dips negative in the middle to about -0.78. Right panel: log-log plot of eigenvalue ratio lambda_2/lambda_1 versus exponent n from 1 to 100. Orange circles for convex rho_n rise linearly from 5.16 at n=1 to 363.8 at n=100 on the N=500 plotting grid (365.6 on the N=600 verification grid), while the dashed green analytic lower bound starts at 0.30 below the frame floor 2.4, enters the frame around n = 5, and grows asymptotically as n/2, well above the shaded blue concave band between 3.2713 and 4.0.
-->

Both panels in Figure \ref{fig:green_blowup} confirm the analytical separation between concave and convex regimes: interior curvature of any concave minimizer localizes at a single symmetric apex, whereas endpoint concentration in the convex family drives the ratio at least linearly upward.

# Formal verification and numerical checks {#sec.checks}

## Lean 4 formalization {#sec.lean}

The directory `lean/` contains a standalone Lean 4 project on Mathlib `v4.36.0` (`leanprover/lean4:v4.36.0`) together with the compact statement-audit stub file `lean/Challenge.lean` (whose four theorem declarations hold intentional `sorry` placeholders checked against the solution modules by `lean-challenge-check`). The three formal proof modules compile with zero `sorry`, zero `native_decide`, and strictly standard axioms `[propext, Classical.choice, Quot.sound]`, verified by `lake env lean AxiomsCheck.lean`, `lean-challenge-check`, and `leanchecker`:

- `TentUniqueness.lean`: proves `tent_support_unique`, showing conditionally that any interior zero of a nonnegative function on $[0, 1]$ with $F(0)=F(1)=0$ that is strictly concave on $[0, a]$ and $[b, 1]$ and strictly convex on $[a, b]$ forces $0 < a$, $b < 1$, and uniqueness of the interior zero.
- `PhaseMonotonicity.lean`: proves `four_sin_sq_sub_sin_two_sq`, derives the second-order ODE (21) directly from the Riccati first-order ODE (18) and proves `phase_drop` (strict decrease of $h(t)$ on $(0, T)$ given $0 < \theta < \pi/2$, $\theta' > 0$, and initial $h' < 0$), proves `apex_log_rate` (20) from the differentiated matching identity, and proves `apex_ratio_decreasing` (strict decrease of $(k_2/k_1)^2$ on $(0, 1/2)$ given the logarithmic rate formulas and $h(k_2(l) l) < h(k_1(l) l)$).
- `ConvexBlowup.lean`: proves `convex_blowup_ratio_lower` (4) and `convex_blowup_unbounded` conditionally from the Rayleigh upper bound on $\lambda_1(\rho_n)$ and min-max lower bound on $\lambda_2(\rho_n)$.

The spectral equivalence (Lemma \ref{lem:mass}), operator-norm convergence, Ashbaugh-Benguria/Liouville-Prüfer comparison (Proposition \ref{prop:upper}), Green representation (14), Bessel matching, initial $h' < 0$ sign, phase branches, implicit root smoothness, rate comparison $h(k_2(l) l) < h(k_1(l) l)$, endpoint continuity, and Theorem \ref{thm:blowup} Rayleigh bounds are proved analytically in prose in Sections \ref{sec.mass}-\ref{sec.blowup}.

## Pure-Python verification and boundary scan {#sec.python}

The pure-Python suite (`code/verify_neumann_string.py` and `code/verify_boundary_scan.py`, using `mpmath` at 50-digit working precision, printing 30 digits and asserting 14-digit ratio agreement, alongside NumPy double-precision ODE and eigenvalue checks) verifies the Bessel roots, mass-coordinate Dirichlet equivalence across smooth, semicircular, and tent densities, the sign profile of $D$ and $F$, 4th-order RK4 cross-checks of (18) against `mpmath` Bessel evaluations across 15 sample points in $[0.2, 8.0]$ (`max err. 6.90e-10`) plus separate root-target checks at $j_{-1/3,1}$ (where $p = 0$, err. `8.10e-10`) and $j_{2/3,1}$ (where $q_B = 0$, err. `3.95e-10`), strict decrease of $h(t)$ across 400 points in $(0, j_{-1/3,1})$ and $(k_2(l)/k_1(l))^2$ across $l \in [0.005, 0.5]$, finite-difference verification of $\partial_l \log k_1 = h(k_1 l)/(3r)$ and $h(k_2(l)l) < h(k_1(l)l)$ at $l \in \{0.01, 0.05, 0.25, 0.49\}$, $C^1$ missing-flank ($a = 0$, $b = 1$) and interior chord second-difference/zero checks for `tent_support_unique`, convex blowup up to $n = 150$, and non-concave counterexamples. Table \ref{tab:checks} summarizes the finite-grid checks archived in `results/verify_neumann_string.txt` and `results/boundary_scan.txt`.

| Check | Range tested | Result |
|:-------------------------|:------------------------------|:--------------------------------------|
| Bessel constants (`mpmath` dps=50) | $j_{-1/3,1},\ j_{2/3,1},\ j_{2/3,2}$ | 30 digits printed, 14 asserted ($3.271282991667156\dots$) |
| Mass-coordinate equivalence | 5 concave profiles, $N = 500$ | max relative diff. $8.39 \times 10^{-6}$ |
| Riccati ODE vs Bessel phase | 15 samples in $[0.2, 8.0]$ ($dt = 2 \times 10^{-4}$) | max err. $6.90 \times 10^{-10}$ |
| Auxiliary $h(t)$ monotonicity | 400 points in $(0, j_{-1/3,1})$ | $h(0^+) = 0.750000$, $\max \Delta h < 0$ |
| Riccati ODE root targets | $j_{-1/3,1}$ ($p=0$), $j_{2/3,1}$ ($q_B=0$) | phase err. $8.10 \times 10^{-10}$ and $3.95 \times 10^{-10}$ |
| Apex monotonicity sweep | 9 apex values in $[0.005, 0.5]$ | strict decrease to $3.27128300$ |
| Log-rate FD & $h$ comparison | $l \in \{0.01, 0.05, 0.25, 0.49\}$ | FD rate err. $< 10^{-5}$; $h(k_2 l) < h(k_1 l)$ |
| Extreme apex ratio bounds | $l \in \{0.001, 0.499, 0.5\}$ | ratios in $[3.27128300, 3.74244742]$ |
| Concave & chord boundary scan | 8 profiles ($N = 500$); $C^1$ missing-flank $a=0,b=1$ & interior | ratios in $[3.2902, 3.9940]$; chord signs/zeros pass |
| Non-concave counterexamples | convex, bimodal, spike ($N = 500$) | spike $2.5615$; convex $10.4163$ |
| Convex blowup $\rho_n$ | 10 distinct $n \in [1, 150]$, $N = 600$ | ratio rises $5.1551$ to $539.9913$ |

: Summary of pure-Python finite-range verification and boundary-scan checks.\label{tab:checks}

All checks pass cleanly in seconds and serve as independent sanity checks on the analytical theorems.

# Concluding remarks {#sec.concluding}

Theorem \ref{thm:sandwich} settles the sharp two-sided bounds on $\lambda_2(\rho)/\lambda_1(\rho)$ for arbitrary continuous nonnegative concave densities (positive in the interior, with no symmetry hypothesis) on the Neumann vibrating string, proving constant-density attainment at the ceiling $4$ and unique centered-tent attainment at the floor $(j_{2/3, 1}/j_{-1/3, 1})^2$. Theorem \ref{thm:blowup} establishes that removing concavity permits unbounded ratios $\lambda_2/\lambda_1 \to \infty$ via symmetric convex endpoint-concentrating densities. Higher-dimensional Neumann domains, Robin boundary conditions, and indefinite weights lie outside the scope of this work.

# Code and data {#sec.code}

This archive holds the Lean 4 formalization (`lean/`, including `lean/Challenge.lean`), pure-Python verification and figure scripts (`code/`), archived check outputs and Lean build log (`results/`), figures (`figures/`), and companion introduction (`intro/`). Scripts use Python 3 (NumPy, `mpmath`, Matplotlib): `make check` runs the verification and boundary-scan scripts, `make figures` redraws both figures, `make pdf` compiles both PDFs via `mdtexpdf`, and `make lean` builds the Lean 4 project (`lean/`). The code and data are archived at https://github.com/mik-tf/neumann-string-concave-ratio-sandwich (DOI: 10.5281/zenodo.25822996).

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Mark S. Ashbaugh and Rafael D. Benguria, whose positive-potential Schrödinger ratio estimate in *Best constant for the ratio of the first two eigenvalues of one-dimensional Schrödinger operators with positive potentials*, *Proceedings of the American Mathematical Society* [AB87], underpins the strictness argument for nonconstant densities in this work.

# Use of AI {#sec.ai .unnumbered}

Gemini (Google), Grok (xAI), Qwen (Alibaba) and ChatGPT (OpenAI) were used in December 2026, under the author's direction, for exploratory computation, derivations, code, checks, literature search and drafting.

# References {#sec.refs .unnumbered}

- **[AB87]** M. S. Ashbaugh, R. D. Benguria, *Best constant for the ratio of the first two eigenvalues of one-dimensional Schrödinger operators with positive potentials*, Proc. Amer. Math. Soc. **99** (1987), no. 3, 598-599, doi:10.1090/S0002-9939-1987-0875408-4.
- **[AB89]** M. S. Ashbaugh, R. D. Benguria, *Optimal lower bound for the gap between the first two eigenvalues of one-dimensional Schrödinger operators with symmetric single-well potentials*, Proc. Amer. Math. Soc. **105** (1989), no. 2, 419-424, doi:10.1090/S0002-9939-1989-0942630-X.
- **[Ban61]** D. Banks, *Upper bounds for the eigenvalues of some vibrating systems*, Pacific J. Math. **11** (1961), no. 4, 1183-1203, doi:10.2140/pjm.1961.11.1183.
- **[Cho26]** J. Choi, *Simultaneous eigenvalue comparisons for symmetric single-well strings*, Zenodo preprint (2026), doi:10.5281/zenodo.25653990.
- **[Hed21]** J. Hedhly, *Eigenvalue ratios for vibrating string equations with single-well densities*, arXiv:2111.01728 (2021).
- **[HK06]** M. Horváth, M. Kiss, *A bound for ratios of eigenvalues of Schrödinger operators with single-well potentials*, Proc. Amer. Math. Soc. **134** (2006), no. 5, 1425-1434, doi:10.1090/S0002-9939-05-08100-1.
- **[HL96]** Y. L. Huang, C. K. Law, *Eigenvalue ratios for the regular Sturm-Liouville system*, Proc. Amer. Math. Soc. **124** (1996), no. 5, 1427-1436, doi:10.1090/S0002-9939-96-03396-5.
- **[Hua99]** M.-J. Huang, *On the eigenvalue ratio for vibrating strings*, Proc. Amer. Math. Soc. **127** (1999), no. 6, 1805-1813, doi:10.1090/S0002-9939-99-05015-7.
- **[Kis06]** M. Kiss, *Eigenvalue ratios of vibrating strings*, Acta Math. Hungar. **110** (2006), no. 3, 253-259, doi:10.1007/s10474-006-0020-1.
- **[Lav94]** R. Lavine, *The eigenvalue gap for one-dimensional convex potentials*, Proc. Amer. Math. Soc. **121** (1994), no. 3, 815-821, doi:10.2307/2160281.
- **[Tou11]** Y. Tourigny, *Continued fraction solution of Krein's inverse problem*, arXiv:1101.2989 (2011).
