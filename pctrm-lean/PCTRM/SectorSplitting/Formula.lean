namespace PCTRM.SectorSplitting

/-- The sector splitting formula: ε = κ |Δβ| ΔΦ/c².
    ε: fractional frequency difference between two clock transitions.
    κ: gauge-gravity coupling constant.
    |Δβ|: absolute difference in effective beta coefficients.
    ΔΦ/c²: gravitational potential parameter. -/

noncomputable def sector_split (κ Δβ ΔΦ_c2 : ℝ) : ℝ :=
  κ * |Δβ| * ΔΦ_c2

/-- Linearity in κ. -/
theorem split_linear_kappa (κ₁ κ₂ Δβ ΔΦ : ℝ) :
    sector_split (κ₁ + κ₂) Δβ ΔΦ =
    sector_split κ₁ Δβ ΔΦ + sector_split κ₂ Δβ ΔΦ := by
  unfold sector_split; ring

/-- If Δβ = 0, there is no splitting (identical gauge content). -/
theorem no_split_same_gauge (κ ΔΦ : ℝ) :
    sector_split κ 0 ΔΦ = 0 := by
  unfold sector_split; simp [abs_zero, mul_zero, zero_mul]

/-- If ΔΦ = 0, there is no splitting (same gravitational potential). -/
theorem no_split_same_potential (κ Δβ : ℝ) :
    sector_split κ Δβ 0 = 0 := by
  unfold sector_split; ring

end PCTRM.SectorSplitting
