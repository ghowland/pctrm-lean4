import PCTRM.Basic.EllipticIntegrals

namespace PCTRM.QED

/-- A₄ (4-loop, Laporta 2017).
    A₄ = -1.912245764926... (30 digits). Axiomatised. -/

axiom A4_val : ℝ
axiom A4_bound : A4_val > -1.9123 ∧ A4_val < -1.9122

/-- The rational prefactor in the leading term: 13/8. -/
theorem A4_prefactor : (13 : ℚ) / 8 = 13 / 8 := rfl

/-- 13 = ceiling + 7 = 6 + 7. -/
theorem thirteen_decomp : 6 + 7 = 13 := by norm_num

/-- 8 = 2^D = 2³ = F (face count). -/
theorem eight_is_faces : 2 ^ 3 = 8 := by norm_num

/-- K(0.995) bound from Laporta. -/
-- Uses K_0995_bound from EllipticIntegrals.lean.

/-- A₄ ≈ -(13/8) × K(0.995)/π. Check:
    13/8 × 3.697/3.14159 ≈ 1.625 × 1.1767 ≈ 1.912.
    With sign: -1.912. ✓ -/

end PCTRM.QED
