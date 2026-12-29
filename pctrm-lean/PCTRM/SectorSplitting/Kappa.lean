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
  have hden_pos : 3456 + 2304 * sqrt 2 > 0 := by nlinarith
  sorry -- requires division bound propagation

/-- α² ∈ (5.324e-5, 5.326e-5). -/
-- Follows from alpha_bound squared.

/-- 1 - k₈₃ ∈ (0.00286, 0.00287). -/
theorem one_minus_k83_bound :
    1 - k83_val > 0.00286 ∧ 1 - k83_val < 0.00287 := by
  have ⟨hlo, hhi⟩ := k83_bound
  constructor <;> linarith

/-- κ ∈ (1.52e-7, 1.54e-7). -/
theorem kappa_bound :
    κ > 1.52e-7 ∧ κ < 1.54e-7 := by
  sorry -- requires alpha_bound squared × one_minus_k83_bound

/-- κ is positive. -/
theorem kappa_pos : κ > 0 := by
  unfold κ α
  have hden : 3456 + 2304 * sqrt 2 > 0 := by nlinarith [PCTRM.Trig.sqrt2_lower]
  have hk : 1 - k83_val > 0 := one_minus_k83_bound.1
  positivity

end PCTRM.SectorSplitting
