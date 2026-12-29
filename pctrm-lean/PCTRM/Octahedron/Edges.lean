namespace PCTRM.Octahedron

/-- Edge count E = 2D(D-1) = 12. -/
theorem E_eq : 2 * 3 * (3 - 1) = 12 := by norm_num

/-- Alternative: E = D × 2^(D-1) = 3 × 4 = 12. -/
theorem E_alt : 3 * 2 ^ (3 - 1) = 12 := by norm_num

end PCTRM.Octahedron
