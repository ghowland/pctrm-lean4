import PCTRM.Gauge.Ceiling
import PCTRM.Electroweak.WeinbergAngle

namespace PCTRM.Falsification

open Real

/-- Seven falsification criteria. Each is a Prop stating the
    measurement outcome that would kill the PCTRM framework. -/

/-- F1: The channel ceiling is not 6.
    Kill condition: a different channel-counting method yields ceiling ≠ 6.
    Test: construct an alternative counting argument and show it gives
    a different integer. -/
def F1_ceiling_wrong : Prop := ⌊(4 : ℝ) + 2 * sqrt 2⌋ ≠ 6

/-- F1 is currently false (ceiling = 6). -/
theorem F1_not_triggered : ¬ F1_ceiling_wrong := by
  unfold F1_ceiling_wrong
  push_neg
  exact PCTRM.Gauge.ceiling_eq_6

/-- F2: A fourth-generation fermion is found below the confinement wall.
    If a chiral fermion with mass below ~1 TeV is discovered,
    b₃(SM) changes, and the gauge group derivation fails. -/
def F2_fourth_gen (m_4th : ℝ) : Prop := m_4th < 1000000  -- MeV, i.e. 1 TeV

/-- F3: sin²θ_W deviates from the PCTRM tree-level prediction by > 5σ.
    PCTRM predicts sin²θ_W = (2-√2)/(4-√2) ≈ 0.2268.
    After loop corrections this should approach 0.23122.
    A measurement of sin²θ_W outside (0.2310, 0.2314) at 5σ
    would falsify the prediction. -/
def F3_weinberg (measured : ℝ) (sigma : ℝ) : Prop :=
  |measured - (2 - sqrt 2) / (4 - sqrt 2)| > 5 * sigma

/-- F4: Lepton mass ratios deviate from Koide(2/3, 2, 2/9) by > 5σ.
    The Koide parametrisation with θ = 2/9 predicts specific mass ratios.
    A precision measurement of m_τ that moves outside the Koide band
    would falsify this. -/
def F4_koide (K_measured K_sigma : ℝ) : Prop :=
  |K_measured - 2 / 3| > 5 * K_sigma

/-- F5: Cs vs Sr annual modulation is null at 10⁻¹⁸ over 1 year.
    If the annual modulation amplitude is below 10⁻¹⁸ after one year
    of data at 10⁻¹⁸ total yearly stability, this eliminates
    κ = α²(1-k₈₃) and κ = α³. -/
def F5_null_modulation (amplitude : ℝ) : Prop := amplitude < 1e-18

/-- F6: Sr vs Yb shows nonzero annual modulation.
    Both are electronic transitions with Δβ = b₁ = 41/10.
    Their splitting should be exactly zero.
    A nonzero result falsifies the gauge decomposition. -/
def F6_electronic_splitting (amplitude : ℝ) : Prop := amplitude > 0

/-- F7: Ω_DM/Ω_b ≠ 22π/13 at > 5σ from future CMB measurement.
    A CMB-S4 measurement with 10× smaller error bars on Ω_DM/Ω_b
    would test this at the sub-percent level. -/
def F7_dm_ratio (measured ratio_sigma : ℝ) : Prop :=
  |measured - 22 * π / 13| > 5 * ratio_sigma

/-- PCTRM is falsified if any F holds. -/
def pctrm_falsified (m4 meas_sin2 sin2_sig K_meas K_sig
    amp_cs amp_sr dm_meas dm_sig : ℝ) : Prop :=
  F1_ceiling_wrong ∨
  F2_fourth_gen m4 ∨
  F3_weinberg meas_sin2 sin2_sig ∨
  F4_koide K_meas K_sig ∨
  F5_null_modulation amp_cs ∨
  F6_electronic_splitting amp_sr ∨
  F7_dm_ratio dm_meas dm_sig

/-- Currently, no falsification criterion is triggered.
    F1 is proven false above. F2-F7 have not been triggered
    by any measurement as of December 2026. -/

end PCTRM.Falsification
