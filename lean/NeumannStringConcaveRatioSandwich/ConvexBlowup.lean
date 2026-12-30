import Mathlib

namespace NeumannStringConcaveRatioSandwich

/-- Analytic lower bound on the eigenvalue ratio `lam2 / lam1` for the symmetric convex
family `rho_n(x) = (n+1)|x|^n + n^{-2}` on `[-1, 1]`. -/
theorem convex_blowup_ratio_lower (n : ℕ) (hn : 1 ≤ n) (lam1 lam2 : ℝ)
    (hlam1_pos : 0 < lam1)
    (hlam1_ub : lam1 ≤ ((n : ℝ) + 3) / ((n : ℝ) + 1))
    (hlam2_lb : 1 / (2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2) ≤ lam2) :
    ((n : ℝ) + 1) / ((n : ℝ) + 3) * (1 / (2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2)) ≤
      lam2 / lam1 := by
  have hn_pos : (0 : ℝ) < n := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hn)
  have hinv_le : ((n : ℝ) + 1) / ((n : ℝ) + 3) ≤ 1 / lam1 := by
    rw [le_div_iff₀ hlam1_pos]
    have hpos1 : (0 : ℝ) < (n : ℝ) + 1 := by linarith
    have hpos3 : (0 : ℝ) < (n : ℝ) + 3 := by linarith
    have hmul := mul_le_mul_of_nonneg_left hlam1_ub hpos1.le
    have hcancel : ((n : ℝ) + 1) * (((n : ℝ) + 3) / ((n : ℝ) + 1)) = (n : ℝ) + 3 := by
      field_simp [ne_of_gt hpos1]
    rw [hcancel] at hmul
    rw [div_mul_eq_mul_div, div_le_iff₀ hpos3]
    linarith
  have hlb_nonneg : 0 ≤ 1 / (2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2) := by positivity
  have hpos_ratio : 0 ≤ ((n : ℝ) + 1) / ((n : ℝ) + 3) := by positivity
  calc
    ((n : ℝ) + 1) / ((n : ℝ) + 3) * (1 / (2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2))
        ≤ (1 / lam1) * (1 / (2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2)) :=
      mul_le_mul_of_nonneg_right hinv_le hlb_nonneg
    _ ≤ (1 / lam1) * lam2 :=
      mul_le_mul_of_nonneg_left hlam2_lb (by positivity)
    _ = lam2 / lam1 := by ring

/-- The convex blowup lower bound diverges linearly in `n`, exceeding any threshold `M`. -/
theorem convex_blowup_unbounded (M : ℝ) :
    ∃ N : ℕ, 1 ≤ N ∧ ∀ n : ℕ, N ≤ n → ∀ lam1 lam2 : ℝ,
      0 < lam1 →
      lam1 ≤ ((n : ℝ) + 3) / ((n : ℝ) + 1) →
      1 / (2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2) ≤ lam2 →
      M < lam2 / lam1 := by
  obtain ⟨K, hK⟩ := exists_nat_gt (max M 1)
  refine ⟨max 4 (6 * K), by omega, ?_⟩
  intro n hn lam1 lam2 hlam1_pos hlam1_ub hlam2_lb
  have hn1 : 1 ≤ n := by omega
  have hn4 : (4 : ℝ) ≤ n := by exact_mod_cast (show 4 ≤ n by omega)
  have hnK : (6 : ℝ) * K ≤ n := by exact_mod_cast (show 6 * K ≤ n by omega)
  have hn_pos : (0 : ℝ) < n := by linarith
  have h_main := convex_blowup_ratio_lower n hn1 lam1 lam2 hlam1_pos hlam1_ub hlam2_lb
  have h_left : (1 / 2 : ℝ) ≤ ((n : ℝ) + 1) / ((n : ℝ) + 3) := by
    rw [le_div_iff₀ (by linarith)]
    linarith
  have h_den : 2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2 ≤ 3 / (n : ℝ) := by
    have h1 : 2 / ((n : ℝ) + 2) ≤ 2 / (n : ℝ) :=
      div_le_div_of_nonneg_left (by norm_num) hn_pos (by linarith)
    have h2 : 1 / (n : ℝ) ^ 2 ≤ 1 / (n : ℝ) := by
      rw [one_div_le_one_div (sq_pos_of_pos hn_pos) hn_pos]
      nlinarith
    have hsum : 2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2 ≤ 2 / (n : ℝ) + 1 / (n : ℝ) :=
      add_le_add h1 h2
    have h3 : (2 / (n : ℝ) + 1 / (n : ℝ)) = 3 / (n : ℝ) := by ring
    linarith [hsum, h3]
  have h_right : (n : ℝ) / 3 ≤ 1 / (2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2) := by
    have hden_pos : 0 < 2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2 := by positivity
    rw [le_div_iff₀ hden_pos]
    calc
      (n : ℝ) / 3 * (2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2)
          ≤ (n : ℝ) / 3 * (3 / (n : ℝ)) :=
        mul_le_mul_of_nonneg_left h_den (by positivity)
      _ = 1 := by field_simp [ne_of_gt hn_pos]
  have h_prod : (n : ℝ) / 6 ≤ ((n : ℝ) + 1) / ((n : ℝ) + 3) * (1 / (2 / ((n : ℝ) + 2) + 1 / (n : ℝ) ^ 2)) := by
    have h12 : (n : ℝ) / 6 = (1 / 2 : ℝ) * ((n : ℝ) / 3) := by ring
    rw [h12]
    exact mul_le_mul h_left h_right (by positivity) (by positivity)
  have hMK : M < (K : ℝ) := lt_of_le_of_lt (le_max_left _ _) hK
  linarith

end NeumannStringConcaveRatioSandwich
