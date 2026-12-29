namespace PCTRM.Relativity

/-- v_lat² + v_hier² = 1 ↔ E² = p²c² + m²c⁴ (natural units c=1).
    The lattice velocity and hierarchy velocity partition unity.
    This is the substrate interpretation of the energy-momentum relation. -/

theorem higgs_partition (v_lat v_hier : ℝ) (h : v_lat ^ 2 + v_hier ^ 2 = 1) :
    v_hier ^ 2 = 1 - v_lat ^ 2 := by linarith

theorem energy_momentum (E p m : ℝ) (h : E ^ 2 = p ^ 2 + m ^ 2) :
    E ^ 2 - p ^ 2 = m ^ 2 := by linarith

/-- The partition is Pythagorean: v_lat = p/E, v_hier = m/E. -/
theorem partition_pythagorean (p m E : ℝ) (hE : E > 0) (hrel : E ^ 2 = p ^ 2 + m ^ 2) :
    (p / E) ^ 2 + (m / E) ^ 2 = 1 := by
  have hE2 : E ^ 2 ≠ 0 := by positivity
  field_simp
  linarith

end PCTRM.Relativity
