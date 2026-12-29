import PCTRM.Basic.EllipticIntegrals
import PCTRM.Basic.Combinatorics

namespace PCTRM.QED

open PCTRM.Elliptic

/-- C81a / C83a ≈ 42.112.
    The ratio of Laporta master integrals at topologies 81 and 83.

    This ratio connects the two topologies that introduce
    elliptic integrals into QED at four loops. -/

/-- The ratio is bounded between 42.11 and 42.12. -/
theorem cross_ratio : C81a / C83a > 42.11 ∧ C81a / C83a < 42.12 :=
  cross_ratio_bound

/-- 42 = 2 × 21 = 2 × C(7,2). -/
theorem fortytwo_decomp : 2 * Nat.choose 7 2 = 42 := by native_decide

/-- The ratio is near-integer, within 0.3% of 42. -/
theorem ratio_near_42 :
    |C81a / C83a - 42| < 0.13 := by
  have ⟨hlo, hhi⟩ := cross_ratio_bound
  rw [abs_lt]; constructor <;> linarith

/-- 42 connects to the combinatorial structure:
    C(7,2) = 21 is the leakage ratio denominator.
    2 × C(7,2) = 42 is the cross-topology ratio.
    7 = ceiling + 1 = the correction denominator base.
    C(7,2) = 7 × 6 / 2 = 21. -/
theorem C72_from_ceiling : Nat.choose (6 + 1) 2 = 21 := by native_decide

/-- Both master integrals are positive. -/
theorem C81a_positive : C81a > 0 := C81a_pos
theorem C83a_positive : C83a > 0 := C83a_pos

end PCTRM.QED
