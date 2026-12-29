import PCTRM.PerParticle.Confinement
import PCTRM.Gauge.Saturation

namespace PCTRM.PerParticle

/-- Proton stability from ceiling saturation.

    The proton is the lightest baryon (3 quarks in a colour singlet).
    For the proton to decay, it must transition to a lepton + meson,
    which requires a leptoquark gauge boson.

    A leptoquark boson would need a gauge channel beyond {3,2,1}.
    The ceiling is 6 and the partition {3,2,1} saturates it (3+2+1=6).
    No additional channel can open without exceeding the ceiling.

    Therefore: no leptoquark channel → no proton decay via gauge mediation. -/

axiom channel_available : ℕ → Prop

/-- Channels at or below the ceiling can exist. -/
axiom channels_within_ceiling : ∀ n : ℕ, n ≤ 6 → channel_available n

/-- No channel above the ceiling exists. -/
axiom no_channel_above_ceiling : ∀ n : ℕ, n > 6 → ¬ channel_available n

/-- A leptoquark transition requires a 7th channel (beyond {3,2,1}). -/
axiom leptoquark_decay : Prop
axiom leptoquark_needs_7 : leptoquark_decay → channel_available 7

/-- Proton stability: leptoquark decay is impossible. -/
theorem proton_stable : ¬ leptoquark_decay := by
  intro hlq
  exact no_channel_above_ceiling 7 (by norm_num) (leptoquark_needs_7 hlq)

/-- The saturation identity that blocks the extra channel. -/
theorem saturation_blocks : 3 + 2 + 1 = 6 := by norm_num

/-- Adding any positive integer exceeds the ceiling. -/
theorem no_room (n : ℕ) (hn : 0 < n) : 3 + 2 + 1 + n > 6 :=
  PCTRM.Gauge.no_additional_channel n hn

end PCTRM.PerParticle
