# Provenance

This file records how the paper was made, its cross-family audit trail, and what lies outside the formal verification scope. The pure-Python checks and figures can be reproduced from `code/`, and the Lean 4 formalization from `lean/`.

- **Authoring Model Family:** Gemini (Google)
- **Independent Referee Model Family:** ChatGPT (OpenAI)
- **Independent Writing Reviewer (MT-45):** Qwen (Alibaba)
- **Cross-Family Adversarial Priority Auditor:** ChatGPT (OpenAI)
- **Priority Auditor:** ChatGPT (OpenAI)
- **Boundary-Hypothesis Scan:** `code/verify_boundary_scan.py` (`results/boundary_scan.txt`)

## Timeline

| Date | Step |
|:--|:--|
| December 2026 | Derivation of the mass-coordinate Dirichlet reduction, Liouville-Prufer upper bound with Ashbaugh-Benguria strictness on Bernstein approximants, Green-representation tent uniqueness, Riccati phase monotonicity, and symmetric convex blowup. |
| 30 December 2026 | Cross-family adversarial MT-433 priority audit (`ChatGPT (OpenAI)`) and dated literature check; Lean 4 formalization (`lean/`, three `sorry`-free proof modules plus `lean/Challenge.lean` statement stubs) built and kernel-checked with `leanchecker` on Mathlib `v4.36.0`; pure-Python verification (`code/verify_neumann_string.py`) and sampled boundary scan (`code/verify_boundary_scan.py`). |
| 30 December 2026 | Independent cross-family mathematical refereeing by ChatGPT (OpenAI) and MT-45 writing review by Qwen (Alibaba). |

## Cross-Family Adversarial Priority Audit

- **Priority Auditor:** ChatGPT (OpenAI)

An independent cross-family adversarial MT-433 priority audit was performed by **ChatGPT (OpenAI)** (distinct from the authoring model family), documented alongside the dated searches in our news-check record. We distinguish classical Kac-Krein string duality (`Tourigny, arXiv:1101.2989, Prop. 1.1`) from our concavity reduction: within the inspected proof bodies and intermediate estimates (`Ashbaugh & Benguria 1987 eq. (1)`, `1989`, `Huang & Law 1996`, `Min-Jei Huang 1999`, `Hedhly arXiv:2111.01728 Theorem 1` first pair) and abstracts/metadata (`Banks 1961`, `Horvath & Kiss 2006`, `Kiss 2006`, `Lavine 1994`, `Tourigny 2011`, and `Choi 2026, doi:10.5281/zenodo.25653990` for positive real analytic symmetric single-well strings), no earlier proof of `(j_{2/3, 1} / j_{-1/3, 1})^2 <= lambda_2 / lambda_1 <= 4` for Neumann concave strings or the asymmetric apex-monotonicity reduction was found across `arXiv`, `Crossref`, `GitHub`, `Hexagon`, and targeted `Zenodo` lookups (OpenAlex was rate-limited; priority remains provisional awaiting human peer review).

## Unformalized-Prose Lemma Inventory

The following analytical results and formal-bridge obligations in `paper.md` are proved in prose (rather than Lean 4) and form the unformalized scope examined during independent cross-family refereeing:

| Lemma / Result | Origin / Novelty Scope | Independent Referee Family | Scope & Proof Method |
|:--|:--|:--|:--|
| Lemma 1 (`lem:mass`, mass-coordinate reduction) | cited ([Tou11] Prop. 1.1) + new (adapts to concave $\mathcal C$) | ChatGPT (OpenAI) | $C^1$-diffeomorphism, chord bound, weak $H^1_0$ bijection eliminating $\lambda_0 = 0$; converse recovery |
| Proposition 3 (`prop:upper`, upper bound & strictness) | new (uses cited `[AB87]` eq. (1)) | ChatGPT (OpenAI) | Liouville-Prufer comparison, Bernstein approximation $q_m$, Volterra $C^1$ limit, and `[AB87]` gap inequality |
| Section 3.1 (existence of minimizer in $\mathcal Q$) | new | ChatGPT (OpenAI) | Arzela-Ascoli compactness with convergent maximizer sequence $t_{m,k} \to t_\infty \in [0, 1]$ and $L^1$ convergence |
| Lemma 2 (`lem:variation`, variation & Wronskian profile) | new | ChatGPT (OpenAI) | Simple-eigenvalue perturbation via $\|u'\|_2 \|v'\|_2 \min(t, 1-t)$ domination and Wronskian monotonicity |
| Proposition 4 (`prop:tent`, Green representation & tent localization) | new | ChatGPT (OpenAI) | Nested interior Green formula, Tonelli/Fubini justification (14)-(15), and Lean `tent_support_unique` |
| Section 4.1 & Proposition 5 (`prop:apex`, Bessel/Riccati matching & bridge) | new | ChatGPT (OpenAI) | Nonsingular $p, q_B$ determinant (17), Riccati phase (18), initial $h' < 0$, phase branches, implicit root rates, endpoint continuity, and Lean `phase_drop` / `apex_log_rate` / `apex_ratio_decreasing` |
| Theorem 2 (`thm:blowup`, Rayleigh/Cauchy-Schwarz bounds for $\rho_n$) | new | ChatGPT (OpenAI) | Trial $u(x) = x$ upper bound, $H^1_0$ min-max lower bound, coupled with Lean `convex_blowup_ratio_lower` and `convex_blowup_unbounded` |

## Not done

- No human referee has examined the proof.
- The Lean 4 project (`lean/`) formalizes the conditional chord-uniqueness, Riccati phase-drop ODE, apex logarithmic-rate, ratio-decrease, and convex-blowup divergence theorems (`lean/Challenge.lean` and supporting modules); it does not formalize the Sobolev/Sturm-Liouville spectral theory, Bernstein operator convergence, `[AB87]` gap inequality, Green measure representation, Bessel ODE series/phase branches, initial $h' < 0$ sign, implicit root smoothness, or Rayleigh bounds of Theorem 2, which are proved analytically in `paper.md`.
- The pure-Python checks in `code/` cover finite parameter grids and numerical discretizations and are not part of any formal proof.

## Authorship

The author is Michaël Perreault. The use of AI is stated in the paper.
