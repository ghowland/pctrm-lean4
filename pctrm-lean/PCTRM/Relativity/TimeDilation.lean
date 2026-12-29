namespace PCTRM.Relativity

open Real

/-- τ/t = 1/γ = v_hier = √(1 - v²/c²). -/

theorem time_dilation (v c : ℝ) (hc : c > 0) (hv : v ^ 2 < c ^ 2) :
    sqrt (1 - v ^ 2 / c ^ 2) = sqrt ((c ^ 2 - v ^ 2) / c ^ 2) := by
  congr 1; field_simp; ring

/-- At v = 0: τ/t = 1 (no dilation). -/
theorem no_dilation : sqrt (1 - (0 : ℝ) ^ 2 / 1 ^ 2) = 1 := by
  simp [sqrt_one]

/-- Muon time dilation: γ = 29.3, lifetime ratio = 29.3.
    τ_lab / τ_rest = γ.
    64.4 μs / 2.197 μs ≈ 29.3. -/
theorem muon_dilation :
    (644 : ℚ) / 10 / (2197 / 1000) > 293 / 10 ∧
    (644 : ℚ) / 10 / (2197 / 1000) < 294 / 10 := by
  constructor <;> norm_num

end PCTRM.Relativity
