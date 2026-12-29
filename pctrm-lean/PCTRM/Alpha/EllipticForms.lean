import PCTRM.Basic.EllipticIntegrals

namespace PCTRM.Alpha

open PCTRM.Elliptic

/-- K(0)/K(0.282) ≈ (π/2)/1.6013 ≈ 0.9808 ≈ 48/49 = 0.97959.
    The elliptic ratio approximates the 48/49 correction. -/

theorem correction_exact : (48 : ℚ) / 49 = 48 / 49 := by ring

/-- 48/49 ∈ (0.97959, 0.97960). -/
theorem correction_bound :
    (48 : ℚ) / 49 > 97959 / 100000 ∧ (48 : ℚ) / 49 < 97960 / 100000 := by
  constructor <;> norm_num

/-- K(0) = π/2. -/
theorem K_zero : K_elliptic 0 = Real.pi / 2 := K_at_zero

/-- K(0)/K(0.282) is close to 48/49.
    K(0) = π/2 ∈ (1.5707, 1.5708).
    K(0.282) ∈ (1.6013, 1.6014).
    Ratio ∈ (1.5707/1.6014, 1.5708/1.6013) ≈ (0.9808, 0.9810). -/
theorem K_ratio_approx :
    K_elliptic 0 / K_elliptic 0.282 > 0.980 ∧
    K_elliptic 0 / K_elliptic 0.282 < 0.982 := by
  rw [K_at_zero]
  have ⟨hKlo, hKhi⟩ := K_0282_bound
  have hKpos : K_elliptic 0.282 > 0 := by linarith
  have hpi_lo : Real.pi > 3.14159 := Real.pi_gt_3141592
  have hpi_hi : Real.pi < 3.14160 := by linarith [Real.pi_lt_315]
  constructor
  · rw [gt_iff_lt, lt_div_iff hKpos]; nlinarith
  · rw [div_lt_iff hKpos]; nlinarith

/-- E(0.202)/K(0.202) is close to 48/49.
    E(0.202) ∈ (1.5494, 1.5495).
    K(0.202) ∈ (1.5822, 1.5823).
    Ratio ∈ (0.9792, 0.9793). -/
theorem EK_ratio_approx :
    E_elliptic 0.202 / K_elliptic 0.202 > 0.979 ∧
    E_elliptic 0.202 / K_elliptic 0.202 < 0.980 := by
  have ⟨hElo, hEhi⟩ := E_0202_bound
  have ⟨hKlo, hKhi⟩ := K_0202_bound
  have hKpos : K_elliptic 0.202 > 0 := by linarith
  constructor
  · rw [gt_iff_lt, lt_div_iff hKpos]; nlinarith
  · rw [div_lt_iff hKpos]; nlinarith

end PCTRM.Alpha
