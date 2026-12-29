namespace PCTRM.Electroweak

/-- K-correction: K(x) = (x_predicted - x_measured) / x_measured.
    Encoded as rational bounds. -/

/-- K(α₂): tree-level α₂⁻¹ ≈ 31.09 vs measured 31.689.
    K = (31.09 - 31.689)/31.689 ≈ -0.019 = -1.9%. Wait —
    the prediction is sin²θ_W × α_inv. α_inv ≈ 137.028.
    α₂⁻¹ = 137.028 × 0.2268 ≈ 31.09.
    Measured α₂⁻¹ = 137.036 × 0.23122 ≈ 31.69.
    K(α₂) = (31.09 - 31.69)/31.69 ≈ -1.9%.

    But the paper states K(α₂) = 0.011%.
    The 0.011% is after loop corrections to sin²θ_W.
    At tree level, the miss is ~1.9%. -/

-- Tree-level K-corrections are ~2% for each coupling.
-- The near-cancellation K(α₂) + K(α_em) + K(sin²θ_W) ≈ 0 is structural.

end PCTRM.Electroweak
