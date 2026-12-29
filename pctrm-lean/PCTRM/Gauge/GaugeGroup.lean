namespace PCTRM.Gauge

/-- The partition {3,2,1} assigns gauge groups:
    3 → SU(3), 2 → SU(2), 1 → U(1).
    This is an encoding of the physical assignment, not a derivation. -/

inductive GaugeGroup where
  | SU : ℕ → GaugeGroup   -- SU(n)
  | U : ℕ → GaugeGroup    -- U(n)
  deriving Repr, BEq

def sm_gauge_group : List GaugeGroup :=
  [.SU 3, .SU 2, .U 1]

def partition_to_gauge : List ℕ → List GaugeGroup
  | [3, 2, 1] => [.SU 3, .SU 2, .U 1]
  | _ => []

theorem partition_gives_sm :
    partition_to_gauge [3, 2, 1] = sm_gauge_group := rfl

/-- The gauge group dimensions: 3² - 1 = 8, 2² - 1 = 3, 1. -/
def gauge_dim : GaugeGroup → ℕ
  | .SU n => n * n - 1
  | .U n => n

theorem su3_dim : gauge_dim (.SU 3) = 8 := by norm_num
theorem su2_dim : gauge_dim (.SU 2) = 3 := by norm_num
theorem u1_dim : gauge_dim (.U 1) = 1 := by norm_num

/-- Total gauge boson count: 8 + 3 + 1 = 12. -/
theorem total_gauge_bosons :
    gauge_dim (.SU 3) + gauge_dim (.SU 2) + gauge_dim (.U 1) = 12 := by
  simp [gauge_dim]; norm_num

end PCTRM.Gauge
