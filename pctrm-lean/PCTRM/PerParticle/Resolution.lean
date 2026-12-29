import PCTRM.Basic.Combinatorics

namespace PCTRM.PerParticle

/-- For each SM particle, the effective dimension D_eff is determined
    by N_max = C(D_eff, 2). If N_max is triangular, D_eff is integer. -/

/-- Photon: N = 1, C(2,2) = 1, D_eff = 2. -/
theorem photon_D : Nat.choose 2 2 = 1 := by native_decide

/-- Gluon: N = 3, C(3,2) = 3, D_eff = 3. -/
theorem gluon_D : Nat.choose 3 2 = 3 := by native_decide

/-- W boson: N = 2, not triangular, D_eff non-integer. -/
theorem W_not_triangular : ¬ PCTRM.Combinatorics.is_triangular 2 :=
  PCTRM.Combinatorics.two_not_triangular

/-- Z boson: N = 4, not triangular, D_eff non-integer. -/
theorem Z_not_triangular : ¬ PCTRM.Combinatorics.is_triangular 4 :=
  PCTRM.Combinatorics.four_not_triangular

/-- Higgs: N = 5, not triangular, D_eff non-integer. -/
theorem Higgs_not_triangular : ¬ PCTRM.Combinatorics.is_triangular 5 :=
  PCTRM.Combinatorics.five_not_triangular

end PCTRM.PerParticle
