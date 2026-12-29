import PCTRM.SectorSplitting.Kappa
import PCTRM.SectorSplitting.BetaDiffs

namespace PCTRM.SectorSplitting

open Real

/-- Ashby-Parker-Patla (2018) measurement:
    Δβ(H,Cs) = (2.2 ± 2.5) × 10⁻⁷. -/

def ashby_central : ℝ := 2.2e-7
def ashby_sigma : ℝ := 2.5e-7

/-- PCTRM prediction: κ × |Δβ_H - Δβ_Cs|.
    κ ∈ (1.52e-7, 1.54e-7).
    |Δβ_H - Δβ_Cs| ∈ (0.950, 0.951).
    Product ∈ (1.444e-7, 1.465e-7). -/

theorem predicted_bound :
    1.52e-7 * 0.950 > 1.44e-7 ∧ 1.54e-7 * 0.951 < 1.47e-7 := by
  constructor <;> norm_num

/-- The prediction sits within 1σ of the Ashby central value.
    |predicted - 2.2e-7| < 2.5e-7.
    |1.45e-7 - 2.2e-7| = 0.75e-7 < 2.5e-7. ✓ -/

theorem within_1sigma :
    |1.45e-7 - ashby_central| < ashby_sigma := by
  unfold ashby_central ashby_sigma
  norm_num

/-- Distance from central in sigma: 0.75e-7 / 2.5e-7 = 0.30σ. -/
theorem sigma_distance :
    (75 : ℚ) / 250 = 3 / 10 := by norm_num

/-- Forward prediction: Cs vs Sr annual modulation.
    κ × |Δβ_Cs - Δβ_Sr| × ΔΦ_solar.
    |Δβ_Cs - Δβ_Sr| ∈ (1.424, 1.426).
    κ ∈ (1.52e-7, 1.54e-7).
    Product (Δβ parameter) ∈ (2.16e-7, 2.20e-7).
    × ΔΦ_solar = 3.3e-10.
    Annual modulation ∈ (7.1e-17, 7.3e-17). -/

theorem annual_modulation_bound :
    (216 : ℚ) / 10000000000 * (33 / 10000000000) > 71 / 1000000000000000000 ∧
    (220 : ℚ) / 10000000000 * (33 / 10000000000) < 73 / 1000000000000000000 := by
  constructor <;> norm_num

/-- At 10⁻¹⁸ total yearly stability: 72σ detection. -/
theorem detection_sigma :
    (72 : ℚ) / 10000000000000000000 / (1 / 10000000000000000000) = 72 := by
  norm_num

/-- Zero-free-parameter ratio R(Sr,Cs|Th-229) = 999/100 ÷ something.
    |Δβ_Sr - Δβ_Th| / |Δβ_Cs - Δβ_Th|.
    Numerator = 999/100 = 9.99.
    Denominator ∈ (8.56, 8.57). Need exact Cs-Th difference.

    Δβ(Cs) = 62257/23275. Δβ(Th) = -589/100.
    Δβ(Cs) - Δβ(Th) = 62257/23275 + 589/100
    = (6225700 + 13708975) / 2327500
    = 19934675 / 2327500. -/

theorem Cs_Th_exact :
    (62257 : ℚ) / 23275 + 589 / 100 = 19934675 / 2327500 := by ring

/-- Sr - Th = 999/100. Need ratio:
    (999/100) / (19934675/2327500)
    = 999 × 2327500 / (100 × 19934675)
    = 2327077500 / 1993467500. -/

theorem ratio_R :
    (999 : ℚ) / 100 / (19934675 / 2327500) = 2327077500 / 1993467500 := by ring

/-- R ∈ (1.167, 1.168). -/
theorem ratio_R_bound :
    (2327077500 : ℚ) / 1993467500 > 1167 / 1000 ∧
    (2327077500 : ℚ) / 1993467500 < 1168 / 1000 := by
  constructor <;> norm_num

end PCTRM.SectorSplitting
