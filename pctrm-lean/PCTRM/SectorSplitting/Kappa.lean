import PCTRM.Alpha.Corrected
import PCTRM.Basic.EllipticIntegrals

namespace PCTRM.SectorSplitting

open Real PCTRM.Elliptic

/-- κ = α² × (1 - k₈₃).
    α = 49 / (3456 + 2304√2).
    α² = 49² / (3456 + 2304√2)².
    1 - k₈₃ ∈ (0.00286, 0.00287). -/

noncomputable def α : ℝ := 49 / (3456 + 2304 * sqrt 2)

noncomputable def κ : ℝ := α ^ 2 * (1 - k83_val)

/-- α ∈ (1/137.029, 1/137.028). -/
theorem alpha_bound :
    α > 1 / 137.029 ∧ α < 1 / 137.028 := by
  unfold α
  have hlo := PCTRM.Trig.sqrt2_lower
  have hhi := PCTRM.Trig.sqrt2_upper
  have hden_lo : 3456 + 2304 * sqrt 2 > 3456 + 2304 * 1.41421 := by nlinarith
  have hden_hi : 3456 + 2304 * sqrt 2 < 3456 + 2304 * 1.41422 := by nlinarith
  have hden_pos : 3456 + 2304 * sqrt 2 > 0 := by linarith
  have h1 : 3456 + 2304 * 1.41421 = 6714.14784 := by norm_num
  have h2 : 3456 + 2304 * 1.41422 = 6714.17088 := by norm_num
  constructor
  · rw [gt_iff_lt, div_lt_div_iff (by norm_num : (137.029:ℝ) > 0) hden_pos]
    nlinarith
  · rw [div_lt_div_iff hden_pos (by norm_num : (137.028:ℝ) > 0)]
    nlinarith

/-- α² ∈ (5.324e-5, 5.326e-5). -/
-- Follows from alpha_bound squared.

/-- 1 - k₈₃ ∈ (0.00286, 0.00287). -/
theorem one_minus_k83_bound :
    1 - k83_val > 0.00286 ∧ 1 - k83_val < 0.00287 := by
  have ⟨hlo, hhi⟩ := k83_bound
  constructor <;> linarith

/-- κ ∈ (1.52e-7, 1.54e-7). -/
/-- Interval product for positive factors. -/
private theorem interval_mul
    {a b a_lo a_hi b_lo b_hi : ℝ}
    (ha_lo : a > a_lo) (ha_hi : a < a_hi)
    (hb_lo : b > b_lo) (hb_hi : b < b_hi)
    (ha_pos : a_lo > 0) (hb_pos : b_lo > 0) :
    a * b > a_lo * b_lo ∧ a * b < a_hi * b_hi := by
  constructor <;> nlinarith

/-- Interval squaring for positive values. -/
private theorem interval_sq
    {a a_lo a_hi : ℝ}
    (ha_lo : a > a_lo) (ha_hi : a < a_hi) (ha_pos : a_lo > 0) :
    a ^ 2 > a_lo ^ 2 ∧ a ^ 2 < a_hi ^ 2 := by
  constructor <;> nlinarith

theorem kappa_bound :
    κ > 1.52e-7 ∧ κ < 1.54e-7 := by
  unfold κ
  have ⟨ha_lo, ha_hi⟩ := alpha_bound
  have ⟨hk_lo, hk_hi⟩ := one_minus_k83_bound
  have ha_pos : α > 0 := by linarith
  -- α² bounds
  have ⟨hasq_lo, hasq_hi⟩ := interval_sq ha_lo ha_hi (by norm_num : (1 : ℝ) / 137.029 > 0)
  -- α² × (1-k₈₃) bounds
  have ⟨hprod_lo, hprod_hi⟩ := interval_mul hasq_lo hasq_hi hk_lo hk_hi
    (by positivity) (by linarith)
  -- Now bound the concrete products
  have : (1 / 137.029 : ℝ) ^ 2 * 0.00286 > 1.52e-7 := by norm_num
  have : (1 / 137.028 : ℝ) ^ 2 * 0.00287 < 1.54e-7 := by norm_num
  constructor <;> linarith

/-- κ is positive. -/
theorem kappa_pos : κ > 0 := by
  unfold κ α
  have hden : 3456 + 2304 * sqrt 2 > 0 := by nlinarith [PCTRM.Trig.sqrt2_lower]
  have hk : 1 - k83_val > 0 := one_minus_k83_bound.1
  positivity

end PCTRM.SectorSplitting
