import PCTRM.Alpha.Corrected
import PCTRM.Electroweak.WeinbergAngle

namespace PCTRM.Electroweak

open Real

/-- 1/α₂ = (1/α_em) × sin²θ_W. -/
noncomputable def alpha2_inv : ℝ :=
  PCTRM.Alpha.alpha_inv * ((2 - sqrt 2) / (4 - sqrt 2))

/-- α₂⁻¹ ∈ (31.08, 31.10). -/
theorem alpha2_inv_bound :
    alpha2_inv > 31.08 ∧ alpha2_inv < 31.10 := by
  unfold alpha2_inv PCTRM.Alpha.alpha_inv
  have hlo := PCTRM.Trig.sqrt2_lower
  have hhi := PCTRM.Trig.sqrt2_upper
  have hpos : (4 : ℝ) - sqrt 2 > 0 := by linarith
  sorry -- requires careful product-of-bounds argument

end PCTRM.Electroweak
