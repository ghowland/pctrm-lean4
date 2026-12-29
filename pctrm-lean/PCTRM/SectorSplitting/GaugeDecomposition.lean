namespace PCTRM.SectorSplitting

/-- Gauge decomposition of clock transitions.
    Each transition has weights (w₁, w₂, w₃) with w₁ + w₂ + w₃ = 1.
    Effective beta: Δβ = w₁ b₁ + w₂ b₂ + w₃ b₃. -/

/-- Optical electronic transitions: w₁ = 1, w₂ = 0, w₃ = 0. -/
theorem electronic_weights : (1 : ℚ) + 0 + 0 = 1 := by norm_num

theorem electronic_dbeta : (1 : ℚ) * (41 / 10) + 0 * (-19 / 6) + 0 * (-7) = 41 / 10 := by ring

/-- H maser: α² sensitivity (exponent 2), proton anomalous fraction 1793/2793.
    w₁ = (2 + 1 × (1 - 1793/2793)) / 3 = (2 + 1000/2793) / 3
    w₃ = (1 × 1793/2793) / 3 = 1793/8379. -/

theorem H_w3 : (1 : ℚ) * (1793 / 2793) / 3 = 1793 / 8379 := by ring

theorem H_w1 : ((2 : ℚ) + 1 * (1 - 1793 / 2793)) / 3 = 6586 / 8379 := by ring

theorem H_weights_sum : (6586 : ℚ) / 8379 + 0 + 1793 / 8379 = 1 := by ring

theorem H_dbeta :
    (6586 : ℚ) / 8379 * (41 / 10) + 1793 / 8379 * (-7) =
    (6586 * 41 - 1793 * 70) / 83790 := by ring

/-- Evaluate H Δβ numerator: 6586 × 41 = 270026. 1793 × 70 = 125510.
    270026 - 125510 = 144516.
    Δβ(H) = 144516 / 83790. -/
theorem H_dbeta_num : 6586 * 41 - 1793 * 70 = 144516 := by norm_num

theorem H_dbeta_val : (144516 : ℚ) / 83790 = 24086 / 13965 := by norm_num

/-- Δβ(H) ∈ (1.724, 1.726). -/
theorem H_dbeta_bound :
    (24086 : ℚ) / 13965 > 1724 / 1000 ∧ (24086 : ℚ) / 13965 < 1726 / 1000 := by
  constructor <;> norm_num

/-- Cs: α⁴ sensitivity (exponent 4), anomalous fraction 1793/2793.
    w₁ = (4 + 1 × (1 - 1793/2793)) / 5 = (4 + 1000/2793) / 5
    w₃ = (1 × 1793/2793) / 5 = 1793/13965. -/

theorem Cs_w3 : (1 : ℚ) * (1793 / 2793) / 5 = 1793 / 13965 := by ring

theorem Cs_w1 : ((4 : ℚ) + 1 * (1 - 1793 / 2793)) / 5 = 12172 / 13965 := by ring

theorem Cs_weights_sum : (12172 : ℚ) / 13965 + 0 + 1793 / 13965 = 1 := by ring

theorem Cs_dbeta :
    (12172 : ℚ) / 13965 * (41 / 10) + 1793 / 13965 * (-7) =
    (12172 * 41 - 1793 * 70) / 139650 := by ring

/-- Evaluate Cs Δβ numerator: 12172 × 41 = 499052. 1793 × 70 = 125510.
    499052 - 125510 = 373542.
    Δβ(Cs) = 373542 / 139650. -/
theorem Cs_dbeta_num : 12172 * 41 - 1793 * 70 = 373542 := by norm_num

theorem Cs_dbeta_val : (373542 : ℚ) / 139650 = 62257 / 23275 := by norm_num

/-- Δβ(Cs) ∈ (2.674, 2.676). -/
theorem Cs_dbeta_bound :
    (62257 : ℚ) / 23275 > 2674 / 1000 ∧ (62257 : ℚ) / 23275 < 2676 / 1000 := by
  constructor <;> norm_num

/-- Th-229: w₁ = 1/10, w₃ = 9/10. -/
theorem Th229_weights_sum : (1 : ℚ) / 10 + 0 + 9 / 10 = 1 := by norm_num

theorem Th229_dbeta :
    (1 : ℚ) / 10 * (41 / 10) + 9 / 10 * (-7) = -589 / 100 := by ring

/-- Δβ(Th-229) = -5.89. -/
theorem Th229_dbeta_bound :
    (-589 : ℚ) / 100 = -589 / 100 := rfl

end PCTRM.SectorSplitting
