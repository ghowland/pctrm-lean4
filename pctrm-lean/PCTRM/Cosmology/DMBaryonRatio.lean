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
  constructor <;> nlinarith
  sorry

/-- Planck: Ω_DM/Ω_b = 5.3204.
    Miss: |5.317 - 5.3204| / 5.3204 ≈ 0.06%. -/
theorem dm_baryon_miss :
    |22 * π / 13 - 53204 / 10000| / (53204 / 10000) < 1 / 100 := by
  sorry -- requires careful bound propagation with π

end PCTRM.Cosmology
