namespace PCTRM.DKSeparation

/-- GPS net time shift decomposition.
    D (gravitational/hierarchy) = +45.85 μs/day.
    K (kinematic/lattice) = -7.21 μs/day.
    Net = D + K = +38.64 μs/day. -/

theorem gps_net : (4585 : ℚ) / 100 - 721 / 100 = 3864 / 100 := by ring

theorem gps_net_simplified : (3864 : ℚ) / 100 = 9666 / 250 := by ring

/-- D fraction = 45.85 / (45.85 + 7.21) = 45.85 / 53.06. -/
theorem gps_total : (4585 : ℚ) / 100 + 721 / 100 = 5306 / 100 := by ring

/-- D fraction ∈ (0.864, 0.865) = 86.4%. -/
theorem D_fraction :
    (4585 : ℚ) / 5306 > 864 / 1000 ∧ (4585 : ℚ) / 5306 < 865 / 1000 := by
  constructor <;> norm_num

/-- K fraction ∈ (0.135, 0.136) = 13.6%. -/
theorem K_fraction :
    (721 : ℚ) / 5306 > 135 / 1000 ∧ (721 : ℚ) / 5306 < 136 / 1000 := by
  constructor <;> norm_num

/-- D + K = 1 (partition of unity). -/
theorem DK_partition : (4585 : ℚ) / 5306 + 721 / 5306 = 1 := by ring

end PCTRM.DKSeparation
