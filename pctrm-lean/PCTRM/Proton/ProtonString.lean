import PCTRM.Foundation.Beta

namespace PCTRM.Proton

open Real

/-- Proton/string ratio: (3π/2) / (2π/3) = 9/4.
    The π cancels exactly. -/
theorem proton_string_ratio : (3 * π / 2) / (2 * π / 3) = 9 / 4 :=
  PCTRM.Foundation.proton_string_ratio

/-- 9/4 = 2.250 exactly. -/
theorem ratio_exact : (9 : ℚ) / 4 = 9 / 4 := rfl

theorem ratio_decimal : (9 : ℚ) / 4 = 225 / 100 := by norm_num

end PCTRM.Proton
