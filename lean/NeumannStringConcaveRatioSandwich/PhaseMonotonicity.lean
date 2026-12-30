import Mathlib

namespace NeumannStringConcaveRatioSandwich

/-- Exact Liouville-Prufer trigonometric inequality identity:
`4 * sin^2 a - sin^2(2a) = 4 * sin^4 a >= 0`. -/
theorem four_sin_sq_sub_sin_two_sq (a : ℝ) :
    4 * (Real.sin a) ^ 2 - (Real.sin (2 * a)) ^ 2 = 4 * (Real.sin a) ^ 4 := by
  rw [Real.sin_two_mul]
  have hsc : (Real.cos a) ^ 2 = 1 - (Real.sin a) ^ 2 := by
    linarith [Real.sin_sq_add_cos_sq a]
  calc
    4 * (Real.sin a) ^ 2 - (2 * Real.sin a * Real.cos a) ^ 2
        = 4 * (Real.sin a) ^ 2 * (1 - (Real.cos a) ^ 2) := by ring
    _ = 4 * (Real.sin a) ^ 2 * (Real.sin a) ^ 2 := by rw [hsc]; ring
    _ = 4 * (Real.sin a) ^ 4 := by ring

/-- 2. Strict decrease of the Riccati phase auxiliary `h(t) = sin(2*theta(t))/(2*t)` on `(0, T)`. -/
theorem phase_drop (T : ℝ) (hT : 0 < T) (θ h : ℝ → ℝ)
    (h_def : ∀ t ∈ Set.Ioo (0 : ℝ) T, h t = Real.sin (2 * θ t) / (2 * t))
    (hθ_ode : ∀ t ∈ Set.Ioo (0 : ℝ) T,
      HasDerivAt θ (1 - Real.sin (2 * θ t) / (6 * t)) t)
    (hθ_pos : ∀ t ∈ Set.Ioo (0 : ℝ) T, 0 < θ t)
    (hθ_lt : ∀ t ∈ Set.Ioo (0 : ℝ) T, θ t < Real.pi / 2)
    (hθ'_pos : ∀ t ∈ Set.Ioo (0 : ℝ) T, 0 < 1 - Real.sin (2 * θ t) / (6 * t))
    (h_init : ∃ δ ∈ Set.Ioo (0 : ℝ) T, ∀ t ∈ Set.Ioo (0 : ℝ) δ, deriv h t < 0) :
    StrictAntiOn h (Set.Ioo (0 : ℝ) T) := by
  let _ := hT
  let dθ : ℝ → ℝ := fun t => 1 - Real.sin (2 * θ t) / (6 * t)
  let h0 : ℝ → ℝ := fun t => Real.sin (2 * θ t) / (2 * t)
  let hp : ℝ → ℝ := fun t =>
    (2 * Real.cos (2 * θ t) * dθ t * (2 * t) - Real.sin (2 * θ t) * 2) / (2 * t) ^ 2
  let hpp : ℝ → ℝ := fun t =>
    (-(2 + Real.cos (2 * θ t) / 3) * hp t - 2 * (dθ t) ^ 2 * Real.sin (2 * θ t)) / t
  have h0_deriv : ∀ t ∈ Set.Ioo (0 : ℝ) T, HasDerivAt h0 (hp t) t := by
    intro t ht
    have ht0 : t ≠ 0 := ne_of_gt ht.1
    have hnum : HasDerivAt (fun x => Real.sin (2 * θ x)) (Real.cos (2 * θ t) * (2 * dθ t)) t := by
      have h2θ : HasDerivAt (fun x => 2 * θ x) (2 * dθ t) t := (hθ_ode t ht).const_mul 2
      simpa [mul_comm] using h2θ.sin
    have hden : HasDerivAt (fun x => 2 * x) 2 t := by
      simpa using (hasDerivAt_id t).const_mul 2
    have hq := hnum.div hden (by positivity)
    convert hq using 1
    ring
  have hh_deriv : ∀ t ∈ Set.Ioo (0 : ℝ) T, HasDerivAt h (hp t) t := by
    intro t ht
    have hev : h =ᶠ[nhds t] h0 := by
      filter_upwards [isOpen_Ioo.mem_nhds ht] with x hx
      exact h_def x hx
    exact (h0_deriv t ht).congr_of_eventuallyEq hev
  have hdθ_deriv : ∀ t ∈ Set.Ioo (0 : ℝ) T, HasDerivAt dθ (-hp t / 3) t := by
    intro t ht
    have h_eq : dθ = fun x => 1 - h0 x / 3 := by
      ext x
      simp only [dθ, h0]
      ring
    rw [h_eq]
    exact (hasDerivAt_const t (1 : ℝ)).sub ((h0_deriv t ht).div_const 3) |>.congr_deriv (by ring)
  have hp_deriv : ∀ t ∈ Set.Ioo (0 : ℝ) T, HasDerivAt hp (hpp t) t := by
    intro t ht
    have ht0 : t ≠ 0 := ne_of_gt ht.1
    -- Rewrite hp as (dθ(t) * cos(2*θ(t)) - h0(t)) / t on (0, T)
    have hev : hp =ᶠ[nhds t] (fun x => (dθ x * Real.cos (2 * θ x) - h0 x) / x) := by
      filter_upwards [isOpen_Ioo.mem_nhds ht] with x hx
      have hx0 : x ≠ 0 := ne_of_gt hx.1
      simp only [hp, h0]
      field_simp [hx0]
    have h2θ : HasDerivAt (fun x => 2 * θ x) (2 * dθ t) t := (hθ_ode t ht).const_mul 2
    have hcos : HasDerivAt (fun x => Real.cos (2 * θ x)) (-Real.sin (2 * θ t) * (2 * dθ t)) t := by
      simpa using h2θ.cos
    have hprod : HasDerivAt (fun x => dθ x * Real.cos (2 * θ x))
        ((-hp t / 3) * Real.cos (2 * θ t) + dθ t * (-Real.sin (2 * θ t) * (2 * dθ t))) t :=
      (hdθ_deriv t ht).mul hcos
    have htop : HasDerivAt (fun x => dθ x * Real.cos (2 * θ x) - h0 x)
        (((-hp t / 3) * Real.cos (2 * θ t) + dθ t * (-Real.sin (2 * θ t) * (2 * dθ t))) - hp t) t :=
      hprod.sub (h0_deriv t ht)
    have hdiv : HasDerivAt (fun x => (dθ x * Real.cos (2 * θ x) - h0 x) / x)
        (((((-hp t / 3) * Real.cos (2 * θ t) + dθ t * (-Real.sin (2 * θ t) * (2 * dθ t))) - hp t) * t -
          (dθ t * Real.cos (2 * θ t) - h0 t) * 1) / t ^ 2) t :=
      htop.div (hasDerivAt_id t) ht0
    have hdiv' : HasDerivAt (fun x => (dθ x * Real.cos (2 * θ x) - h0 x) / x) (hpp t) t := by
      apply hdiv.congr_deriv
      have h_hp_eq : hp t = (dθ t * Real.cos (2 * θ t) - h0 t) / t := by
        simp only [hp, h0]
        field_simp [ht0]
      have h_rhs : dθ t * Real.cos (2 * θ t) - h0 t = t * hp t := by
        rw [h_hp_eq]
        field_simp [ht0]
      rw [h_rhs]
      simp only [hpp]
      field_simp [ht0]
      ring
    exact hdiv'.congr_of_eventuallyEq hev
  have hhp_neg : ∀ t ∈ Set.Ioo (0 : ℝ) T, hp t < 0 := by
    intro t1 ht1
    by_contra hge
    push Not at hge
    rcases h_init with ⟨δ, hδ, hδ_neg⟩
    let t0 : ℝ := min δ t1 / 2
    have hmin_pos : 0 < min δ t1 := lt_min hδ.1 ht1.1
    have ht0_pos : 0 < t0 := half_pos hmin_pos
    have ht0_lt_δ : t0 < δ := lt_of_lt_of_le (half_lt_self hmin_pos) (min_le_left _ _)
    have ht0_lt_t1 : t0 < t1 := lt_of_lt_of_le (half_lt_self hmin_pos) (min_le_right _ _)
    have ht0_mem : t0 ∈ Set.Ioo (0 : ℝ) T := ⟨ht0_pos, lt_trans ht0_lt_t1 ht1.2⟩
    have hhp_t0 : hp t0 < 0 := by
      have hd := (hh_deriv t0 ht0_mem).deriv
      rw [← hd]
      exact hδ_neg t0 ⟨ht0_pos, ht0_lt_δ⟩
    let S : Set ℝ := {t ∈ Set.Icc t0 t1 | 0 ≤ hp t}
    have hS_ne : S.Nonempty := ⟨t1, ⟨⟨ht0_lt_t1.le, le_refl t1⟩, hge⟩⟩
    have hS_bdd : BddBelow S := ⟨t0, fun _ hx => hx.1.1⟩
    have hp_cont : ContinuousOn hp (Set.Icc t0 t1) := by
      intro x hx
      have hx_mem : x ∈ Set.Ioo (0 : ℝ) T :=
        ⟨lt_of_lt_of_le ht0_pos hx.1, lt_of_le_of_lt hx.2 ht1.2⟩
      exact (hp_deriv x hx_mem).continuousAt.continuousWithinAt
    have hS_closed : IsClosed S := by
      have hpre : IsClosed {t ∈ Set.Icc t0 t1 | hp t ∈ Set.Ici (0 : ℝ)} :=
        hp_cont.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Ici
      simpa [S, Set.Ici] using hpre
    let ts : ℝ := sInf S
    have hts_mem : ts ∈ S := hS_closed.csInf_mem hS_ne hS_bdd
    have hts_Ioo : ts ∈ Set.Ioo (0 : ℝ) T :=
      ⟨lt_of_lt_of_le ht0_pos hts_mem.1.1, lt_of_le_of_lt hts_mem.1.2 ht1.2⟩
    have hts_gt : t0 < ts := by
      rcases eq_or_lt_of_le hts_mem.1.1 with h_eq | h_lt
      · exfalso
        rw [← h_eq] at hts_mem
        linarith [hts_mem.2, hhp_t0]
      · exact h_lt
    have hhp_lt_ts : ∀ x ∈ Set.Ico t0 ts, hp x < 0 := by
      intro x hx
      by_contra hx_ge
      push Not at hx_ge
      have hx_S : x ∈ S := ⟨⟨hx.1, le_trans hx.2.le hts_mem.1.2⟩, hx_ge⟩
      have : ts ≤ x := csInf_le hS_bdd hx_S
      linarith [hx.2]
    have hhp_ts : hp ts = 0 := by
      refine le_antisymm ?_ hts_mem.2
      by_contra hpos
      push Not at hpos
      have hcont_at : ContinuousAt hp ts := (hp_deriv ts hts_Ioo).continuousAt
      have hev : ∀ᶠ x in nhds ts, 0 < hp x := hcont_at.eventually (isOpen_Ioi.mem_nhds hpos)
      rw [Metric.eventually_nhds_iff] at hev
      rcases hev with ⟨ε, hε_pos, hε⟩
      let x := max t0 (ts - ε / 2)
      have hx_lt : x < ts := max_lt hts_gt (by linarith)
      have hx_ge : t0 ≤ x := le_max_left _ _
      have hx_dist : dist x ts < ε := by
        rw [Real.dist_eq, abs_of_neg (sub_neg.mpr hx_lt)]
        have : ts - ε / 2 ≤ x := le_max_right _ _
        linarith
      have h1 : 0 < hp x := hε hx_dist
      have h2 : hp x < 0 := hhp_lt_ts x ⟨hx_ge, hx_lt⟩
      linarith
    -- Left slope of hp at ts is positive, so hpp ts >= 0
    have hpp_nonneg : 0 ≤ hpp ts := by
      have h_tend := (hp_deriv ts hts_Ioo).tendsto_slope_zero_left
      have h_ev : ∀ᶠ r in nhdsWithin (0 : ℝ) (Set.Iio 0),
          0 ≤ r⁻¹ • (hp (ts + r) - hp ts) := by
        have h_neg_r : ∀ᶠ r in nhdsWithin (0 : ℝ) (Set.Iio 0),
            r ∈ Set.Ioo (t0 - ts) 0 := by
          filter_upwards [nhdsWithin_le_nhds (Ioo_mem_nhds (sub_neg.mpr hts_gt) (by norm_num : (0 : ℝ) < 1)),
            self_mem_nhdsWithin] with r hr1 hr2
          exact ⟨hr1.1, hr2⟩
        filter_upwards [h_neg_r] with r hr
        have hx_mem : ts + r ∈ Set.Ico t0 ts := ⟨by linarith [hr.1], by linarith [hr.2]⟩
        have hnum_neg : hp (ts + r) - hp ts < 0 := by
          rw [hhp_ts, sub_zero]
          exact hhp_lt_ts (ts + r) hx_mem
        rw [smul_eq_mul]
        exact (mul_pos_of_neg_of_neg (inv_lt_zero.mpr hr.2) hnum_neg).le
      exact ge_of_tendsto h_tend h_ev
    -- But from the ODE at ts, ts * hpp ts = -2 * (dθ ts)^2 * sin(2 * θ ts) < 0
    have hsin_pos : 0 < Real.sin (2 * θ ts) := by
      apply Real.sin_pos_of_pos_of_lt_pi
      · linarith [hθ_pos ts hts_Ioo]
      · linarith [hθ_lt ts hts_Ioo]
    have hdθ_sq_pos : 0 < (dθ ts) ^ 2 := sq_pos_of_pos (hθ'_pos ts hts_Ioo)
    have h_ts_hpp : ts * hpp ts = -2 * (dθ ts) ^ 2 * Real.sin (2 * θ ts) := by
      simp only [hpp, hhp_ts, mul_zero, zero_sub]
      field_simp [ne_of_gt hts_Ioo.1]
    have h_neg_rhs : -2 * (dθ ts) ^ 2 * Real.sin (2 * θ ts) < 0 := by nlinarith
    have h_nonneg_lhs : 0 ≤ ts * hpp ts := mul_nonneg hts_Ioo.1.le hpp_nonneg
    linarith
  have hcont_h : ContinuousOn h (Set.Ioo (0 : ℝ) T) :=
    fun t ht => (hh_deriv t ht).continuousAt.continuousWithinAt
  apply strictAntiOn_of_deriv_neg (convex_Ioo 0 T) hcont_h
  intro t ht
  have ht_Ioo : t ∈ Set.Ioo (0 : ℝ) T := by simpa [interior_Ioo] using ht
  rw [(hh_deriv t ht_Ioo).deriv]
  exact hhp_neg t ht_Ioo

/-- 3. Exact apex logarithmic derivative from phase matching `theta(k*l) + theta(k*r) = n*pi`. -/
theorem apex_log_rate (l r k v s A B : ℝ)
    (hlr : l + r = 1) (hl : 0 < l) (hr : 0 < r) (hk : 0 < k)
    (hA : A = 1 - s / (6 * k * l)) (hB : B = 1 + s / (6 * k * r))
    (hmatch : A * (l * v + k) + B * (r * v - k) = 0) :
    v / k = s / (6 * k * l * r) := by
  have hden : A * l + B * r = 1 := by
    rw [hA, hB]
    have hl_ne : l ≠ 0 := ne_of_gt hl
    have hr_ne : r ≠ 0 := ne_of_gt hr
    have hk_ne : k ≠ 0 := ne_of_gt hk
    calc
      (1 - s / (6 * k * l)) * l + (1 + s / (6 * k * r)) * r
          = l - (s / (6 * k)) * (l / l) + r + (s / (6 * k)) * (r / r) := by ring
      _ = l + r := by rw [div_self hl_ne, div_self hr_ne]; ring
      _ = 1 := hlr
  have hdiff : B - A = s / (6 * k * l * r) := by
    rw [hA, hB]
    have hl_ne : l ≠ 0 := ne_of_gt hl
    have hr_ne : r ≠ 0 := ne_of_gt hr
    have hk_ne : k ≠ 0 := ne_of_gt hk
    calc
      (1 + s / (6 * k * r)) - (1 - s / (6 * k * l))
          = s / (6 * k * l) + s / (6 * k * r) := by ring
      _ = (s * (r + l)) / (6 * k * l * r) := by field_simp [hl_ne, hr_ne, hk_ne]
      _ = s / (6 * k * l * r) := by rw [add_comm, hlr, mul_one]
  have hv : v = (B - A) * k := by
    have h1 : (A * l + B * r) * v = (B - A) * k := by linarith [hmatch]
    rw [hden, one_mul] at h1
    exact h1
  rw [hv, hdiff]
  field_simp [ne_of_gt hk]

/-- 4. Strict decrease of `(k2 / k1)^2` as the apex moves toward the center `l = 1/2`. -/
theorem apex_ratio_decreasing (k1 k2 k1' k2' h : ℝ → ℝ)
    (hk1_pos : ∀ l ∈ Set.Ioo (0 : ℝ) (1 / 2), 0 < k1 l)
    (hk2_pos : ∀ l ∈ Set.Ioo (0 : ℝ) (1 / 2), 0 < k2 l)
    (hk1_deriv : ∀ l ∈ Set.Ioo (0 : ℝ) (1 / 2), HasDerivAt k1 (k1' l) l)
    (hk2_deriv : ∀ l ∈ Set.Ioo (0 : ℝ) (1 / 2), HasDerivAt k2 (k2' l) l)
    (hrate1 : ∀ l ∈ Set.Ioo (0 : ℝ) (1 / 2), k1' l / k1 l = h (k1 l * l) / (3 * (1 - l)))
    (hrate2 : ∀ l ∈ Set.Ioo (0 : ℝ) (1 / 2), k2' l / k2 l = h (k2 l * l) / (3 * (1 - l)))
    (hh_drop : ∀ l ∈ Set.Ioo (0 : ℝ) (1 / 2), h (k2 l * l) < h (k1 l * l)) :
    StrictAntiOn (fun l => (k2 l / k1 l) ^ 2) (Set.Ioo (0 : ℝ) (1 / 2)) := by
  have hderiv : ∀ l ∈ Set.Ioo (0 : ℝ) (1 / 2),
      HasDerivAt (fun x => (k2 x / k1 x) ^ 2)
        (2 * (k2 l / k1 l) * ((k2' l * k1 l - k2 l * k1' l) / (k1 l) ^ 2)) l := by
    intro l hl
    have hk1_ne : k1 l ≠ 0 := ne_of_gt (hk1_pos l hl)
    have hq := (hk2_deriv l hl).div (hk1_deriv l hl) hk1_ne
    have hp2 : HasDerivAt (fun x => (k2 x / k1 x) ^ 2)
        (2 * (k2 l / k1 l) * ((k2' l * k1 l - k2 l * k1' l) / (k1 l) ^ 2)) l := by
      have hm := hq.mul hq
      have h_eq : (k2 / k1 * (k2 / k1)) = (fun x => (k2 x / k1 x) ^ 2) := by
        ext x; simp [Pi.mul_apply, Pi.div_apply, sq]
      rw [h_eq] at hm
      exact hm.congr_deriv (by simp [Pi.div_apply]; ring)
    exact hp2
  have hcont : ContinuousOn (fun l => (k2 l / k1 l) ^ 2) (Set.Ioo (0 : ℝ) (1 / 2)) :=
    fun l hl => (hderiv l hl).continuousAt.continuousWithinAt
  apply strictAntiOn_of_deriv_neg (convex_Ioo 0 (1 / 2)) hcont
  intro l hl
  have hl_Ioo : l ∈ Set.Ioo (0 : ℝ) (1 / 2) := by simpa [interior_Ioo] using hl
  rw [(hderiv l hl_Ioo).deriv]
  have hk1p := hk1_pos l hl_Ioo
  have hk2p := hk2_pos l hl_Ioo
  have h1ml : 0 < 1 - l := by linarith [hl_Ioo.2]
  have hr1 := hrate1 l hl_Ioo
  have hr2 := hrate2 l hl_Ioo
  have hdrop := hh_drop l hl_Ioo
  have hnum_neg : k2' l / k2 l - k1' l / k1 l < 0 := by
    rw [hr2, hr1]
    have h3 : 0 < 3 * (1 - l) := by linarith
    exact sub_neg.mpr (div_lt_div_of_pos_right hdrop h3)
  have hfactor :
      2 * (k2 l / k1 l) * ((k2' l * k1 l - k2 l * k1' l) / (k1 l) ^ 2)
        = 2 * (k2 l / k1 l) ^ 2 * (k2' l / k2 l - k1' l / k1 l) := by
    field_simp [ne_of_gt hk1p, ne_of_gt hk2p]
  rw [hfactor]
  have hsq_pos : 0 < 2 * (k2 l / k1 l) ^ 2 := by positivity
  exact mul_neg_of_pos_of_neg hsq_pos hnum_neg

end NeumannStringConcaveRatioSandwich
