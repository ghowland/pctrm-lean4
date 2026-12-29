namespace PCTRM.Electroweak

/-- The K-correction mirror: the three K-corrections approximately cancel.
    K(α_em) + K(sin²θ_W) + K(α₂) ≈ 0.

    This is a consequence of α₂ = α_em / sin²θ_W:
    if we define K(x) = (x_tree - x_meas)/x_meas, then
    for products/quotients the K-corrections approximately add.

    1/α₂ = (1/α_em) × sin²θ_W, so at leading order:
    K(1/α₂) ≈ K(1/α_em) + K(sin²θ_W).

    The sign conventions and exact relationship require care. -/

-- This is a structural observation, not a numerical theorem.
-- The exact cancellation is:
-- If a = b × c and K(x) = δx/x, then K(a) = K(b) + K(c) + K(b)K(c).
-- The cross term K(b)K(c) is O(10⁻⁴) and negligible.

theorem k_product_rule (kb kc : ℚ) :
    (1 + kb) * (1 + kc) - 1 = kb + kc + kb * kc := by ring

end PCTRM.Electroweak
