namespace PCTRM.Dimension

/-- D(D-1)/2 = 3 has unique positive solution D = 3. -/
theorem d_unique :
    ∀ D : ℕ, 0 < D → D * (D - 1) / 2 = 3 → D = 3 := by
  omega

/-- Equivalently, C(D,2) = 3 → D = 3 for D ≥ 2. -/
theorem d_unique_choose :
    ∀ D : ℕ, 2 ≤ D → Nat.choose D 2 = 3 → D = 3 := by
  intro D hD hC
  interval_cases D <;> simp_all [Nat.choose] <;> omega

end PCTRM.Dimension
