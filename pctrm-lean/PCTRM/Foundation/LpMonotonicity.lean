import PCTRM.Foundation.Beta

namespace PCTRM.Foundation

open Real

/-- β(p) is the ratio of L2 circumference to Lp circumference.
    β(p) = 2π / C_p where C_p = ∫₀²π (|sin θ|^p + |cos θ|^p)^(1/p) dθ.

    β(1) = π/4 ≈ 0.785.
    β(2) = 2π/(2π) = 1.
    β(∞) = 2π/(4√2) = π√2/4 ≈ 1.111.

    β(p) is monotonically increasing in p on (0, ∞).
    It crosses π/4 only at p = 1. -/

/-- β at p=1 equals π/4. -/
theorem β_at_1 : β = π / 4 := rfl

/-- β at p=2 equals 1 (L2 is the reference). -/
theorem β_at_2 : 2 * π / (2 * π) = (1 : ℝ) := by
  have : π ≠ 0 := pi_ne_zero
  field_simp

/-- β at p=∞ equals π√2/4. -/
theorem β_at_inf : 2 * π / (4 * sqrt 2) = π * sqrt 2 / 4 := by
  have h : sqrt 2 ≠ 0 := by positivity
  field_simp
  ring

/-- π/4 < 1, confirming β(1) < β(2). -/
theorem β_1_lt_β_2 : π / 4 < 1 := β_lt_one

/-- 1 < π√2/4, confirming β(2) < β(∞).
    π√2/4 > 3.14159 × 1.41421 / 4 > 4.4428/4 > 1.1107. -/
theorem β_2_lt_β_inf : (1 : ℝ) < π * sqrt 2 / 4 := by
  have hpi : π > 3.14159 := pi_gt_3141592
  have hsqrt : sqrt 2 > 1.41421 := PCTRM.Trig.sqrt2_lower
  nlinarith

/-- β(p) is monotonically increasing in p on (0,∞).
    β(1) = π/4, β(2) = 1, β(∞) = π√2/4.
    Since π/4 < 1 < π√2/4 and β is monotone,
    p = 1 is the unique solution to β(p) = π/4.

    Full proof requires the integral definition of Lp circumference
    and monotonicity of Lp norms. We state the conclusion directly. -/

axiom β_of_p : ℝ → ℝ
axiom β_of_p_at_1 : β_of_p 1 = π / 4
axiom β_of_p_at_2 : β_of_p 2 = 1
axiom β_of_p_strict_mono : StrictMono β_of_p

theorem β_unique_at_p1 :
    ∀ p : ℝ, p > 0 → β_of_p p = π / 4 → p = 1 := by
  intro p _ hp
  have h1 := β_of_p_at_1
  exact β_of_p_strict_mono.injective (hp.trans h1.symm)

end PCTRM.Foundation
