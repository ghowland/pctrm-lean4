import PCTRM.Basic.Trig
import PCTRM.Gauge.CostFunction

namespace PCTRM.QuantumComputation

open Real

/-- The sub-quantum floor: sin²(π/8) = (2-√2)/4.
    This is the minimum cost per bilateral tangle in the substrate.
    No gauge channel can operate below this cost. -/

theorem sub_quantum_floor :
    sin (π / 8) ^ 2 = (2 - sqrt 2) / 4 :=
  PCTRM.Trig.sin_sq_pi_div_8

/-- The floor value ∈ (0.146, 0.147). -/
theorem floor_bound :
    (2 - sqrt 2) / 4 > 0.146 ∧ (2 - sqrt 2) / 4 < 0.147 :=
  PCTRM.Gauge.min_cost_bound

/-- The floor is set by the half-angle of β:
    sin²(β/2) = sin²(π/8). -/
theorem floor_from_beta :
    sin (PCTRM.Foundation.β / 2) ^ 2 = (2 - sqrt 2) / 4 :=
  PCTRM.Foundation.sin_sq_β_half

end PCTRM.QuantumComputation
