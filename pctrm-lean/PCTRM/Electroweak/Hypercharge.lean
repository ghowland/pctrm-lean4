namespace PCTRM.Electroweak

/-- U(1) hypercharge quantum: Y = 1/(2 × 3) = 1/6. -/
theorem hypercharge : (1 : ℚ) / (2 * 3) = 1 / 6 := by ring

/-- GUT normalisation factor: k₁ = 3/5. -/
theorem gut_norm : (3 : ℚ) / 5 = 3 / 5 := by ring

/-- Inverse: 5/3. -/
theorem gut_norm_inv : (5 : ℚ) / 3 = 5 / 3 := by ring

end PCTRM.Electroweak
