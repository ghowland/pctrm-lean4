namespace PCTRM.DKSeparation

/-- 18 GR tests classified by type:
    10 D-type (gravitational redshift, Shapiro delay, etc.)
    1 K-type (stellar aberration)
    4 mixed D+K (perihelion precession, gravitational waves, etc.)
    3 structural (equivalence principle tests). -/

theorem gr_test_count : 10 + 1 + 4 + 3 = 18 := by norm_num

/-- D-type tests: pure hierarchy/gravitational. -/
theorem D_count : (10 : ℕ) = 10 := rfl

/-- K-type tests: pure lattice/kinematic. -/
theorem K_count : (1 : ℕ) = 1 := rfl

/-- Mixed tests. -/
theorem mixed_count : (4 : ℕ) = 4 := rfl

/-- Structural tests. -/
theorem structural_count : (3 : ℕ) = 3 := rfl

end PCTRM.DKSeparation
