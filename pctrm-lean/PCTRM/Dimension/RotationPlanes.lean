import PCTRM.Basic.Combinatorics

namespace PCTRM.Dimension

/-- In D dimensions, the number of independent rotation planes is C(D,2).
    The maximum tangle count N_max = 3 sets C(D,2) = 3. -/

theorem rotation_planes (D : ℕ) : Nat.choose D 2 = D * (D - 1) / 2 :=
  Nat.choose_two_right D

theorem planes_at_D3 : Nat.choose 3 2 = 3 :=
  PCTRM.Combinatorics.choose_3_2

end PCTRM.Dimension
