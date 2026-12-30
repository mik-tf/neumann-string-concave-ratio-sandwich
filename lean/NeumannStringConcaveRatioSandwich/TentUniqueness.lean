import Mathlib

namespace NeumannStringConcaveRatioSandwich

/-- 1. Tent support uniqueness from Green-representation chord inequalities on [0, 1]. -/
theorem tent_support_unique (a b : ℝ) (hab : 0 ≤ a) (hab' : a < b) (hb : b ≤ 1)
    (F : ℝ → ℝ) (hF0 : F 0 = 0) (hF1 : F 1 = 0)
    (hF_nonneg : ∀ t ∈ Set.Icc (0 : ℝ) 1, 0 ≤ F t)
    (h_left : StrictConcaveOn ℝ (Set.Icc (0 : ℝ) a) F)
    (h_mid : StrictConvexOn ℝ (Set.Icc a b) F)
    (h_right : StrictConcaveOn ℝ (Set.Icc b (1 : ℝ)) F) :
    ∀ z1 z2 : ℝ, z1 ∈ Set.Ioo (0 : ℝ) 1 → z2 ∈ Set.Ioo (0 : ℝ) 1 →
      F z1 = 0 → F z2 = 0 → z1 = z2 ∧ 0 < a ∧ b < 1 := by
  have h_in_mid : ∀ z ∈ Set.Ioo (0 : ℝ) 1, F z = 0 → z ∈ Set.Icc a b := by
    intro z hz hFz
    constructor
    · by_contra hza
      push Not at hza
      have ha_pos : 0 < a := lt_trans hz.1 hza
      have ha_le1 : a ≤ 1 := le_trans hab'.le hb
      have hFa : 0 ≤ F a := hF_nonneg a ⟨hab, ha_le1⟩
      have h0a : (0 : ℝ) ≠ a := ne_of_lt ha_pos
      have hs : 0 < (a - z) / a := div_pos (sub_pos.mpr hza) ha_pos
      have ht : 0 < z / a := div_pos hz.1 ha_pos
      have hst : (a - z) / a + z / a = 1 := by field_simp; ring
      have hcomb : ((a - z) / a) • (0 : ℝ) + (z / a) • a = z := by
        simp only [smul_eq_mul]; field_simp; ring
      have hlt := h_left.2 ⟨le_refl 0, hab⟩ ⟨hab, le_refl a⟩ h0a hs ht hst
      rw [hcomb, hFz, hF0] at hlt
      simp only [smul_eq_mul, mul_zero, zero_add] at hlt
      have hnonneg : 0 ≤ (z / a) * F a := mul_nonneg ht.le hFa
      linarith
    · by_contra hbz
      push Not at hbz
      have hb_lt1 : b < 1 := lt_trans hbz hz.2
      have h1b_pos : 0 < 1 - b := sub_pos.mpr hb_lt1
      have h0b : 0 ≤ b := le_trans hab hab'.le
      have hFb : 0 ≤ F b := hF_nonneg b ⟨h0b, hb⟩
      have hb1 : b ≠ (1 : ℝ) := ne_of_lt hb_lt1
      have hs : 0 < (1 - z) / (1 - b) := div_pos (sub_pos.mpr hz.2) h1b_pos
      have ht : 0 < (z - b) / (1 - b) := div_pos (sub_pos.mpr hbz) h1b_pos
      have hst : (1 - z) / (1 - b) + (z - b) / (1 - b) = 1 := by field_simp; ring
      have hcomb : ((1 - z) / (1 - b)) • b + ((z - b) / (1 - b)) • (1 : ℝ) = z := by
        simp only [smul_eq_mul]; field_simp; ring
      have hlt := h_right.2 ⟨le_refl b, hb⟩ ⟨hb, le_refl 1⟩ hb1 hs ht hst
      rw [hcomb, hFz, hF1] at hlt
      simp only [smul_eq_mul, mul_zero, add_zero] at hlt
      have hnonneg : 0 ≤ ((1 - z) / (1 - b)) * F b := mul_nonneg hs.le hFb
      linarith
  intro z1 z2 hz1 hz2 hFz1 hFz2
  have hz1_mid := h_in_mid z1 hz1 hFz1
  have hz2_mid := h_in_mid z2 hz2 hFz2
  have ha_pos : 0 < a := by
    by_contra ha0
    have ha_eq : a = 0 := le_antisymm (not_lt.mp ha0) hab
    subst ha_eq
    have h0_mem : (0 : ℝ) ∈ Set.Icc (0 : ℝ) b := ⟨le_refl 0, hab'.le⟩
    have hne : (0 : ℝ) ≠ z1 := ne_of_lt hz1.1
    have hmid_mem : (1 / 2 : ℝ) • (0 : ℝ) + (1 / 2 : ℝ) • z1 ∈ Set.Icc (0 : ℝ) 1 := by
      simp only [smul_eq_mul]; constructor <;> linarith [hz1.1, hz1.2]
    have hlt := h_mid.2 h0_mem hz1_mid hne (one_half_pos) (one_half_pos) (add_halves 1)
    rw [hF0, hFz1] at hlt
    simp only [smul_eq_mul, mul_zero, add_zero] at hlt
    have hnn := hF_nonneg ((1 / 2 : ℝ) * 0 + (1 / 2 : ℝ) * z1) hmid_mem
    linarith
  have hb_lt1 : b < 1 := by
    by_contra hb1
    have hb_eq : b = 1 := le_antisymm hb (not_lt.mp hb1)
    subst hb_eq
    have h1_mem : (1 : ℝ) ∈ Set.Icc a (1 : ℝ) := ⟨hab'.le, le_refl 1⟩
    have hne : z1 ≠ (1 : ℝ) := ne_of_lt hz1.2
    have hmid_mem : (1 / 2 : ℝ) • z1 + (1 / 2 : ℝ) • (1 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := by
      simp only [smul_eq_mul]; constructor <;> linarith [hz1.1, hz1.2]
    have hlt := h_mid.2 hz1_mid h1_mem hne (one_half_pos) (one_half_pos) (add_halves 1)
    rw [hFz1, hF1] at hlt
    simp only [smul_eq_mul, mul_zero, add_zero] at hlt
    have hnn := hF_nonneg ((1 / 2 : ℝ) * z1 + (1 / 2 : ℝ) * 1) hmid_mem
    linarith
  have hz_eq : z1 = z2 := by
    by_contra hne
    have hmid_mem : (1 / 2 : ℝ) • z1 + (1 / 2 : ℝ) • z2 ∈ Set.Icc (0 : ℝ) 1 := by
      simp only [smul_eq_mul]; constructor <;> linarith [hz1.1, hz1.2, hz2.1, hz2.2]
    have hlt := h_mid.2 hz1_mid hz2_mid hne (one_half_pos) (one_half_pos) (add_halves 1)
    rw [hFz1, hFz2] at hlt
    simp only [smul_eq_mul, mul_zero, add_zero] at hlt
    have hnn := hF_nonneg ((1 / 2 : ℝ) * z1 + (1 / 2 : ℝ) * z2) hmid_mem
    linarith
  exact ⟨hz_eq, ha_pos, hb_lt1⟩

end NeumannStringConcaveRatioSandwich
