import PCTRM.Basic.Combinatorics
import PCTRM.Gauge.Saturation

namespace PCTRM.IntegerAlphabet

/-- Primary integers in the PCTRM derivation chains. -/

-- From the substrate
theorem int_L1_circ : (8 : ℕ) = 8 := rfl
theorem int_dimension : (3 : ℕ) = 3 := rfl
theorem int_ceiling : (6 : ℕ) = 6 := rfl

-- From the octahedron
theorem int_vertices : 2 * 3 = 6 := by norm_num
theorem int_faces : 2 ^ 3 = 8 := by norm_num
theorem int_edges : 2 * 3 * (3 - 1) = 12 := by norm_num
theorem int_euler : 6 - 12 + 8 = 2 := by norm_num
theorem int_cross : Nat.choose 3 2 = 3 := by native_decide
theorem int_V_plus_F : 6 + 8 = 14 := by norm_num
theorem int_V_times_F : 6 * 8 = 48 := by norm_num

-- From the correction
theorem int_correction_num : (48 : ℕ) = 48 := rfl
theorem int_correction_den : (49 : ℕ) = 49 := rfl
theorem int_48_is_VF : 6 * 8 = 48 := by norm_num
theorem int_49_is_7sq : 7 ^ 2 = 49 := by norm_num
theorem int_7_is_ceiling_plus_1 : 6 + 1 = 7 := by norm_num

-- From gauge bosons
theorem int_gauge_bosons : 8 + 3 + 1 = 12 := by norm_num
theorem int_su3_generators : 3 ^ 2 - 1 = 8 := by norm_num
theorem int_su2_generators : 2 ^ 2 - 1 = 3 := by norm_num

-- From beta coefficients
theorem int_b1_num : (41 : ℕ) = 41 := rfl
theorem int_b1_den : (10 : ℕ) = 10 := rfl
theorem int_b2_num : (19 : ℕ) = 19 := rfl
theorem int_b2_den : (6 : ℕ) = 6 := rfl
theorem int_b3 : (7 : ℕ) = 7 := rfl
theorem int_yang_mills : (11 : ℕ) = 11 := rfl

-- From QED
theorem int_schwinger_den : (2 : ℕ) = 2 := rfl
theorem int_A4_prefactor_num : (13 : ℕ) = 13 := rfl
theorem int_leakage_C72 : Nat.choose 7 2 = 21 := by native_decide
theorem int_cross_topology : 2 * 21 = 42 := by norm_num

-- From cosmology
theorem int_baryon_num : (13 : ℕ) = 13 := rfl
theorem int_dm_coeff : (22 : ℕ) = 22 := rfl
theorem int_de_const : (251 : ℕ) = 251 := rfl
theorem int_common_den : (264 : ℕ) = 264 := rfl
theorem int_264_decomp : 264 = 8 * 33 := by norm_num
theorem int_264_decomp2 : 264 = 2 ^ 3 * 3 * 11 := by norm_num

-- From Hubble ratio
theorem int_h0_num : (12 : ℕ) = 12 := rfl
theorem int_h0_den : (11 : ℕ) = 11 := rfl

-- From Koide
theorem int_K_num : (2 : ℕ) = 2 := rfl
theorem int_K_den : (3 : ℕ) = 3 := rfl
theorem int_theta_num : (2 : ℕ) = 2 := rfl
theorem int_theta_den : (9 : ℕ) = 9 := rfl
theorem int_9_is_D_sq : 3 ^ 2 = 9 := by norm_num

end PCTRM.IntegerAlphabet
