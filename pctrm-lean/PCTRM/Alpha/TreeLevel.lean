import PCTRM.Basic.Trig

namespace PCTRM.Alpha

open Real

/-- 1/α_tree = 3/sin⁴(π/8).
    sin⁴(π/8) = (6 - 4√2)/16.
    3/sin⁴(π/8) = 48/(6-4√2) = 48(6+4√2)/((6)²-(4√2)²)
                 = 48(6+4√2)/(36-32) = 48(6+4√2)/4 = 12(6+4√2)
                 = 72 + 48√2. -/
theorem alpha_tree_inv :
    3 / sin (π / 8) ^ 4 = 72 + 48 * sqrt 2 := by
  rw [PCTRM.Trig.sin_pow4_pi_div_8]
  have hsqrt : sqrt 2 ^ 2 = 2 := sq_sqrt (by norm_num : (2 : ℝ) ≥ 0)
  have hden : (6 : ℝ) - 4 * sqrt 2 > 0 := by nlinarith [PCTRM.Trig.sqrt2_upper]
  field_simp
  nlinarith

/-- 72 + 48√2 ∈ (139.882, 139.883). -/
theorem alpha_tree_inv_bound :
    72 + 48 * sqrt 2 > 139.882 ∧ 72 + 48 * sqrt 2 < 139.883 := by
  have hlo := PCTRM.Trig.sqrt2_lower
  have hhi := PCTRM.Trig.sqrt2_upper
  constructor <;> nlinarith

/-- The numerator is 3. -/
theorem numerator_is_3 : (3 : ℚ) = 3 := rfl

end PCTRM.Alpha
