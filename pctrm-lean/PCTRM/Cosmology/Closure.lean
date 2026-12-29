import PCTRM.Cosmology.BaryonDensity
import PCTRM.Cosmology.DMDensity
import PCTRM.Cosmology.DEDensity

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

/-- Restate with explicit substitution of each density formula. -/
theorem closure_explicit :
    (13 : ℝ) / 264 + π / 12 + (251 - 22 * π) / 264 = 1 := by
  rw [omega_dm_as_fraction]
  exact closure

/-- The cancellation structure: the π-dependent terms sum to zero.
    22π/264 + (-22π/264) = 0. -/
theorem pi_cancellation : (22 : ℝ) * π / 264 + (-(22 * π)) / 264 = 0 := by
  field_simp; ring

/-- The rational residue: (13 + 251)/264 = 264/264 = 1. -/
theorem rational_residue : (13 : ℚ) / 264 + 251 / 264 = 1 := by norm_num

end PCTRM.Cosmology
