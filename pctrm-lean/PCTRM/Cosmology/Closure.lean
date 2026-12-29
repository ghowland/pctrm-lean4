namespace PCTRM.Cosmology

open Real

/-- Algebraic closure: Ω_b + Ω_DM + Ω_Λ = 1.
    13/264 + 22π/264 + (251 - 22π)/264
    = (13 + 22π + 251 - 22π) / 264
    = 264/264 = 1.
    The π terms cancel exactly. This is an identity, not a numerical coincidence. -/

theorem closure :
    (13 : ℝ) / 264 + 22 * π / 264 + (251 - 22 * π) / 264 = 1 := by
  field_simp
  ring

/-- The Ω_DM = 22π/264 form makes the cancellation manifest. -/
theorem omega_dm_as_fraction : π / 12 = 22 * π / 264 := by ring

/-- Restate closure using the named definitions.
    omega_b (ℚ) must be cast to ℝ. -/
theorem closure_named :
    (omega_b : ℝ) + omega_dm + omega_de = 1 := by
  unfold omega_b omega_dm omega_de
  simp [Rat.cast_div, Rat.cast_ofNat]
  field_simp
  ring

end PCTRM.Cosmology
