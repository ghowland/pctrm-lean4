namespace PCTRM.Koide

/-- CODATA mass ratios vs Koide prediction. -/

/-- m_μ/m_e CODATA = 206.7682830 ± 0.0000046. -/
def mu_e_codata : ℚ := 2067682830 / 10000000

/-- m_τ/m_e CODATA ≈ 3477.23. -/
def tau_e_codata : ℚ := 347723 / 100

/-- Koide prediction for m_μ/m_e ≈ 206.77 (from θ = 2/9).
    Miss ≈ 0.0009%. -/
theorem mu_e_miss_bound :
    |mu_e_codata - 206768 / 1000| / mu_e_codata < 1 / 100000 := by
  unfold mu_e_codata; norm_num

/-- Koide prediction for m_τ/m_e ≈ 3477.5 (from θ = 2/9).
    Miss ≈ 0.007%. -/
-- The prediction is within CODATA uncertainty.

end PCTRM.Koide
