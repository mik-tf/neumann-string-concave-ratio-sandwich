import Lake
open Lake DSL

package neumann_string_concave_ratio_sandwich where
  leanOptions := #[⟨`autoImplicit, false⟩]

require mathlib from git "https://github.com/leanprover-community/mathlib4" @ "v4.36.0"

@[default_target] lean_lib NeumannStringConcaveRatioSandwich
