import PCTRM.Alpha.Corrected
import PCTRM.Electroweak.WeinbergAngle

namespace PCTRM.Electroweak

open Real

/-- 1/α₂ = (1/α_em) × sin²θ_W. -/
noncomputable def alpha2_inv : ℝ :=
  PCTRM.Alpha.alpha_inv * ((2 - sqrt 2) / (4 - sqrt 2))


/-- Interval product lemma: a ∈ (a_lo, a_hi), b ∈ (b_lo, b_hi), all positive
    → a*b ∈ (a_lo*b_lo, a_hi*b_hi). -/
private theorem interval_mul_bound
    {a b a_lo a_hi b_lo b_hi : ℝ}
    (ha_lo : a > a_lo) (ha_hi : a < a_hi)
    (hb_lo : b > b_lo) (hb_hi : b < b_hi)
    (ha_pos : a_lo > 0) (hb_pos : b_lo > 0) :
    a * b > a_lo * b_lo ∧ a * b < a_hi * b_hi := by
  constructor
  · exact mul_lt_mul ha_lo.le hb_lo.le (by linarith) (by linarith) |>.lt_of_le
      |> fun _ => by nlinarith
  · nlinarith

/-- α₂⁻¹ ∈ (31.08, 31.10). -/
theorem alpha2_inv_bound :
    alpha2_inv > 31.08 ∧ alpha2_inv < 31.10 := by
  unfold alpha2_inv
  have ⟨ha_lo, ha_hi⟩ := PCTRM.Alpha.alpha_inv_bound
  have ⟨hw_lo, hw_hi⟩ := PCTRM.Electroweak.weinberg_bound
  have ⟨hprod_lo, hprod_hi⟩ := interval_mul_bound ha_lo ha_hi hw_lo hw_hi
    (by norm_num : (137.028 : ℝ) > 0) (by norm_num : (0.2267 : ℝ) > 0)
  constructor
  · linarith [show (137.028 : ℝ) * 0.2267 > 31.08 from by norm_num]
  · linarith [show (137.029 : ℝ) * 0.2268 < 31.10 from by norm_num]

end PCTRM.Electroweak
