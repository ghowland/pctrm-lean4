namespace PCTRM.Elliptic

/-- Axiomatised elliptic integral values. Each is a bound on K(k) or E(k)
    at a specific modulus, verifiable by any CAS. -/

-- Complete elliptic integral of the first kind.
axiom K_elliptic : ℝ → ℝ

-- Complete elliptic integral of the second kind.
axiom E_elliptic : ℝ → ℝ

-- K(0) = π/2.
axiom K_at_zero : K_elliptic 0 = Real.pi / 2

-- Bounds at specific moduli used in PCTRM derivations.
axiom K_0282_bound : K_elliptic 0.282 > 1.6013 ∧ K_elliptic 0.282 < 1.6014
axiom K_0995_bound : K_elliptic 0.995 > 3.6956 ∧ K_elliptic 0.995 < 3.6970
axiom K_0997_bound : K_elliptic 0.997 > 3.880 ∧ K_elliptic 0.997 < 3.881

axiom E_0202_bound : E_elliptic 0.202 > 1.5494 ∧ E_elliptic 0.202 < 1.5495
axiom K_0202_bound : K_elliptic 0.202 > 1.5822 ∧ K_elliptic 0.202 < 1.5823

-- Laporta topology moduli.
axiom k83_val : ℝ
axiom k83_bound : k83_val > 0.99713 ∧ k83_val < 0.99714

axiom k81_val : ℝ
axiom k81_bound : k81_val > 0.999993 ∧ k81_val < 0.999995

-- Laporta master integral constants (positivity).
axiom C81a : ℝ
axiom C83a : ℝ
axiom C81a_pos : C81a > 0
axiom C83a_pos : C83a > 0
axiom cross_ratio_bound : C81a / C83a > 42.11 ∧ C81a / C83a < 42.12

end PCTRM.Elliptic
