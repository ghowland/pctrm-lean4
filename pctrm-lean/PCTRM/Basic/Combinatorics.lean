import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Factorial.Basic

namespace PCTRM.Combinatorics

theorem choose_3_2 : Nat.choose 3 2 = 3 := by native_decide

theorem choose_4_2 : Nat.choose 4 2 = 6 := by native_decide

theorem choose_5_2 : Nat.choose 5 2 = 10 := by native_decide

theorem choose_7_2 : Nat.choose 7 2 = 21 := by native_decide

/-- Triangular numbers: T(n) = n(n+1)/2. -/
def triangular (n : ℕ) : ℕ := n * (n + 1) / 2

theorem triangular_1 : triangular 1 = 1 := by native_decide
theorem triangular_2 : triangular 2 = 3 := by native_decide
theorem triangular_3 : triangular 3 = 6 := by native_decide
theorem triangular_4 : triangular 4 = 10 := by native_decide

/-- A number is triangular if it equals C(d,2) for some d ≥ 2. -/
def is_triangular (n : ℕ) : Prop := ∃ d : ℕ, 2 ≤ d ∧ Nat.choose d 2 = n

theorem three_is_triangular : is_triangular 3 := ⟨3, by omega, by native_decide⟩
theorem six_is_triangular : is_triangular 6 := ⟨4, by omega, by native_decide⟩
theorem ten_is_triangular : is_triangular 10 := ⟨5, by omega, by native_decide⟩

theorem two_not_triangular : ¬ is_triangular 2 := by
  intro ⟨d, hd, hc⟩
  interval_cases d <;> simp_all [Nat.choose] <;> omega

theorem four_not_triangular : ¬ is_triangular 4 := by
  intro ⟨d, hd, hc⟩
  interval_cases d <;> simp_all [Nat.choose] <;> omega

theorem five_not_triangular : ¬ is_triangular 5 := by
  intro ⟨d, hd, hc⟩
  interval_cases d <;> simp_all [Nat.choose] <;> omega

end PCTRM.Combinatorics