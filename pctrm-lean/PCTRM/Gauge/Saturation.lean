namespace PCTRM.Gauge

/-- Saturation: partition sum equals ceiling.
    3 + 2 + 1 = 6 = ceiling. -/
theorem saturation : 3 + 2 + 1 = 6 := by norm_num

/-- Saturation is the self-consistency condition V = 2D = ceiling.
    At D = 3: 2 × 3 = 6. -/
theorem saturation_2D : 2 * 3 = 6 := by norm_num

/-- Saturation prevents additional gauge channels:
    if the ceiling is 6 and the partition sums to 6,
    no additional part can be added without exceeding the ceiling. -/
theorem no_additional_channel (n : ℕ) (hn : 0 < n) :
    3 + 2 + 1 + n > 6 := by omega

end PCTRM.Gauge
