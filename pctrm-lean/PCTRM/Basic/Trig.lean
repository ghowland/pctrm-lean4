import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace PCTRM.Trig

open Real

/-- cos(π/4) = √2/2. -/
theorem cos_pi_div_4 : cos (π / 4) = sqrt 2 / 2 := Real.cos_pi_div_four

/-- sin(π/4) = √2/2. -/
theorem sin_pi_div_4 : sin (π / 4) = sqrt 2 / 2 := Real.sin_pi_div_four

/-- sin²(π/4) = 1/2. -/
theorem sin_sq_pi_div_4 : sin (π / 4) ^ 2 = 1 / 2 := by
  rw [sin_pi_div_4]
  have h : sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num : (2 : ℝ) ≥ 0)
  field_simp; nlinarith

/-- sin²(π/8) = (2 - √2)/4.
    From half-angle identity: sin²(x) = (1 - cos(2x))/2.
    At x = π/8: sin²(π/8) = (1 - cos(π/4))/2 = (1 - √2/2)/2 = (2 - √2)/4. -/
theorem sin_sq_pi_div_8 : sin (π / 8) ^ 2 = (2 - sqrt 2) / 4 := by
  have hcos : cos (π / 4) = sqrt 2 / 2 := cos_pi_div_4
  have hsq : sin (π / 8) ^ 2 = (1 - cos (π / 4)) / 2 := by
    have h2 : 2 * (π / 8) = π / 4 := by ring
    rw [← h2, sin_sq]
  rw [hsq, hcos]
  field_simp
  ring

/-- √2 > 1.41421 -/
theorem sqrt2_lower : sqrt 2 > 1.41421 := by
  rw [show (1.41421 : ℝ) = 141421 / 100000 from by norm_num]
  rw [gt_iff_lt, ← sq_lt_sq' (by positivity) (sqrt_nonneg 2)]
  rw [sq_sqrt (by norm_num : (2 : ℝ) ≥ 0)]
  norm_num

/-- √2 < 1.41422 -/
theorem sqrt2_upper : sqrt 2 < 1.41422 := by
  rw [show (1.41422 : ℝ) = 141422 / 100000 from by norm_num]
  rw [← sqrt_lt_sqrt (by norm_num : (0:ℝ) ≤ 2) (by positivity)]
  rw [sqrt_sq (by positivity)]
  rw [sqrt_lt_sqrt (by norm_num) (by positivity)]
  norm_num

/-- sin²(π/8) > 0. -/
theorem sin_sq_pi_8_pos : sin (π / 8) ^ 2 > 0 := by
  positivity

/-- sin⁴(π/8) = ((2-√2)/4)² = (6 - 4√2)/16. -/
theorem sin_pow4_pi_div_8 : sin (π / 8) ^ 4 = (6 - 4 * sqrt 2) / 16 := by
  have h := sin_sq_pi_div_8
  have : sin (π / 8) ^ 4 = (sin (π / 8) ^ 2) ^ 2 := by ring
  rw [this, h]
  have hsqrt : sqrt 2 ^ 2 = 2 := sq_sqrt (by norm_num : (2 : ℝ) ≥ 0)
  field_simp
  nlinarith

/-- 1/sin²(π/8) = 4/(2-√2) = 2(2+√2) = 4 + 2√2. -/
theorem inv_sin_sq_pi_8 : 1 / sin (π / 8) ^ 2 = 4 + 2 * sqrt 2 := by
  rw [sin_sq_pi_div_8]
  have h1 : (2 : ℝ) - sqrt 2 > 0 := by linarith [sqrt2_upper]
  field_simp
  have hsqrt : sqrt 2 ^ 2 = 2 := sq_sqrt (by norm_num : (2 : ℝ) ≥ 0)
  nlinarith

end PCTRM.Trig