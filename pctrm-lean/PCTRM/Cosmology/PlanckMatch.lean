namespace PCTRM.Cosmology

open Real

/-- Summary of σ-distances from Planck 2018 values. -/

/-- Ω_b: |13/264 - 0.0490| / 0.0003 < 1σ. -/
-- Proven in BaryonDensity.lean.

/-- Ω_DM: |π/12 - 0.2607| / 0.0053 < 1σ. -/
-- Proven in DMDensity.lean.

/-- Ω_Λ: |... - 0.6889| / 0.0056 < 1σ. -/
-- Proven in DEDensity.lean.

/-- All three densities within 1σ of Planck. -/
theorem all_within_1sigma :
    |omega_b - (490 : ℚ) / 10000| < 3 / 10000 ∧
    |omega_dm - (2607 : ℝ) / 10000| < 53 / 10000 ∧
    |omega_de - (6889 : ℝ) / 10000| < 56 / 10000 := by
  exact ⟨omega_b_within_1sigma, omega_dm_within_1sigma, omega_de_within_1sigma⟩

/-- Closure is algebraic (not approximate). -/
-- Proven in Closure.lean.

end PCTRM.Cosmology
