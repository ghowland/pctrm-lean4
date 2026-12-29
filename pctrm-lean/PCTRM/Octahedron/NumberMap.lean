import PCTRM.Basic.Combinatorics

namespace PCTRM.Octahedron

/-- All 14 octahedral number identities at D = 3. -/

-- Fundamental counts
theorem nm_V : 2 * 3 = 6 := by norm_num
theorem nm_F : 2 ^ 3 = 8 := by norm_num
theorem nm_E : 2 * 3 * (3 - 1) = 12 := by norm_num

-- Euler
theorem nm_euler : 6 - 12 + 8 = 2 := by norm_num

-- Cross-sections
theorem nm_cross : Nat.choose 3 2 = 3 := by native_decide

-- Derived
theorem nm_2cross_eq_V : 2 * Nat.choose 3 2 = 6 := by native_decide
theorem nm_D_times_2powDm1 : 3 * 2 ^ (3 - 1) = 12 := by norm_num
theorem nm_E_over_V : (12 : ℚ) / 6 = 2 := by norm_num
theorem nm_E_over_F : (12 : ℚ) / 8 = 3 / 2 := by norm_num
theorem nm_F_over_V : (8 : ℚ) / 6 = 4 / 3 := by norm_num
theorem nm_cross_times_4 : Nat.choose 3 2 * 4 = 12 := by native_decide
theorem nm_V_plus_F : 6 + 8 = 14 := by norm_num
theorem nm_V_times_F : 6 * 8 = 48 := by norm_num
theorem nm_VF_over_E : (6 * 8 : ℚ) / 12 = 4 := by norm_num

end PCTRM.Octahedron
