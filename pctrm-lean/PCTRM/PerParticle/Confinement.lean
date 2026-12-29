namespace PCTRM.PerParticle

/-- A particle with non-integer D_eff and an available decay channel
    is unstable. The dimensional mismatch prevents a stable
    standing-wave solution in the substrate. -/

axiom Particle : Type
axiom D_eff : Particle → ℝ
axiom has_decay_channel : Particle → Prop
axiom stable : Particle → Prop

axiom non_integer_D_unstable :
    ∀ p : Particle, (¬ ∃ d : ℤ, D_eff p = ↑d) →
    has_decay_channel p → ¬ stable p

end PCTRM.PerParticle
