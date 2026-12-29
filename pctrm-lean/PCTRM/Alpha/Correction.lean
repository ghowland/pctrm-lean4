import PCTRM.Alpha.TreeLevel

namespace PCTRM.Alpha

open Real

/-- The 48/49 correction: 1 - 1/C² where C = ceiling + 1 = 7. -/
theorem correction_origin : 1 - 1 / (7 : ℚ) ^ 2 = 48 / 49 := by ring

/-- (72 + 48√2) × 48/49 = (3456 + 2304√2)/49. -/
theorem corrected_form :
    (72 + 48 * sqrt 2) * (48 / 49) = (3456 + 2304 * sqrt 2) / 49 := by
  ring

end PCTRM.Alpha
