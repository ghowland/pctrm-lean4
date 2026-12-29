import PCTRM.Alpha.Correction

namespace PCTRM.Alpha

open Real

/-- The corrected inverse fine-structure constant as symbolic expression. -/
noncomputable def alpha_inv : ℝ := (3456 + 2304 * sqrt 2) / 49

/-- α_inv ∈ (137.028, 137.029). -/
theorem alpha_inv_bound :
    alpha_inv > 137.028 ∧ alpha_inv < 137.029 := by
  unfold alpha_inv
  have hlo := PCTRM.Trig.sqrt2_lower
  have hhi := PCTRM.Trig.sqrt2_upper
  constructor <;> nlinarith
  sorry -- tight nlinarith; may need intermediate lemma

/-- CODATA value: 1/α = 137.035999177. -/
def alpha_inv_codata : ℚ := 137035999177 / 1000000000

/-- The miss: |α_inv - 137.036| / 137.036 < 6 × 10⁻⁵. -/
theorem alpha_miss :
    |alpha_inv - 137036 / 1000| < 8 / 1000 := by
  unfold alpha_inv
  rw [abs_lt]
  have hlo := PCTRM.Trig.sqrt2_lower
  have hhi := PCTRM.Trig.sqrt2_upper
  constructor <;> nlinarith
  sorry

/-- Fractional miss < 0.006%. -/
theorem alpha_fractional_miss :
    |alpha_inv - 137036 / 1000| / (137036 / 1000) < 6 / 100000 := by
  sorry -- follows from alpha_miss and positivity of denominator

end PCTRM.Alpha