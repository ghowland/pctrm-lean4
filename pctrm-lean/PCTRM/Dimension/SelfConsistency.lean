namespace PCTRM.Dimension

/-- Self-consistency: V = 2D = ceiling selects D = 3 uniquely.
    2D = 6 → D = 3. -/
theorem self_consistency :
    ∀ D : ℕ, 0 < D → 2 * D = 6 → D = 3 := by omega

/-- Check: 2 × 3 = 6. -/
theorem two_D_eq_ceiling : 2 * 3 = 6 := by norm_num

/-- For D ≠ 3, 2D ≠ 6. -/
theorem two_D_ne_ceiling :
    ∀ D : ℕ, D ≠ 3 → 2 * D ≠ 6 := by omega

end PCTRM.Dimension
