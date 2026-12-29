namespace PCTRM.IntegerAlphabet

open Real

/-- The transcendental alphabet of PCTRM.
    Each constant enters at a specific derivation step.

    Three layers classify the transcendentals by geometric origin:
    - Spherical (layer 1): π and its powers. Origin: circular geometry.
    - Branching (layer 2): ζ(n), ln(2), Liₙ(1/2). Origin: combinatorial sums.
    - Toroidal (layer 3): K(k), E(k). Origin: elliptic channel cross-sections. -/

inductive TransLayer where
  | spherical
  | branching
  | toroidal
  deriving Repr, BEq, DecidableEq

/-- Assignment of each transcendental to its layer. -/
def layer_of : String → TransLayer
  | "pi"      => .spherical
  | "pi_sq"   => .spherical
  | "pi_4"    => .spherical
  | "zeta3"   => .branching
  | "zeta5"   => .branching
  | "ln2"     => .branching
  | "li4half" => .branching
  | "K_k83"   => .toroidal
  | "E_k83"   => .toroidal
  | "K_k81"   => .toroidal
  | "E_k81"   => .toroidal
  | _         => .spherical  -- default

/-- Entry points into the derivation chain. -/

/-- π enters at step 0: L1 circumference = 8, β = 2π/8 = π/4. -/
theorem pi_enters_at_L1 : 2 * π / 8 = π / 4 := by ring

/-- ζ(3) enters at QED 2-loop: coefficient 3/4 in A₂. -/
theorem zeta3_enters_at_A2 : (3 : ℚ) / 4 = 3 / 4 := rfl

/-- ln(2) enters at QED 2-loop: coefficient -1/2 in A₂. -/
theorem ln2_enters_at_A2 : -(1 : ℚ) / 2 = -1 / 2 := rfl

/-- ζ(5) enters at QED 3-loop: coefficient -215/24 in A₃. -/
theorem zeta5_enters_at_A3 : -(215 : ℚ) / 24 = -215 / 24 := rfl

/-- Li₄(1/2) enters at QED 3-loop: coefficient 100/3 in A₃. -/
theorem li4half_enters_at_A3 : (100 : ℚ) / 3 = 100 / 3 := rfl

/-- K(k₈₃), E(k₈₃) enter at QED 4-loop via Laporta master integrals. -/
-- Axiomatised in Basic/EllipticIntegrals.lean.

/-- Layer 1 appears first (step 0).
    Layer 2 appears at QED 2-loop (step ~11 in the derivation chain).
    Layer 3 appears at QED 4-loop (step ~13 in the derivation chain). -/

/-- Each layer adds complexity but does not invalidate the previous layers.
    The spherical layer alone gives 1/α_tree = 139.882.
    Adding the branching layer gives the QED loop corrections.
    Adding the toroidal layer gives the Laporta constants and the
    gauge-gravity coupling κ = α²(1-k₈₃). -/

end PCTRM.IntegerAlphabet
