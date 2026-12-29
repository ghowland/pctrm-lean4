import PCTRM.Basic.Combinatorics

namespace PCTRM.Octahedron

/-- Square cross-section count = C(D,2) = 3.
    Each pair of coordinate axes defines a square cross-section
    through the octahedron centre. -/
theorem cross_sections : Nat.choose 3 2 = 3 :=
  PCTRM.Combinatorics.choose_3_2

end PCTRM.Octahedron
