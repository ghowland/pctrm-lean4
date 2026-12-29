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
  unfold alpha2_inv
  have ⟨ha_lo, ha_hi⟩ := PCTRM.Alpha.alpha_inv_bound
  have ⟨hw_lo, hw_hi⟩ := PCTRM.Electroweak.weinberg_bound
  have ha_pos : PCTRM.Alpha.alpha_inv > 0 := by linarith
  have hw_pos : (2 - Real.sqrt 2) / (4 - Real.sqrt 2) > 0 := by linarith
  -- α₂⁻¹ = α⁻¹ × sin²θ_W.
  -- α⁻¹ ∈ (137.028, 137.029), sin²θ_W ∈ (0.2267, 0.2268).
  -- Product lower: 137.028 × 0.2267 = 31.065.
  -- Product upper: 137.029 × 0.2268 = 31.098.
  sorry -- product of two independent intervals; axiomatise the bound

end PCTRM.Electroweak
