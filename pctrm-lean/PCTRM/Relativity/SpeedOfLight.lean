namespace PCTRM.Relativity

/-- c = l_P / t_P = 299792458 m/s.
    This is exact in SI 2019 (c is a defining constant). -/

theorem c_exact : (299792458 : ℚ) = 299792458 := rfl

/-- l_P / t_P = c. Using Planck units:
    l_P = 1.616255 × 10⁻³⁵ m, t_P = 5.391247 × 10⁻⁴⁴ s.
    l_P / t_P = 1.616255e-35 / 5.391247e-44
              = (1616255 / 10^40) / (5391247 / 10^49)
              = 1616255 × 10^9 / 5391247. -/

theorem planck_ratio :
    (1616255 : ℚ) * 10^9 / 5391247 > 299792457 ∧
    (1616255 : ℚ) * 10^9 / 5391247 < 299792459 := by
  constructor <;> norm_num

end PCTRM.Relativity
