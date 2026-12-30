# Lean 4 Formalization: Neumann String Concave Ratio Sandwich

This directory contains a standalone Lean 4 / Mathlib `v4.36.0` formalization of the core variational uniqueness, Riccati phase monotonicity, apex logarithmic-rate, and convex blowup lemmas for the Neumann vibrating string paper.

## Files

- `Challenge.lean`: compact statement-only audit file (`tent_support_unique`, `phase_drop`, `apex_log_rate`, `apex_ratio_decreasing`) verified against the compiled library by `lean-challenge-check`.
- `NeumannStringConcaveRatioSandwich/TentUniqueness.lean`: chord-inequality proof of `tent_support_unique` from the Green representation `F`.
- `NeumannStringConcaveRatioSandwich/PhaseMonotonicity.lean`: proof of `four_sin_sq_sub_sin_two_sq`, second-order ODE derivation and strict decrease `phase_drop` of `h(t) = sin(2 * theta(t)) / (2 * t)`, `apex_log_rate`, and `apex_ratio_decreasing`.
- `NeumannStringConcaveRatioSandwich/ConvexBlowup.lean`: proof of `convex_blowup_ratio_lower` and `convex_blowup_unbounded`.
- `NeumannStringConcaveRatioSandwich.lean`: root library importing all three proof modules.
- `AxiomsCheck.lean`: `#print axioms` audit across all seven public theorems.

## Build and verify

```bash
lake exe cache get
lake build
lake env lean AxiomsCheck.lean
for m in TentUniqueness PhaseMonotonicity ConvexBlowup; do
  lake env leanchecker NeumannStringConcaveRatioSandwich.$m
done
```
