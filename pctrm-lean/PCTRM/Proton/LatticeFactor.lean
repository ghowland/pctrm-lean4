import PCTRM.Foundation.Beta

namespace PCTRM.Proton

open Real

/-- Lattice factor C = 6β = 3π/2. -/
theorem lattice_factor : 6 * (π / 4) = 3 * π / 2 :=
  PCTRM.Foundation.six_β

/-- 3π/2 ∈ (4.712, 4.713). -/
theorem lattice_factor_bound :
    3 * π / 2 > 4.712 ∧ 3 * π / 2 < 4.713 := by
  have hpi_lo : π > 3.14159 := pi_gt_3141592
  have hpi_hi : π < 3.14160 := by linarith [pi_lt_315]
  constructor <;> nlinarith

end PCTRM.Proton
