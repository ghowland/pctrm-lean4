import PCTRM.Electroweak.KCorrections

namespace PCTRM.Electroweak

/-- The K-correction product rule.
    If a = b × c then K(a) = K(b) + K(c) + K(b)K(c).
    For 1/α₂ = (1/α_em) × sin²θ_W:
    K(1/α₂) = K(1/α_em) + K(sin²θ_W) + K(1/α_em) × K(sin²θ_W).

    The cross term is O(10⁻⁵) × O(10⁻²) = O(10⁻⁷), negligible.
    At leading order: K(1/α₂) ≈ K(1/α_em) + K(sin²θ_W). -/

theorem k_product_rule (kb kc : ℚ) :
    (1 + kb) * (1 + kc) - 1 = kb + kc + kb * kc := by ring

/-- The cross term is negligible: |K(α) × K(sin²θ)| < 10⁻⁵. -/
theorem cross_term_small :
    |K_alpha_inv * K_sin2_theta_W| < 1e-5 := by
  have h1 := K_alpha_small
  have h2 : |K_sin2_theta_W| < 0.020 := by
    have ⟨hlo, hhi⟩ := K_sin2_bound
    rw [abs_lt]; constructor <;> linarith
  calc |K_alpha_inv * K_sin2_theta_W|
      = |K_alpha_inv| * |K_sin2_theta_W| := abs_mul _ _
    _ < 0.0001 * 0.020 := by apply mul_lt_mul h1 h2.le (abs_nonneg _) (by norm_num)
    _ = 0.000002 := by norm_num
    _ < 1e-5 := by norm_num

/-- The sum K(1/α) + K(sin²θ_W) is approximately K(1/α₂).
    Both K(1/α) and K(sin²θ_W) are negative (predictions below measured).
    K(1/α) ≈ -0.00006, K(sin²θ_W) ≈ -0.019.
    Sum ≈ -0.019. -/

theorem K_sum_bound :
    K_alpha_inv + K_sin2_theta_W > -0.0201 ∧
    K_alpha_inv + K_sin2_theta_W < -0.0190 := by
  have ⟨ha_lo, ha_hi⟩ := K_alpha_inv_bound
  have ⟨hs_lo, hs_hi⟩ := K_sin2_bound
  constructor <;> linarith

end PCTRM.Electroweak
