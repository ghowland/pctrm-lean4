import PCTRM.Basic.Trig
import PCTRM.Gauge.CostFunction

namespace PCTRM.Gauge

open Real

/-- 1/sin²(π/8) = 4 + 2√2. -/
theorem inv_cost : 1 / sin (π / 8) ^ 2 = 4 + 2 * sqrt 2 :=
  PCTRM.Trig.inv_sin_sq_pi_8

/-- 4 + 2√2 ∈ (6.828, 6.830). -/
theorem inv_cost_bound :
    4 + 2 * sqrt 2 > 6.828 ∧ 4 + 2 * sqrt 2 < 6.830 := by
  have hsqrt_lo := PCTRM.Trig.sqrt2_lower
  have hsqrt_hi := PCTRM.Trig.sqrt2_upper
  constructor <;> nlinarith

/-- floor(4 + 2√2) = 6. -/
theorem ceiling_eq_6 : ⌊(4 : ℝ) + 2 * sqrt 2⌋ = 6 := by
  have hlo := inv_cost_bound.1
  have hhi := inv_cost_bound.2
  have h6 : (6 : ℝ) ≤ 4 + 2 * sqrt 2 := by linarith
  have h7 : 4 + 2 * sqrt 2 < 7 := by linarith
  have h_cast6 : (6 : ℝ) = ((6 : ℤ) : ℝ) := by norm_cast
  have h_cast7 : (7 : ℝ) = ((6 : ℤ) : ℝ) + 1 := by norm_cast
  rw [Int.floor_eq_iff (by linarith : (0 : ℝ) < (4 : ℝ) + 2 * sqrt 2)]
  push_cast
  constructor <;> linarith

/-- The ceiling is 6, not 5 or 7. -/
theorem ceiling_not_5 : ⌊(4 : ℝ) + 2 * sqrt 2⌋ ≠ 5 := by
  rw [ceiling_eq_6]; omega

theorem ceiling_not_7 : ⌊(4 : ℝ) + 2 * sqrt 2⌋ ≠ 7 := by
  rw [ceiling_eq_6]; omega

end PCTRM.Gauge
