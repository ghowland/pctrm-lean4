import PCTRM.PerParticle.TriangularFilter

namespace PCTRM.PerParticle

/-- Photon (N=1, triangular): parity conserving. ✓ (QED conserves parity) -/
theorem photon_parity : parity_conserved 1 := by
  apply triangular_parity
  exact ⟨2, by omega, by native_decide⟩

/-- Gluon (N=3, triangular): parity conserving. ✓ (QCD conserves parity) -/
theorem gluon_parity : parity_conserved 3 := by
  apply triangular_parity
  exact PCTRM.Combinatorics.three_is_triangular

/-- W boson (N=2, not triangular): parity violation. ✓ (weak force violates parity) -/
theorem W_parity : ¬ parity_conserved 2 := by
  apply non_triangular_parity_violation
  exact PCTRM.Combinatorics.two_not_triangular

/-- Z boson (N=4, not triangular): parity violation. ✓ -/
theorem Z_parity : ¬ parity_conserved 4 := by
  apply non_triangular_parity_violation
  exact PCTRM.Combinatorics.four_not_triangular

end PCTRM.PerParticle
