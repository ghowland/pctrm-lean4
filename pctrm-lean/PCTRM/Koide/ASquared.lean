namespace PCTRM.Koide

/-- a² = D - 1 at D = 3: a² = 2. -/
theorem a_sq_from_D : (3 : ℚ) - 1 = 2 := by norm_num

/-- CODATA check: a²_measured ≈ 2.000. -/
def a_sq_codata : ℚ := 624988459 / 312500000

theorem a_sq_codata_close_to_2 :
    |a_sq_codata - 2| < 1 / 10000 := by
  unfold a_sq_codata; norm_num

end PCTRM.Koide
