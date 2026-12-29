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
  have h49 : (49 : ℝ) > 0 := by norm_num
  constructor
  · rw [gt_iff_lt, lt_div_iff h49]
    nlinarith
  · rw [div_lt_iff h49]
    nlinarith

/-- CODATA value: 1/α = 137.035999177. -/
def alpha_inv_codata : ℚ := 137035999177 / 1000000000

/-- The miss: |α_inv - 137.036| / 137.036 < 6 × 10⁻⁵. -/
theorem alpha_miss :
    |alpha_inv - 137036 / 1000| < 8 / 1000 := by
  have ⟨hlo, hhi⟩ := alpha_inv_bound
  rw [abs_lt]
  constructor <;> linarith

/-- Fractional miss < 0.006%. -/
theorem alpha_fractional_miss :
    |alpha_inv - 137036 / 1000| / (137036 / 1000) < 6 / 100000 := by
  have hmiss := alpha_miss
  have hpos : (137036 : ℝ) / 1000 > 0 := by norm_num
  rw [div_lt_iff hpos]
  calc |alpha_inv - 137036 / 1000| < 8 / 1000 := hmiss
    _ = 0.008 := by norm_num
    _ < 6 / 100000 * (137036 / 1000) := by norm_num

end PCTRM.Alpha