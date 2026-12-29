namespace PCTRM.Cosmology

open Real

/-- Ω_DM / Ω_b = (22π/264) / (13/264) = 22π/13. -/
theorem dm_baryon_ratio :
    (22 * π / 264) / (13 / 264) = 22 * π / 13 := by
  have h : (264 : ℝ) ≠ 0 := by norm_num
  have h13 : (13 : ℝ) ≠ 0 := by norm_num
  field_simp
  ring

/-- 22π/13 ∈ (5.316, 5.318). -/
theorem dm_baryon_bound :
    22 * π / 13 > 5.316 ∧ 22 * π / 13 < 5.318 := by
  have hpi_lo : π > 3.14159 := pi_gt_3141592
  have hpi_hi : π < 3.14160 := by linarith [pi_lt_315]
  have h13 : (13 : ℝ) > 0 := by norm_num
  constructor
  · rw [gt_iff_lt, lt_div_iff h13]; nlinarith
  · rw [div_lt_iff h13]; nlinarith

/-- Planck: Ω_DM/Ω_b = 5.3204.
    Miss: |5.317 - 5.3204| / 5.3204 ≈ 0.06%. -/
theorem dm_baryon_miss :
    |22 * π / 13 - 53204 / 10000| / (53204 / 10000) < 1 / 100 := by
  have ⟨hlo, hhi⟩ := dm_baryon_bound
  have habs : |22 * π / 13 - 53204 / 10000| < 4 / 10000 := by
    rw [abs_lt]; constructor <;> linarith
  have hpos : (53204 : ℝ) / 10000 > 0 := by norm_num
  rw [div_lt_iff hpos]
  calc |22 * π / 13 - 53204 / 10000| < 4 / 10000 := habs
    _ < 1 / 100 * (53204 / 10000) := by norm_num

end PCTRM.Cosmology
