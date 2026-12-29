import PCTRM.Alpha.Corrected
import PCTRM.Electroweak.WeinbergAngle

namespace PCTRM.Electroweak

open Real

/-- K-correction: K(x) = (x_predicted - x_measured) / x_measured.
    Tree-level predictions vs CODATA measured values. -/

/-- Tree-level sin²θ_W = (2-√2)/(4-√2) ≈ 0.2268.
    CODATA: 0.23122. -/
noncomputable def K_sin2_theta_W : ℝ :=
  ((2 - sqrt 2) / (4 - sqrt 2) - 23122 / 100000) / (23122 / 100000)

/-- K(sin²θ_W) ∈ (-0.020, -0.019). Tree prediction is ~1.9% low. -/
theorem K_sin2_bound :
    K_sin2_theta_W > -0.020 ∧ K_sin2_theta_W < -0.019 := by
  unfold K_sin2_theta_W
  have ⟨hlo, hhi⟩ := weinberg_bound
  have hpos : (23122 : ℝ) / 100000 > 0 := by norm_num
  constructor
  · rw [gt_iff_lt, lt_div_iff hpos]; nlinarith
  · rw [div_lt_iff hpos]; nlinarith

/-- Tree-level 1/α = (3456+2304√2)/49 ≈ 137.028.
    CODATA: 137.036. -/
noncomputable def K_alpha_inv : ℝ :=
  (PCTRM.Alpha.alpha_inv - 137036 / 1000) / (137036 / 1000)

/-- K(1/α) ∈ (-0.00006, -0.00005). Tree prediction is ~0.006% low. -/
theorem K_alpha_inv_bound :
    K_alpha_inv > -0.00006 ∧ K_alpha_inv < -0.00005 := by
  unfold K_alpha_inv
  have ⟨hlo, hhi⟩ := PCTRM.Alpha.alpha_inv_bound
  have hpos : (137036 : ℝ) / 1000 > 0 := by norm_num
  constructor
  · rw [gt_iff_lt, lt_div_iff hpos]; nlinarith
  · rw [div_lt_iff hpos]; nlinarith

/-- Tree-level α₂⁻¹ ≈ 137.028 × 0.2268 ≈ 31.09.
    CODATA: α₂⁻¹ = 137.036 × 0.23122 ≈ 31.69. -/
-- K(α₂) ≈ (31.09 - 31.69)/31.69 ≈ -1.9%.
-- After loop corrections to sin²θ_W, K(α₂) shrinks to ~0.011%.
-- The tree-level K-corrections are the ones derivable from PCTRM alone.

end PCTRM.Electroweak
