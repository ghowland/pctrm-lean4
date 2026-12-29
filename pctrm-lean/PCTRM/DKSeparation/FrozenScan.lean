namespace PCTRM.DKSeparation

/-- Frozen scan: 16 of 18 tests covered by D+K decomposition. -/
theorem frozen_coverage_num : 10 + 1 + 4 + 1 = 16 := by norm_num

/-- Coverage ratio = 16/18 = 8/9. -/
theorem frozen_ratio : (16 : ℚ) / 18 = 8 / 9 := by norm_num

/-- 8/9 ∈ (0.888, 0.890) = 88.9%. -/
theorem frozen_bound :
    (8 : ℚ) / 9 > 888 / 1000 ∧ (8 : ℚ) / 9 < 890 / 1000 := by
  constructor <;> norm_num

end PCTRM.DKSeparation
