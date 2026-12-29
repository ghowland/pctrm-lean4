import PCTRM.Basic.Trig
import PCTRM.Foundation.Beta

namespace PCTRM.Gauge

open Real

/-- Channel cost at N channels: sin²(Nπ/8).
    N=1: sin²(π/8) = (2-√2)/4.
    N=2: sin²(π/4) = 1/2.
    N=3: sin²(3π/8) = (2+√2)/4.
    N=4: sin²(π/2) = 1. -/

theorem cost_N1 : sin (π / 8) ^ 2 = (2 - sqrt 2) / 4 :=
  PCTRM.Trig.sin_sq_pi_div_8

theorem cost_N2 : sin (π / 4) ^ 2 = 1 / 2 :=
  PCTRM.Trig.sin_sq_pi_div_4

theorem cost_N3 : sin (3 * π / 8) ^ 2 = (2 + sqrt 2) / 4 := by
  have h : sin (3 * π / 8) = cos (π / 8) := by
    rw [show 3 * π / 8 = π / 2 - π / 8 from by ring]
    exact sin_pi_div_two_sub (π / 8)
  rw [h]
  have hsin : sin (π / 8) ^ 2 = (2 - sqrt 2) / 4 := cost_N1
  have hid : cos (π / 8) ^ 2 = 1 - sin (π / 8) ^ 2 := by
    rw [← sin_sq_add_cos_sq (π / 8)]; ring
  rw [hid, hsin]
  field_simp; ring

theorem cost_N4 : sin (π / 2) ^ 2 = 1 := by
  rw [sin_pi_div_two]; norm_num

/-- Cost is monotonically increasing for N = 1,2,3,4. -/
theorem cost_ordering :
    sin (π / 8) ^ 2 < sin (π / 4) ^ 2 ∧
    sin (π / 4) ^ 2 < sin (3 * π / 8) ^ 2 ∧
    sin (3 * π / 8) ^ 2 < sin (π / 2) ^ 2 := by
  rw [cost_N1, cost_N2, cost_N3, cost_N4]
  have hsqrt_lo := PCTRM.Trig.sqrt2_lower
  have hsqrt_hi := PCTRM.Trig.sqrt2_upper
  refine ⟨?_, ?_, ?_⟩
  · -- sin²(π/8) < sin²(π/4): (2-√2)/4 < 1/2
    nlinarith
  · -- sin²(π/4) < sin²(3π/8): 1/2 < (2+√2)/4
    nlinarith
  · -- sin²(3π/8) < sin²(π/2): (2+√2)/4 < 1
    nlinarith

/-- Minimum cost is at N=1: sin²(π/8) = (2-√2)/4 ≈ 0.14645. -/
theorem min_cost_bound :
    (2 - sqrt 2) / 4 > 0.146 ∧ (2 - sqrt 2) / 4 < 0.147 := by
  have hsqrt_lo := PCTRM.Trig.sqrt2_lower
  have hsqrt_hi := PCTRM.Trig.sqrt2_upper
  constructor <;> nlinarith

end PCTRM.Gauge
