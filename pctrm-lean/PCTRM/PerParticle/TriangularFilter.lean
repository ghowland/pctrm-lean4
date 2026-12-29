import PCTRM.PerParticle.Resolution

namespace PCTRM.PerParticle

/-- Triangular N ↔ integer D_eff ↔ parity-conserving interaction.
    Non-triangular N → non-integer D_eff → parity violation. -/

/-- Physical axiom: parity conservation correlates with triangular N. -/
axiom parity_conserved : ℕ → Prop

axiom triangular_parity :
    ∀ n : ℕ, PCTRM.Combinatorics.is_triangular n → parity_conserved n

axiom non_triangular_parity_violation :
    ∀ n : ℕ, ¬ PCTRM.Combinatorics.is_triangular n → ¬ parity_conserved n

end PCTRM.PerParticle
