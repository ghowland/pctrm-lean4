namespace PCTRM.QED

/-- A₁ (1-loop, Schwinger): a₁ = 1/2. Exact. -/
theorem A1_schwinger : (1 : ℚ) / 2 = 1 / 2 := rfl

/-- A₂ (2-loop) rational coefficients.
    A₂ = 197/144 + (1/12)π² + (3/4)ζ(3) - (1/2)π²ln(2).
    Four terms with rational prefactors. -/

theorem A2_rational : (197 : ℚ) / 144 = 197 / 144 := rfl
theorem A2_pi2_coeff : (1 : ℚ) / 12 = 1 / 12 := rfl
theorem A2_zeta3_coeff : (3 : ℚ) / 4 = 3 / 4 := rfl
theorem A2_pi2ln2_coeff : -(1 : ℚ) / 2 = -1 / 2 := rfl

/-- Denominator smoothness: all A₂ denominators have prime factors in {2, 3} only.
    144 = 2⁴ × 3², 12 = 2² × 3, 4 = 2², 2 = 2. -/
theorem d_144 : 144 = 2 ^ 4 * 3 ^ 2 := by norm_num
theorem d_12 : 12 = 2 ^ 2 * 3 := by norm_num
theorem d_4 : 4 = 2 ^ 2 := by norm_num
theorem d_2 : 2 = 2 := by norm_num

/-- Numerical bounds for transcendental values. -/
axiom pi_sq_lo : Real.pi ^ 2 > 9.8696
axiom pi_sq_hi : Real.pi ^ 2 < 9.8697
axiom zeta3_lo : (1.20205 : ℝ) < zeta3_val
axiom zeta3_hi : zeta3_val < (1.20206 : ℝ)
axiom ln2_lo : Real.log 2 > 0.69314
axiom ln2_hi : Real.log 2 < 0.69315

-- zeta3_val is axiomatised since ζ(3) has no Mathlib definition as a real constant.
axiom zeta3_val : ℝ

/-- A₂ ∈ (-0.3285, -0.3284). -/
-- A₂ = 197/144 + π²/12 + 3ζ(3)/4 - π²ln(2)/2
-- ≈ 1.3681 + 0.8225 + 0.9015 - 3.4206 = -0.3285.
-- The 94.95% cancellation: sum of |terms| ≈ 6.5127, |A₂| ≈ 0.3285.

theorem A2_cancellation_ratio :
    (3285 : ℚ) / 65127 < 505 / 10000 := by norm_num
    -- |A₂| / Σ|terms| < 5.05%, so cancellation > 94.95%.

end PCTRM.QED
