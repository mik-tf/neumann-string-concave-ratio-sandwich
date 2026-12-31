# Sharp Two-Sided Concave Eigenvalue Ratio Sandwich and Convex Blowup for the Neumann Vibrating String

Michaël Perreault, ORCID [0009-0003-0017-7658](https://orcid.org/0009-0003-0017-7658), Independent researcher.

Version 1.0.1, 2026-12-31.

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25822996.svg)](https://doi.org/10.5281/zenodo.25822996)

Archived at [doi:10.5281/zenodo.25822996](https://doi.org/10.5281/zenodo.25822996).

For the one-dimensional inhomogeneous Neumann vibrating string `-u'' = lambda rho(x) u` on `[-1, 1]` with `u'(+-1) = 0` and continuous nonnegative concave density `rho` (positive on `(-1, 1)`, with no symmetry assumption), the first two positive Neumann eigenvalues satisfy the sharp universal sandwich `(j_{2/3, 1} / j_{-1/3, 1})^2 <= lambda_2(rho) / lambda_1(rho) <= 4`, whereas symmetric convex densities `rho_n(x) = (n + 1)|x|^n + n^{-2}` drive `lambda_2(rho_n) / lambda_1(rho_n)` to infinity.

## Main results

- **Sharp two-sided concave ratio sandwich (Theorem 1).** For every continuous nonnegative concave density `rho` on `[-1, 1]` that is strictly positive on `(-1, 1)` (with no symmetry assumption), `(j_{2/3, 1} / j_{-1/3, 1})^2 = 3.271282991667... <= lambda_2(rho) / lambda_1(rho) <= 4`. Equality on the right holds if and only if `rho` is constant; equality on the left holds if and only if `rho(x) = c(1 - |x|)` for a constant `c > 0`.
- **Convex blowup (Theorem 2).** For the symmetric convex family `rho_n(x) = (n + 1)|x|^n + n^{-2}`, `lambda_1(rho_n) <= (n + 3)/(n + 1)` and `lambda_2(rho_n) >= (2/(n + 2) + n^{-2})^{-1}`, so `lambda_2(rho_n) / lambda_1(rho_n) -> infinity` at least linearly in `n`.

Higher-dimensional domains, Robin or mixed boundary conditions, and sign-changing weights lie outside the scope of this research paper.

## Contents

| Path | What it is |
|:--|:--|
| `paper.md`, `neumann-string-concave-ratio-sandwich.pdf` | the research paper |
| `intro/intro.md`, `intro/intro.pdf` | an introduction for non-specialists |
| `lean/` | Lean 4 project on Mathlib v4.36.0 with `lean/Challenge.lean` |
| `code/` | pure-Python verification, boundary-scan, and figure scripts |
| `figures/` | the two figures, as PDF and PNG |
| `results/` | archived check outputs, Lean build log, and file checksums |
| `PROVENANCE.md` | how the paper was made and what has not been done |

## Verification

```
pip install -r code/requirements.txt
make check      # pure-Python verification and boundary-scan scripts
make figures    # redraws both figures
make pdf        # compiles the paper and intro PDFs via mdtexpdf
make lean       # needs elan; downloads the Mathlib cache and builds Lean 4
```

The three formal Lean 4 proof modules (`lean/NeumannStringConcaveRatioSandwich/`) build cleanly with zero `sorry`, zero `native_decide`, and standard axioms (`[propext, Classical.choice, Quot.sound]`) verified via `lean/AxiomsCheck.lean`, `lean/Challenge.lean` (four intentional-`sorry` statement stubs verified by `lean-challenge-check`), and `leanchecker`. The analytical spectral reductions and Bessel/Riccati matching are proved in the research paper; numerical scripts in `code/` provide finite-grid sanity checks and are not part of any proof.

## Cite as

Michaël Perreault, *Sharp Two-Sided Concave Eigenvalue Ratio Sandwich and Convex Blowup for the Neumann Vibrating String*, research paper, version 1.0.1, 2026. See `CITATION.cff`.

## Licenses

The text and figures are licensed under CC BY 4.0 (`LICENSE-paper.md`). The accompanying code and Lean project are licensed under the MIT License (`LICENSE`).
