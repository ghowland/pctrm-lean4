namespace PCTRM.Koide

/-- θ = (D-1)/D² at D = 3: θ = 2/9. -/
theorem theta_from_D : (3 - 1 : ℚ) / 3 ^ 2 = 2 / 9 := by norm_num

/-- 2/9 as decimal: 0.2222... -/
theorem theta_bound :
    (2 : ℚ) / 9 > 2222 / 10000 ∧ (2 : ℚ) / 9 < 2223 / 10000 := by
  constructor <;> norm_num

end PCTRM.Koide
