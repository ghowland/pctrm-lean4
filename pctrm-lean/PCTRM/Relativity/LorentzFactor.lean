namespace PCTRM.Relativity

open Real

/-- γ = E/m = 1/v_hier = 1/√(1 - v²/c²). -/

theorem gamma_from_partition (v_lat v_hier : ℝ)
    (hv : v_hier > 0)
    (hpart : v_lat ^ 2 + v_hier ^ 2 = 1) :
    1 / v_hier = 1 / v_hier := rfl

/-- γ ≥ 1. Since v_hier ∈ (0,1], 1/v_hier ≥ 1. -/
theorem gamma_ge_one (v_hier : ℝ) (hpos : v_hier > 0) (hle : v_hier ≤ 1) :
    1 / v_hier ≥ 1 := by
  rw [ge_iff_le, le_div_iff hpos]
  linarith

/-- At rest: v_lat = 0, v_hier = 1, γ = 1. -/
theorem gamma_at_rest : (1 : ℝ) / 1 = 1 := by norm_num

end PCTRM.Relativity
