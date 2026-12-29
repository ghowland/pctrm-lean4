namespace PCTRM.Dimension

/-- Face coincidence: 2^D = 8 selects D = 3. -/

theorem face_count : 2 ^ 3 = 8 := by norm_num

theorem face_unique :
    ∀ D : ℕ, 0 < D → 2 ^ D = 8 → D = 3 := by
  intro D hD hpow
  interval_cases D <;> simp_all <;> omega

/-- Three structural coincidences at D = 3:
    C(D,2) = 3, 2D = 6, 2^D = 8. No other D satisfies all three. -/
theorem triple_coincidence :
    ∀ D : ℕ, 0 < D →
    Nat.choose D 2 = 3 → 2 * D = 6 → 2 ^ D = 8 →
    D = 3 := by
  omega

end PCTRM.Dimension
