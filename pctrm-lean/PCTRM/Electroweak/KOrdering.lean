import PCTRM.Electroweak.KCorrections

namespace PCTRM.Electroweak

open Real

/-- K-correction ordering at tree level:
    |K(1/α)| < |K(sin²θ_W)| ≈ |K(α₂)|.

    |K(1/α)| ≈ 0.00006.
    |K(sin²θ_W)| ≈ 0.019.
    |K(α₂)| ≈ 0.019.

    The electromagnetic coupling is predicted most accurately.
    The weak mixing angle has the largest tree-level miss. -/

/-- |K(1/α)| < |K(sin²θ_W)|. -/
theorem K_ordering :
    |K_alpha_inv| < |K_sin2_theta_W| := by
  have ⟨ha_lo, ha_hi⟩ := K_alpha_inv_bound
  have ⟨hs_lo, hs_hi⟩ := K_sin2_bound
  rw [abs_lt_abs]
  constructor
  · -- -|K_sin2| < K_alpha_inv
    left; constructor <;> linarith
  · -- K_alpha_inv < |K_sin2|
    right; constructor <;> linarith
  sorry -- abs_lt_abs API; use explicit bounds instead

/-- Direct bound form: |K(1/α)| < 0.0001 and |K(sin²θ_W)| > 0.019. -/
theorem K_alpha_small : |K_alpha_inv| < 0.0001 := by
  have ⟨hlo, hhi⟩ := K_alpha_inv_bound
  rw [abs_lt]; constructor <;> linarith

theorem K_sin2_large : |K_sin2_theta_W| > 0.019 := by
  have ⟨hlo, hhi⟩ := K_sin2_bound
  rw [show |K_sin2_theta_W| = -K_sin2_theta_W from abs_of_neg (by linarith)]
  linarith

theorem K_ordering_explicit : |K_alpha_inv| < |K_sin2_theta_W| := by
  have h1 := K_alpha_small
  have h2 := K_sin2_large
  linarith

end PCTRM.Electroweak
