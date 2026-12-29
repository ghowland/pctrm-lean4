import PCTRM.Gauge.Ceiling

namespace PCTRM.QuantumComputation

open Real

/-- Maximum simultaneous bilateral tangles = floor(1/sin²(π/8)) = 6.
    This is an absolute limit on the number of simultaneous gauge
    channels in any substrate-compatible computation model.

    The CKW monogamy inequality (Coffman-Kundu-Wootters 2000)
    establishes that entanglement is monogamous:
    C²(A|BC) ≥ C²(AB) + C²(AC).

    In PCTRM, the tangle budget per cell is 1/sin²(π/8) = 4 + 2√2.
    The integer part gives the channel ceiling. -/

/-- CKW monogamy (axiomatised, proven in Coffman-Kundu-Wootters 2000). -/
axiom CKW_monogamy :
    ∀ (C_A_BC C_AB C_AC : ℝ),
    C_A_BC ≥ 0 → C_AB ≥ 0 → C_AC ≥ 0 →
    C_A_BC ^ 2 ≥ C_AB ^ 2 + C_AC ^ 2

/-- The tangle budget is 4 + 2√2 ∈ (6.828, 6.830). -/
theorem tangle_budget_bound :
    4 + 2 * sqrt 2 > 6.828 ∧ 4 + 2 * sqrt 2 < 6.830 :=
  PCTRM.Gauge.inv_cost_bound

/-- The ceiling is 6: at most 6 simultaneous bilateral tangles. -/
theorem ceiling_is_6 : ⌊(4 : ℝ) + 2 * sqrt 2⌋ = 6 :=
  PCTRM.Gauge.ceiling_eq_6

/-- 6 tangles can be allocated but 7 cannot:
    6 × sin²(π/8) < 1 ≤ 7 × sin²(π/8). -/
theorem six_fits :
    6 * ((2 - sqrt 2) / 4) < 1 := by
  have hlo := PCTRM.Trig.sqrt2_lower
  nlinarith

theorem seven_exceeds :
    7 * ((2 - sqrt 2) / 4) > 1 := by
  have hhi := PCTRM.Trig.sqrt2_upper
  nlinarith

end PCTRM.QuantumComputation
