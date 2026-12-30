import NeumannStringConcaveRatioSandwich

/-!
# Axiom Audit for Neumann String Concave Ratio Sandwich

Verifies that all Challenge theorems and supporting lemmas compile cleanly with zero `sorry`
and depend solely on the standard Lean 4 axioms `[propext, Classical.choice, Quot.sound]`.
-/

#print axioms NeumannStringConcaveRatioSandwich.tent_support_unique
#print axioms NeumannStringConcaveRatioSandwich.four_sin_sq_sub_sin_two_sq
#print axioms NeumannStringConcaveRatioSandwich.phase_drop
#print axioms NeumannStringConcaveRatioSandwich.apex_log_rate
#print axioms NeumannStringConcaveRatioSandwich.apex_ratio_decreasing
#print axioms NeumannStringConcaveRatioSandwich.convex_blowup_ratio_lower
#print axioms NeumannStringConcaveRatioSandwich.convex_blowup_unbounded
