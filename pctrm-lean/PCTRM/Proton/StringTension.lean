import PCTRM.Foundation.Beta

namespace PCTRM.Proton

open Real

/-- String tension parameter: 8β/3 = 2π/3. -/
theorem string_tension : 8 * (π / 4) / 3 = 2 * π / 3 :=
  PCTRM.Foundation.eight_β_over_3

/-- 2π/3 ∈ (2.094, 2.095). -/
theorem string_tension_bound :
    2 * π / 3 > 2.094 ∧ 2 * π / 3 < 2.095 := by
  have hpi_lo : π > 3.14159 := pi_gt_3141592
  have hpi_hi : π < 3.14160 := by linarith [pi_lt_315]
  constructor <;> nlinarith

end PCTRM.Proton
