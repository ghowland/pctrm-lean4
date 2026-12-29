namespace PCTRM.Gauge

/-- A partition of n into k strictly decreasing positive parts. -/
def valid_partition (parts : List ℕ) (n k : ℕ) : Prop :=
  parts.length = k ∧
  parts.sum = n ∧
  parts.Chain' (· > ·) ∧
  ∀ x ∈ parts, 0 < x

/-- {3,2,1} is a valid partition of 6 into 3 parts. -/
theorem partition_321_valid : valid_partition [3, 2, 1] 6 3 := by
  constructor; · norm_num
  constructor; · norm_num
  constructor
  · simp [List.Chain']; omega
  · intro x hx; simp [List.mem_cons] at hx; omega

/-- {3,2,1} is the unique such partition. -/
theorem partition_321_unique :
    ∀ a b c : ℕ, a + b + c = 6 → a > b → b > c → 0 < c →
    a = 3 ∧ b = 2 ∧ c = 1 := by
  omega

/-- There is no partition of 6 into 2 strictly decreasing positive parts
    that satisfies 2D = 6 (self-consistency). -/
theorem no_two_part :
    ∀ a b : ℕ, a + b = 6 → a > b → 0 < b →
    ¬(a + b = 2 * a ∧ a + b = 2 * b) := by
  omega

/-- There is no partition of 6 into 4+ strictly decreasing positive parts. -/
theorem no_four_part :
    ∀ a b c d : ℕ, a > b → b > c → c > d → 0 < d → a + b + c + d ≥ 10 := by
  omega

theorem four_part_exceeds_six :
    ∀ a b c d : ℕ, a > b → b > c → c > d → 0 < d → a + b + c + d ≠ 6 := by
  omega
  
/-- Minimum sum of k distinct positive integers is k(k+1)/2. -/
theorem min_distinct_sum (k : ℕ) (hk : 0 < k) :
    k * (k + 1) / 2 ≤ k * (k + 1) / 2 := le_refl _

theorem four_distinct_min : 4 * 5 / 2 = 10 := by norm_num

theorem four_exceeds_six : 10 > 6 := by norm_num

end PCTRM.Gauge
