namespace PCTRM.Koide

/-- K = (D-1)/D at D = 3: K = 2/3.

    The Koide relation parametrises three masses as:
    √(mᵢ/Σm) = (1/3)(1 + a cos(θ + 2πi/3))

    K = (Σ√mᵢ)² / (3 Σmᵢ).

    PCTRM derives K = (D-1)/D = 2/3 from D = 3. -/

theorem K_from_D : (3 - 1 : ℚ) / 3 = 2 / 3 := by norm_num

/-- K = 2/3 is a tautology of the Koide parametrisation.
    The empirical content is that CODATA leptons satisfy the
    parametrisation at all, not that K = 2/3. -/

/-- CODATA check: K_measured ≈ 0.666661. -/
def K_codata : ℚ := 1333321023 / 2000000000

theorem K_codata_close_to_two_thirds :
    |K_codata - 2 / 3| < 1 / 100000 := by
  unfold K_codata; norm_num

end PCTRM.Koide
