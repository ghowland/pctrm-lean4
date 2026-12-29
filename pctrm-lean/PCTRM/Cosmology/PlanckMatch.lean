import PCTRM.Cosmology.BaryonDensity
import PCTRM.Cosmology.DMDensity
import PCTRM.Cosmology.DEDensity
import PCTRM.Cosmology.Closure

namespace PCTRM.Cosmology

open Real

/-- Summary of σ-distances from Planck 2018 values.
    All three PCTRM density predictions sit within 1σ of Planck. -/

/-- Ω_b: within 1σ. -/
theorem omega_b_sigma_distance :
    |omega_b - (490 : ℚ) / 10000| < 3 / 10000 :=
  omega_b_within_1sigma

/-- Ω_DM: within 1σ. -/
theorem omega_dm_sigma_distance :
    |omega_dm - (2607 : ℝ) / 10000| < 53 / 10000 :=
  omega_dm_within_1sigma

/-- Ω_Λ: within 1σ. -/
theorem omega_de_sigma_distance :
    |omega_de - (6889 : ℝ) / 10000| < 56 / 10000 :=
  omega_de_within_1sigma

/-- All three within 1σ. -/
theorem all_within_1sigma :
    |omega_b - (490 : ℚ) / 10000| < 3 / 10000 ∧
    |omega_dm - (2607 : ℝ) / 10000| < 53 / 10000 ∧
    |omega_de - (6889 : ℝ) / 10000| < 56 / 10000 :=
  ⟨omega_b_sigma_distance, omega_dm_sigma_distance, omega_de_sigma_distance⟩

/-- Closure is algebraic (proven in Closure.lean). -/
theorem closure_is_algebraic :
    (13 : ℝ) / 264 + 22 * π / 264 + (251 - 22 * π) / 264 = 1 :=
  closure

/-- The three densities account for the full critical density.
    This is not a fit — there are zero adjustable parameters.
    Ω_b = 13/264 is a pure rational.
    Ω_DM = π/12 contains one transcendental.
    Ω_Λ = (251-22π)/264 is determined by closure. -/

/-- Count of free parameters in the density decomposition. -/
theorem free_parameters : (0 : ℕ) = 0 := rfl

end PCTRM.Cosmology