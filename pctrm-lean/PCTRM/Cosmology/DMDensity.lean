namespace PCTRM.Cosmology

open Real

/-- Ω_DM = π/12 = β/3 = β/D. -/
noncomputable def omega_dm : ℝ := π / 12

/-- π/12 = (π/4)/3 = β/D. -/
theorem omega_dm_form : π / 12 = (π / 4) / 3 := by ring

/-- π/12 ∈ (0.26179, 0.26180). -/
theorem omega_dm_bound :
    omega_dm > 0.26179 ∧ omega_dm < 0.26180 := by
  unfold omega_dm
  have hpi_lo : π > 3.14159 := pi_gt_3141592
  have hpi_hi : π < 3.14160 := by linarith [pi_lt_315]
  constructor <;> linarith

/-- Planck 2018: Ω_DM = 0.2607 ± 0.0053. -/

/-- |Ω_DM - 0.2607| < 0.0053. Within 1σ. -/
theorem omega_dm_within_1sigma :
    |omega_dm - 2607 / 10000| < 53 / 10000 := by
  unfold omega_dm
  rw [abs_lt]
  have hpi_lo : π > 3.14159 := pi_gt_3141592
  have hpi_hi : π < 3.14160 := by linarith [pi_lt_315]
  constructor <;> linarith

end PCTRM.Cosmology
