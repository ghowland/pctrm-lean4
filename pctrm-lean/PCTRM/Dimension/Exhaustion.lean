import PCTRM.Basic.Combinatorics

namespace PCTRM.Dimension

/-- Case analysis for D = 1,2,3,4,5. -/

theorem D1_planes : Nat.choose 1 2 = 0 := by native_decide
theorem D2_planes : Nat.choose 2 2 = 1 := by native_decide
theorem D3_planes : Nat.choose 3 2 = 3 := by native_decide
theorem D4_planes : Nat.choose 4 2 = 6 := by native_decide
theorem D5_planes : Nat.choose 5 2 = 10 := by native_decide

/-- Only D = 3 gives C(D,2) = 3. -/
theorem only_D3 :
    ∀ D : ℕ, 1 ≤ D → D ≤ 5 → Nat.choose D 2 = 3 → D = 3 := by
  intro D hlo hhi hC
  interval_cases D <;> simp_all [Nat.choose] <;> omega

/-- For D ≥ 4, C(D,2) ≥ 6 > 3. -/
theorem large_D (D : ℕ) (hD : 4 ≤ D) : Nat.choose D 2 ≥ 6 := by
  rw [Nat.choose_two_right]
  have : D * (D - 1) ≥ 12 := by omega
  omega
  
end PCTRM.Dimension