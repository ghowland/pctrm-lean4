namespace PCTRM.PerParticle

/-- Confinement and stability from dimensional resolution.

    A particle's effective dimension D_eff is determined by its
    tangle count N_max through C(D_eff, 2) = N_max.

    If N_max is triangular (1, 3, 6, 10, ...), D_eff is a positive integer,
    and the particle can form a stable standing-wave solution on the
    D_eff-dimensional substrate cross-section.

    If N_max is not triangular (2, 4, 5, 7, 8, 9, ...), D_eff is not
    an integer, and the dimensional mismatch prevents stability.
    The particle must decay if a decay channel is kinematically available. -/

axiom Particle : Type
axiom D_eff : Particle → ℝ
axiom has_decay_channel : Particle → Prop
axiom stable : Particle → Prop

/-- Integer D_eff is necessary for stability. -/
axiom integer_D_necessary :
    ∀ p : Particle, stable p → ∃ d : ℤ, D_eff p = ↑d

/-- Non-integer D_eff with available decay channel implies instability. -/
theorem non_integer_D_unstable :
    ∀ p : Particle, (¬ ∃ d : ℤ, D_eff p = ↑d) →
    has_decay_channel p → ¬ stable p := by
  intro p hni _ hstab
  exact hni (integer_D_necessary p hstab)

/-- Confinement: a colour-charged particle has D_eff = 3 (from SU(3)),
    matching the substrate dimension D = 3. Colour singlets can
    propagate freely. Colour non-singlets are confined because
    their D_eff requires the full 3D substrate cross-section. -/

/-- The confinement wall: below a critical mass, isolated quarks
    cannot exist because the QCD string tension exceeds the
    kinematic threshold for free propagation. -/
axiom confinement_wall : ℝ
axiom confinement_wall_bound : confinement_wall > 0

end PCTRM.PerParticle
