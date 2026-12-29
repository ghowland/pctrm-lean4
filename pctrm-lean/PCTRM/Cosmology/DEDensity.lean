namespace PCTRM.Cosmology

open Real

/-- Ω_Λ = (251 - 22π)/264. -/
noncomputable def omega_de : ℝ := (251 - 22 * π) / 264

/-- Ω_Λ ∈ (0.6889, 0.6891). -/
theorem omega_de_bound :
    omega_de > 0.6889 ∧ omega_de < 0.6891 := by
  unfold omega_de
  have hpi_lo : π > 3.14159 := pi_gt_3141592
  have hpi_hi : π < 3.14160 := by linarith [pi_lt_315]
  constructor <;> nlinarith

/-- Planck 2018: Ω_Λ = 0.6889 ± 0.0056. -/

/-- |Ω_Λ - 0.6889| < 0.0056. Within 1σ. -/
theorem omega_de_within_1sigma :
    |omega_de - 6889 / 10000| < 56 / 10000 := by
  unfold omega_de
  rw [abs_lt]
  have hpi_lo : π > 3.14159 := pi_gt_3141592
  have hpi_hi : π < 3.14160 := by linarith [pi_lt_315]
  constructor <;> nlinarith

end PCTRM.Cosmology
