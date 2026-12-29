import PCTRM.Basic.Trig

namespace PCTRM.Foundation

open Real

/-- β = π/4 is the L1/L2 metric conversion factor. -/
noncomputable def β : ℝ := π / 4

/-- β = 2π / 8. -/
theorem β_eq_2pi_over_8 : β = 2 * π / 8 := by
  unfold β; ring

/-- 4β = π. -/
theorem four_β_eq_pi : 4 * β = π := by
  unfold β; ring

/-- 8β = 2π. -/
theorem eight_β_eq_2pi : 8 * β = 2 * π := by
  unfold β; ring

/-- β > 0. -/
theorem β_pos : β > 0 := by
  unfold β
  positivity

/-- β < 1. -/
theorem β_lt_one : β < 1 := by
  unfold β
  have : π < 4 := by linarith [pi_lt_315]
  linarith

/-- sin²(β/2) = sin²(π/8) = (2-√2)/4. -/
theorem sin_sq_β_half : sin (β / 2) ^ 2 = (2 - sqrt 2) / 4 := by
  have : β / 2 = π / 8 := by unfold β; ring
  rw [this]
  exact PCTRM.Trig.sin_sq_pi_div_8

/-- sin²(β) = sin²(π/4) = 1/2. -/
theorem sin_sq_β : sin β ^ 2 = 1 / 2 := by
  have : β = π / 4 := rfl
  rw [this]
  exact PCTRM.Trig.sin_sq_pi_div_4

/-- 6β = 3π/2 (lattice factor). -/
theorem six_β : 6 * β = 3 * π / 2 := by
  unfold β; ring

/-- 8β/3 = 2π/3 (string tension). -/
theorem eight_β_over_3 : 8 * β / 3 = 2 * π / 3 := by
  unfold β; ring

/-- (6β) / (8β/3) = 9/4 (proton/string ratio).
    Exact: the π cancels. -/
theorem proton_string_ratio : (6 * β) / (8 * β / 3) = 9 / 4 := by
  unfold β
  have hpi : π ≠ 0 := pi_ne_zero
  field_simp
  ring

end PCTRM.Foundation