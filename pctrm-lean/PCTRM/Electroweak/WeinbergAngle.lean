import PCTRM.Basic.Trig

namespace PCTRM.Electroweak

open Real

/-- sin²θ_W = sin²(π/8) / (sin²(π/8) + sin²(π/4))
            = ((2-√2)/4) / ((2-√2)/4 + 1/2)
            = (2-√2) / (4-√2). -/
theorem weinberg_symbolic :
    sin (π / 8) ^ 2 / (sin (π / 8) ^ 2 + sin (π / 4) ^ 2) =
    (2 - sqrt 2) / (4 - sqrt 2) := by
  rw [PCTRM.Trig.sin_sq_pi_div_8, PCTRM.Trig.sin_sq_pi_div_4]
  have hsqrt : sqrt 2 < 2 := by linarith [PCTRM.Trig.sqrt2_upper]
  field_simp
  ring

/-- (2-√2)/(4-√2) ∈ (0.2267, 0.2268). -/
theorem weinberg_bound :
    (2 - sqrt 2) / (4 - sqrt 2) > 0.2267 ∧
    (2 - sqrt 2) / (4 - sqrt 2) < 0.2268 := by
  have hlo := PCTRM.Trig.sqrt2_lower
  have hhi := PCTRM.Trig.sqrt2_upper
  have hpos : (4 : ℝ) - sqrt 2 > 0 := by linarith
  constructor
  · rw [gt_iff_lt, lt_div_iff hpos]; nlinarith
  · rw [div_lt_iff hpos]; nlinarith

/-- CODATA: sin²θ_W = 0.23122 ± 0.00004. -/
def sin2_theta_w_codata : ℚ := 23122 / 100000

/-- Miss: |0.2268 - 0.23122| / 0.23122 ≈ 1.9%. -/
-- The PCTRM prediction is tree-level; loop corrections bring it closer.

end PCTRM.Electroweak
