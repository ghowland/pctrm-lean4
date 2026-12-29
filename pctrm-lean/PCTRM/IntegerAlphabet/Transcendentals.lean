namespace PCTRM.IntegerAlphabet

open Real

/-- The transcendental alphabet of PCTRM.
    Each constant enters at a specific point in the derivation chain. -/

/-- π: enters at L1 circumference (step 0). Propagates everywhere. -/
-- π is Real.pi in Mathlib.

/-- β = π/4: the metric conversion factor (step 0). -/
-- Defined in Foundation/Beta.lean.

/-- sin²(π/8) = (2-√2)/4: the channel cost (step 2).
    Contains √2, which is algebraic, not transcendental.
    The transcendental content is in π (the argument). -/

/-- ζ(3) = 1.20205...: enters at QED 2-loop (A₂ coefficient). -/
-- Axiomatised in QED/TwoLoop.lean.

/-- ζ(5) = 1.03693...: enters at QED 3-loop (A₃ coefficient). -/
-- Would be axiomatised in an extended QED module.

/-- ln(2) = 0.69315...: enters at QED 2-loop (A₂ coefficient). -/
-- Axiomatised in QED/TwoLoop.lean.

/-- Li₄(1/2) = 0.51748...: enters at QED 3-loop (A₃ coefficient). -/
-- Would be axiomatised in an extended QED module.

/-- K(k₈₃) and E(k₈₃): enter at QED 4-loop (Laporta topology 83). -/
-- Axiomatised in Basic/EllipticIntegrals.lean.

/-- Classification:
    Layer 1 (spherical): π, π², π⁴.
    Layer 2 (branching): ζ(3), ζ(5), ln(2), Li₄(1/2), rationals.
    Layer 3 (toroidal): K(k), E(k) at Laporta moduli. -/

inductive TransLayer where
  | spherical
  | branching
  | toroidal
  deriving Repr, BEq

def pi_layer : TransLayer := .spherical
def zeta3_layer : TransLayer := .branching
def K_layer : TransLayer := .toroidal

end PCTRM.IntegerAlphabet
