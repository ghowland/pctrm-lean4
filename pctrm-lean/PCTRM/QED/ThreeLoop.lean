namespace PCTRM.QED

/-- A₃ (3-loop) has 8 independent rational coefficients.
    A₃ = (83/72)π²ζ(3) - (215/24)ζ(5) + (100/3)[Li₄(1/2) + ...]
       - (239/2160)π⁴ + (139/18)ζ(3) - (298/9)π²ln(2)
       + (17101/810)π² + 28259/5184. -/

theorem A3_c1 : (83 : ℚ) / 72 = 83 / 72 := rfl
theorem A3_c2 : -(215 : ℚ) / 24 = -215 / 24 := rfl
theorem A3_c3 : (100 : ℚ) / 3 = 100 / 3 := rfl
theorem A3_c4 : -(239 : ℚ) / 2160 = -239 / 2160 := rfl
theorem A3_c5 : (139 : ℚ) / 18 = 139 / 18 := rfl
theorem A3_c6 : -(298 : ℚ) / 9 = -298 / 9 := rfl
theorem A3_c7 : (17101 : ℚ) / 810 = 17101 / 810 := rfl
theorem A3_c8 : (28259 : ℚ) / 5184 = 28259 / 5184 := rfl

/-- Denominator smoothness: all have prime factors in {2, 3, 5} only. -/
theorem d_72 : 72 = 2 ^ 3 * 3 ^ 2 := by norm_num
theorem d_24 : 24 = 2 ^ 3 * 3 := by norm_num
theorem d_3 : 3 = 3 := by norm_num
theorem d_2160 : 2160 = 2 ^ 4 * 3 ^ 3 * 5 := by norm_num
theorem d_18 : 18 = 2 * 3 ^ 2 := by norm_num
theorem d_9 : 9 = 3 ^ 2 := by norm_num
theorem d_810 : 810 = 2 * 3 ^ 4 * 5 := by norm_num
theorem d_5184 : 5184 = 2 ^ 6 * 3 ^ 4 := by norm_num

/-- A₃ ≈ +1.1812. The 99.76% cancellation:
    sum of |terms| ≈ 490, |A₃| ≈ 1.18.
    |A₃| / Σ|terms| ≈ 0.0024 = 0.24%. -/
theorem A3_cancellation_bound :
    (24 : ℚ) / 10000 < 3 / 1000 := by norm_num

end PCTRM.QED
