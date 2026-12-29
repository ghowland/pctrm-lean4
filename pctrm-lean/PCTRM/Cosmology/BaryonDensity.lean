namespace PCTRM.Cosmology

/-- Ω_b = 13/264. -/
def omega_b : ℚ := 13 / 264

/-- 13/264 ∈ (0.04924, 0.04925). -/
theorem omega_b_bound :
    omega_b > 4924 / 100000 ∧ omega_b < 4925 / 100000 := by
  unfold omega_b; constructor <;> norm_num

/-- Planck 2018: Ω_b = 0.0490 ± 0.0003. -/
def omega_b_planck : ℚ := 490 / 10000
def omega_b_planck_sigma : ℚ := 3 / 10000

/-- |Ω_b - Ω_b_planck| / σ < 1. Within 1σ. -/
theorem omega_b_within_1sigma :
    |omega_b - omega_b_planck| < omega_b_planck_sigma := by
  unfold omega_b omega_b_planck omega_b_planck_sigma; norm_num

/-- 264 = 8 × 33 = 2³ × 3 × 11. -/
theorem d_264 : 264 = 2 ^ 3 * 3 * 11 := by norm_num

/-- 13 is prime. -/
theorem thirteen_prime : Nat.Prime 13 := by native_decide

end PCTRM.Cosmology
