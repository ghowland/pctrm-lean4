namespace PCTRM.SectorSplitting

/-- Pairwise |Δβ| differences between clock transitions. -/

/-- |Δβ_H - Δβ_Cs| = |24086/13965 - 62257/23275|.
    Common denominator: 13965 × 23275 / gcd.
    13965 = 3 × 4655, 23275 = 5 × 4655. LCM = 15 × 4655 = 69825.
    24086/13965 = 24086×5/69825 = 120430/69825.
    62257/23275 = 62257×3/69825 = 186771/69825.
    Difference = |120430 - 186771| / 69825 = 66341/69825. -/

theorem H_Cs_diff_num : (186771 : ℤ) - 120430 = 66341 := by norm_num

theorem H_Cs_dbeta_diff :
    |(24086 : ℚ) / 13965 - 62257 / 23275| = 66341 / 69825 := by
  rw [abs_of_nonpos]
  · ring
  · norm_num
  sorry

/-- 66341/69825 ∈ (0.950, 0.951). -/
theorem H_Cs_diff_bound :
    (66341 : ℚ) / 69825 > 950 / 1000 ∧ (66341 : ℚ) / 69825 < 951 / 1000 := by
  constructor <;> norm_num

/-- |Δβ_Sr - Δβ_Th229| = |41/10 - (-589/100)| = |410/100 + 589/100| = 999/100. -/
theorem Sr_Th_diff : |(41 : ℚ) / 10 - (-589 / 100)| = 999 / 100 := by
  norm_num

/-- |Δβ_Cs - Δβ_Th229| = |62257/23275 - (-589/100)|. -/
theorem Cs_Th_diff :
    (62257 : ℚ) / 23275 + 589 / 100 > 856 / 100 ∧
    (62257 : ℚ) / 23275 + 589 / 100 < 857 / 100 := by
  constructor <;> norm_num

/-- |Δβ_H - Δβ_Sr| = |24086/13965 - 41/10| = |24086/13965 - 57256.5/13965|.
    41/10 = 57255/13965? No: 41/10 × 13965/13965 = 41×1396.5... not integer.
    Use 41/10 - 24086/13965 = (41×13965 - 24086×10) / (10×13965)
    = (572565 - 240860) / 139650 = 331705/139650. -/
theorem H_Sr_diff_num : 41 * 13965 - 24086 * 10 = 331705 := by norm_num

theorem H_Sr_diff :
    |(41 : ℚ) / 10 - 24086 / 13965| = 331705 / 139650 := by
  rw [abs_of_pos]
  · ring
  · norm_num
  sorry

/-- 331705/139650 ∈ (2.374, 2.376). -/
theorem H_Sr_diff_bound :
    (331705 : ℚ) / 139650 > 2374 / 1000 ∧ (331705 : ℚ) / 139650 < 2376 / 1000 := by
  constructor <;> norm_num

/-- |Δβ_Cs - Δβ_Sr| = |62257/23275 - 41/10|.
    = |62257/23275 - 95427.5/23275|.
    41/10 × 23275/23275 = 954275/232750 ... use common denom:
    62257/23275 - 41/10 = (622570 - 954275) / 232750 = -331705/232750.
    |...| = 331705/232750. -/
theorem Cs_Sr_diff_num : 41 * 23275 - 62257 * 10 = 331705 := by norm_num

/-- 331705/232750 ∈ (1.424, 1.426). -/
theorem Cs_Sr_diff_bound :
    (331705 : ℚ) / 232750 > 1424 / 1000 ∧ (331705 : ℚ) / 232750 < 1426 / 1000 := by
  constructor <;> norm_num

/-- Sr vs Yb: both electronic, Δβ difference = 0. -/
theorem Sr_Yb_diff : (41 : ℚ) / 10 - 41 / 10 = 0 := by ring

end PCTRM.SectorSplitting
