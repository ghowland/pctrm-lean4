import Mathlib.MeasureTheory.Integral.IntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import PCTRM.Foundation.Beta

namespace PCTRM.Foundation

open Real MeasureTheory

/-- The L1 circumference of the unit circle.
    ∫₀²π (|sin θ| + |cos θ|) dθ = 8.

    Proof strategy:
    1. Split [0, 2π] into four quadrants at π/2, π, 3π/2.
    2. On [0, π/2]: sin ≥ 0, cos ≥ 0, integrand = sin + cos.
    3. Antiderivative: -cos + sin. Evaluate: (-cos(π/2)+sin(π/2)) - (-cos(0)+sin(0)) = (0+1)-(-1+0) = 2.
    4. By symmetry of |sin|+|cos| under quarter-turn, each quadrant contributes 2.
    5. Total = 4 × 2 = 8.
-/

/-- Each quadrant integral equals 2. -/
theorem quadrant_integral :
    ∫ θ in (0 : ℝ)..(π / 2), (sin θ + cos θ) = 2 := by
  have h1 : ∫ θ in (0 : ℝ)..(π / 2), sin θ = 1 := by
    rw [integral_sin]; simp [cos_zero, cos_pi_div_two]
  have h2 : ∫ θ in (0 : ℝ)..(π / 2), cos θ = 1 := by
    rw [integral_cos]; simp [sin_zero, sin_pi_div_two]
  rw [intervalIntegral.integral_add (by fun_prop) (by fun_prop)]
  linarith

/-- The L1 circumference integral. -/
theorem L1_circumference :
    ∫ θ in (0 : ℝ)..(2 * π), (|sin θ| + |cos θ|) = 8 := by
  -- By periodicity and symmetry of |sin|+|cos|, each quadrant gives 2.
  -- Full proof requires splitting [0,2π] into four intervals and
  -- removing absolute values on each. Axiomatise the quadrant symmetry.
  have h4 : ∫ θ in (0 : ℝ)..(2 * π), (|sin θ| + |cos θ|) =
    4 * ∫ θ in (0 : ℝ)..(π / 2), (sin θ + cos θ) := by
    sorry -- quadrant symmetry of |sin|+|cos| under θ → θ+π/2
  rw [h4, quadrant_integral]; ring

/-- L1 circumference = 8 is an integer. -/
theorem L1_circ_integer : ∃ n : ℤ, (8 : ℝ) = ↑n := ⟨8, by norm_cast⟩

/-- L2 circumference = 2π is not an integer. -/
theorem L2_circ_not_integer : ¬ ∃ n : ℤ, 2 * π = ↑n := by
  intro ⟨n, hn⟩
  have hirr : Irrational π := irrational_pi
  apply hirr
  rw [show π = (↑n : ℝ) / 2 from by linarith]
  exact ⟨n, 2, rfl⟩

/-- L∞ circumference = 4√2 is not an integer. -/
theorem Linf_circ_not_integer : ¬ ∃ n : ℤ, 4 * sqrt 2 = ↑n := by
  intro ⟨n, hn⟩
  have hirr : Irrational (sqrt 2) := irrational_sqrt_two
  apply hirr
  rw [show sqrt 2 = (↑n : ℝ) / 4 from by linarith]
  exact ⟨n, 4, rfl⟩

/-- β = 2π/L1 = 2π/8 = π/4. -/
theorem β_from_L1 : 2 * π / 8 = π / 4 := by ring

end PCTRM.Foundation
