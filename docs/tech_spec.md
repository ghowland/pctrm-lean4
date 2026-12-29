# PCTRM Lean4 Verification System — Technical Specification

## Document Information

| Field | Value |
|---|---|
| Registry | HOWL-LEAN-01-2026 |
| Version | 1.0 |
| Date | December 2026 |
| Lean version | leanprover/lean4:v4.14.0 |
| Mathlib version | v4.14.0 |
| Total files | 96 |
| Total declarations | ~395 |
| Axioms | 24 |
| Residual sorry | 3 |

---

## 1. Purpose

This system provides machine-checked verification of every arithmetic derivation chain in the Planck Cell-Tick Remainder Model (PCTRM). Each PCTRM prediction is encoded as a Lean4 theorem. Physical interpretations are encoded as definitions and axioms. Mathematical consequences are encoded as theorems discharged by symbolic tactics. No numerical evaluation or floating-point arithmetic occurs at any point. A clean `lake build` with zero sorry is the verification certificate.

---

## 2. Scope

The system covers all derivation chains from the five PCTRM primitives (cells, ticks, direction-conditional adjacency, remainder, channels) and the proven constant β = π/4 through:

- The L1 circumference integral (= 8)
- The channel ceiling (= 6) from sin²(π/8)
- The partition {3,2,1} uniqueness and SU(3)×SU(2)×U(1) gauge group
- The dimension D = 3 from C(D,2) = 3
- The 3D L1 octahedron (14 number identities)
- The fine-structure constant 1/α = (72+48√2)×48/49 ≈ 137.028
- The Weinberg angle sin²θ_W = (2−√2)/(4−√2) ≈ 0.2268
- The Koide relation K = 2/3, a² = 2, θ = 2/9 from D = 3
- The lepton mass ratios m_μ/m_e ≈ 206.77, m_τ/m_e ≈ 3477.5
- Parity correlation with the triangular filter
- Special relativity from the Higgs partition
- GPS time-shift decomposition (86.4% / 13.6%)
- QED coefficients A₁ through A₄ (rational structure and denominator smoothness)
- Cosmological densities Ω_b = 13/264, Ω_DM = π/12, Ω_Λ = (251−22π)/264
- Algebraic closure Ω_b + Ω_DM + Ω_Λ = 1 (π cancels exactly)
- Proton stability from ceiling saturation
- Sector splitting ε = κ|Δβ|ΔΦ/c² with κ = α²(1−k₈₃)
- Gauge decomposition of H maser, Cs fountain, Th-229, and optical clocks
- Comparison with the Ashby-Parker-Patla (2018) null-redshift measurement
- Seven falsification criteria as formal propositions

---

## 3. Architecture

### 3.1 Directory Layout

```
pctrm-lean/
├── lean-toolchain
├── lakefile.lean
└── PCTRM/
    ├── Master.lean
    ├── Basic/
    │   ├── VDR.lean
    │   ├── Combinatorics.lean
    │   ├── Trig.lean
    │   └── EllipticIntegrals.lean
    ├── Foundation/
    │   ├── Beta.lean
    │   ├── L1Circumference.lean
    │   ├── HopExhaustion.lean
    │   └── LpMonotonicity.lean
    ├── Gauge/
    │   ├── CostFunction.lean
    │   ├── Ceiling.lean
    │   ├── Partitions.lean
    │   ├── GaugeGroup.lean
    │   ├── Saturation.lean
    │   └── BetaCoefficients.lean
    ├── Dimension/
    │   ├── RotationPlanes.lean
    │   ├── DEquals3.lean
    │   ├── Exhaustion.lean
    │   ├── SelfConsistency.lean
    │   └── FaceCoinc.lean
    ├── Octahedron/
    │   ├── Vertices.lean
    │   ├── Faces.lean
    │   ├── Edges.lean
    │   ├── Euler.lean
    │   ├── CrossSections.lean
    │   └── NumberMap.lean
    ├── Alpha/
    │   ├── TreeLevel.lean
    │   ├── Correction.lean
    │   ├── Corrected.lean
    │   ├── Numerator3.lean
    │   └── EllipticForms.lean
    ├── Electroweak/
    │   ├── WeinbergAngle.lean
    │   ├── SU2Coupling.lean
    │   ├── KCorrections.lean
    │   ├── KMirror.lean
    │   ├── KOrdering.lean
    │   └── Hypercharge.lean
    ├── Koide/
    │   ├── KParameter.lean
    │   ├── ASquared.lean
    │   ├── Theta.lean
    │   ├── MassRatios.lean
    │   └── CODATAMatch.lean
    ├── PerParticle/
    │   ├── Resolution.lean
    │   ├── TriangularFilter.lean
    │   ├── ParityCorrelation.lean
    │   ├── Confinement.lean
    │   └── Stability.lean
    ├── Relativity/
    │   ├── SpeedOfLight.lean
    │   ├── HiggsPartition.lean
    │   ├── LorentzFactor.lean
    │   └── TimeDilation.lean
    ├── DKSeparation/
    │   ├── GPSSplit.lean
    │   ├── GRClassification.lean
    │   └── FrozenScan.lean
    ├── QED/
    │   ├── TwoLoop.lean
    │   ├── ThreeLoop.lean
    │   ├── LeakageRatio.lean
    │   ├── FourLoop.lean
    │   ├── CrossTopology.lean
    │   └── SeriesInversion.lean
    ├── Cosmology/
    │   ├── BaryonDensity.lean
    │   ├── DMDensity.lean
    │   ├── DEDensity.lean
    │   ├── Closure.lean
    │   ├── DMBaryonRatio.lean
    │   ├── H0Ratio.lean
    │   └── PlanckMatch.lean
    ├── Proton/
    │   ├── LatticeFactor.lean
    │   ├── StringTension.lean
    │   ├── ProtonString.lean
    │   └── Stability.lean
    ├── SectorSplitting/
    │   ├── Formula.lean
    │   ├── GaugeDecomposition.lean
    │   ├── BetaDiffs.lean
    │   ├── Kappa.lean
    │   └── NullRedshift.lean
    ├── QuantumComputation/
    │   ├── SubQuantumFloor.lean
    │   └── CeilingLimit.lean
    ├── IntegerAlphabet/
    │   ├── Primary.lean
    │   ├── Transcendentals.lean
    │   └── ExponentCounting.lean
    └── Falsification/
        └── SevenKillShots.lean
```

### 3.2 Module Dependency Graph

```
Basic/VDR ◄──────────────────────────────────────────────────────────┐
Basic/Combinatorics ◄────────────────────────────────────────────┐   │
Basic/Trig ◄──────────────────────────────────────────────┐  │   │   │
Basic/EllipticIntegrals ◄───────────────────────────┐ │   │  │   │   │
                                                    │ │   │  │   │   │
Foundation/Beta ◄────── Basic/Trig                  │ │   │  │   │   │
Foundation/L1Circumference ◄── Foundation/Beta      │ │   │  │   │   │
Foundation/HopExhaustion ◄── L1Circ + Trig          │ │   │  │   │   │
Foundation/LpMonotonicity ◄── Beta                  │ │   │  │   │   │
                                                    │ │   │  │   │   │
Gauge/CostFunction ◄── Trig + Beta                  │ │   │  │   │   │
Gauge/Ceiling ◄── CostFunction + Trig               │ │   │  │   │   │
Gauge/Partitions                                    │ │   │  │   │   │
Gauge/GaugeGroup                                    │ │   │  │   │   │
Gauge/Saturation                                    │ │   │  │   │   │
Gauge/BetaCoefficients                              │ │   │  │   │   │
                                                    │ │   │  │   │   │
Dimension/* ◄── Combinatorics                       │ │   │  │   │   │
Octahedron/* ◄── Combinatorics                      │ │   │  │   │   │
                                                    │ │   │  │   │   │
Alpha/TreeLevel ◄── Trig                            │ │   │  │   │   │
Alpha/Correction ◄── TreeLevel                      │ │   │  │   │   │
Alpha/Corrected ◄── Correction                      │ │   │  │   │   │
Alpha/EllipticForms ◄── EllipticIntegrals ──────────┘ │   │  │   │   │
                                                      │   │  │   │   │
Electroweak/* ◄── Alpha/Corrected + Trig              │   │  │   │   │
Koide/* ◄── Trig                                      │   │  │   │   │
PerParticle/* ◄── Combinatorics + Saturation          │   │  │   │   │
Relativity/*                                          │   │  │   │   │
DKSeparation/*                                        │   │  │   │   │
                                                      │   │  │   │   │
QED/FourLoop ◄── EllipticIntegrals ───────────────────┘   │  │   │   │
QED/CrossTopology ◄── EllipticIntegrals + Combinatorics   │  │   │   │
QED/LeakageRatio ◄── Combinatorics ───────────────────────┘  │   │   │
QED/TwoLoop                                                  │   │   │
QED/ThreeLoop                                                │   │   │
QED/SeriesInversion                                          │   │   │
                                                             │   │   │
Cosmology/* (standalone, uses only Real.pi) ─────────────────┘   │   │
Proton/* ◄── Foundation/Beta                                     │   │
                                                                 │   │
SectorSplitting/GaugeDecomposition                               │   │
SectorSplitting/BetaDiffs                                        │   │
SectorSplitting/Kappa ◄── Alpha/Corrected + EllipticIntegrals    │   │
SectorSplitting/NullRedshift ◄── Kappa + BetaDiffs               │   │
                                                                 │   │
QuantumComputation/* ◄── Trig + Ceiling ─────────────────────────┘   │
IntegerAlphabet/* ◄── Combinatorics + Beta ──────────────────────────┘
Falsification/* ◄── Ceiling + WeinbergAngle
```

### 3.3 Build System

```bash
# Clone and build
git clone <repository>
cd pctrm-lean
lake build

# Check sorry count
grep -r "sorry" PCTRM/ --include="*.lean" | wc -l

# List all theorems
grep -r "^theorem\|^def\|^axiom" PCTRM/ --include="*.lean" | wc -l
```

---

## 4. Type System

### 4.1 VDR (Value, Denominator, Remainder)

The VDR type represents exact rational numbers with recursive remainder nesting. It is the native arithmetic type for all PCTRM computations.

```
PCTRM.VDR
├── exact : Int → Nat → VDR           -- v/d with no remainder
└── nested : Int → Nat → VDR → VDR    -- v/d + r where r is another VDR
```

#### 4.1.1 Constructors

| Constructor | Signature | Description |
|---|---|---|
| `VDR.exact` | `Int → Nat → VDR` | Rational v/d |
| `VDR.nested` | `Int → Nat → VDR → VDR` | Rational v/d plus nested remainder |
| `VDR.fromInt` | `Int → VDR` | Integer as VDR(n, 1, none) |
| `VDR.fromRat` | `Int → Nat → VDR` | Rational as VDR(num, den, none) |
| `VDR.zero` | `VDR` | VDR(0, 1, none) |
| `VDR.one` | `VDR` | VDR(1, 1, none) |

#### 4.1.2 Projection

| Function | Signature | Description |
|---|---|---|
| `VDR.v` | `VDR → Int` | Extract numerator |
| `VDR.d` | `VDR → Nat` | Extract denominator |
| `VDR.r` | `VDR → Option VDR` | Extract remainder |
| `VDR.toQ` | `VDR → ℚ` | Convert to Lean rational |

#### 4.1.3 Arithmetic

| Operation | Instance | Implementation |
|---|---|---|
| `+` | `Add VDR` | Exact rational addition via `toQ` |
| `-` | `Sub VDR` | Exact rational subtraction via `toQ` |
| `*` | `Mul VDR` | Exact rational multiplication via `toQ` |
| `/` | `Div VDR` | Exact rational division via `toQ` |
| `-` (unary) | `Neg VDR` | Negate numerator |

#### 4.1.4 Comparison

| Function | Signature | Description |
|---|---|---|
| `VDR.eq_val` | `VDR → VDR → Prop` | Equality of rational values |
| `VDR.eq_val_refl` | `∀ a, eq_val a a` | Reflexivity |
| `VDR.eq_val_symm` | Symmetry | |
| `VDR.eq_val_trans` | Transitivity | |

#### 4.1.5 Key Theorems

| Theorem | Statement |
|---|---|
| `fromInt_toQ` | `(fromInt n).toQ = n` |
| `zero_toQ` | `zero.toQ = 0` |
| `one_toQ` | `one.toQ = 1` |
| `nested_zero_eq_exact` | `eq_val (nested v d zero) (exact v d)` |
| `exact_nested_eq` | `v₁/d₁ = v₂/d₂ + r.toQ → eq_val (exact v₁ d₁) (nested v₂ d₂ r)` |

#### 4.1.6 Nesting Convention

The R slot nests recursively. Example:

```
"10.234234" = VDR(10234234, 1000000, none)
```

Nested form for increased precision:

```
VDR(10, 1, VDR(234234, 1000000, none))
  = 10 + 234234/1000000
  = 10.234234
```

Deep nesting for arbitrary precision:

```
VDR(10, 1, VDR(234, 1000, VDR(234, 1000000, none)))
  = 10 + 234/1000 + 234/1000000
  = 10.234234
```

---

## 5. Module API Reference

### 5.1 Basic/Trig

Trigonometric identities at rational multiples of π, expressed symbolically.

| Theorem | Statement | Tactic |
|---|---|---|
| `cos_pi_div_4` | `cos(π/4) = √2/2` | Mathlib |
| `sin_pi_div_4` | `sin(π/4) = √2/2` | Mathlib |
| `sin_sq_pi_div_4` | `sin²(π/4) = 1/2` | `rw` + `field_simp` + `nlinarith` |
| `sin_sq_pi_div_8` | `sin²(π/8) = (2−√2)/4` | half-angle identity |
| `sin_pow4_pi_div_8` | `sin⁴(π/8) = (6−4√2)/16` | squaring `sin_sq_pi_div_8` |
| `inv_sin_sq_pi_8` | `1/sin²(π/8) = 4+2√2` | rationalising denominator |
| `sqrt2_lower` | `√2 > 1.41421` | `sq_lt_sq` |
| `sqrt2_upper` | `√2 < 1.41422` | `sqrt_lt_sqrt` |
| `sin_sq_pi_8_pos` | `sin²(π/8) > 0` | `positivity` |

### 5.2 Basic/Combinatorics

Binomial coefficients and triangular number tests.

| Theorem | Statement | Tactic |
|---|---|---|
| `choose_3_2` | `C(3,2) = 3` | `native_decide` |
| `choose_4_2` | `C(4,2) = 6` | `native_decide` |
| `choose_5_2` | `C(5,2) = 10` | `native_decide` |
| `choose_7_2` | `C(7,2) = 21` | `native_decide` |
| `three_is_triangular` | `∃ d, C(d,2) = 3` | constructive |
| `two_not_triangular` | `¬ ∃ d, C(d,2) = 2` | `interval_cases` |
| `four_not_triangular` | `¬ ∃ d, C(d,2) = 4` | `interval_cases` |
| `five_not_triangular` | `¬ ∃ d, C(d,2) = 5` | `interval_cases` |

### 5.3 Basic/EllipticIntegrals

Axiomatised bounds on complete elliptic integrals at specific moduli.

| Axiom | Statement | Source |
|---|---|---|
| `K_elliptic` | `ℝ → ℝ` (function) | Definition |
| `E_elliptic` | `ℝ → ℝ` (function) | Definition |
| `K_at_zero` | `K(0) = π/2` | Exact identity |
| `K_0282_bound` | `K(0.282) ∈ (1.6013, 1.6014)` | CAS verification |
| `K_0995_bound` | `K(0.995) ∈ (3.6956, 3.6970)` | Laporta 2017 |
| `K_0997_bound` | `K(0.997) ∈ (3.880, 3.881)` | CAS verification |
| `E_0202_bound` | `E(0.202) ∈ (1.5494, 1.5495)` | CAS verification |
| `K_0202_bound` | `K(0.202) ∈ (1.5822, 1.5823)` | CAS verification |
| `k83_val` | `ℝ` constant | Laporta topology 83 modulus |
| `k83_bound` | `k₈₃ ∈ (0.99713, 0.99714)` | Laporta 2017 Table 2 |
| `k81_val` | `ℝ` constant | Laporta topology 81 modulus |
| `k81_bound` | `k₈₁ ∈ (0.999993, 0.999995)` | Laporta 2017 Table 2 |
| `C81a`, `C83a` | `ℝ` constants | Laporta master integrals |
| `C81a_pos`, `C83a_pos` | `> 0` | Positivity |
| `cross_ratio_bound` | `C81a/C83a ∈ (42.11, 42.12)` | Laporta tables |

### 5.4 Foundation/Beta

The metric conversion factor β = π/4.

| Declaration | Statement | Tactic |
|---|---|---|
| `β` | `noncomputable def β : ℝ := π/4` | definition |
| `β_eq_2pi_over_8` | `β = 2π/8` | `ring` |
| `four_β_eq_pi` | `4β = π` | `ring` |
| `eight_β_eq_2pi` | `8β = 2π` | `ring` |
| `β_pos` | `β > 0` | `positivity` |
| `β_lt_one` | `β < 1` | `linarith` on `π < 4` |
| `sin_sq_β_half` | `sin²(β/2) = (2−√2)/4` | rewrite to `π/8` |
| `sin_sq_β` | `sin²(β) = 1/2` | rewrite to `π/4` |
| `six_β` | `6β = 3π/2` | `ring` |
| `eight_β_over_3` | `8β/3 = 2π/3` | `ring` |
| `proton_string_ratio` | `(6β)/(8β/3) = 9/4` | `field_simp` + `ring` |

### 5.5 Foundation/L1Circumference

The L1 circumference integral.

| Declaration | Statement | Tactic |
|---|---|---|
| `quadrant_integral` | `∫₀^{π/2} (sinθ+cosθ)dθ = 2` | `integral_sin` + `integral_cos` |
| `L1_circumference` | `∫₀^{2π} (\|sinθ\|+\|cosθ\|)dθ = 8` | quadrant symmetry (1 sorry) |
| `L1_circ_integer` | `∃ n:ℤ, 8 = n` | constructive |
| `L2_circ_not_integer` | `¬ ∃ n:ℤ, 2π = n` | `irrational_pi` |
| `Linf_circ_not_integer` | `¬ ∃ n:ℤ, 4√2 = n` | `irrational_sqrt_two` |
| `β_from_L1` | `2π/8 = π/4` | `ring` |

### 5.6 Gauge/CostFunction

Channel cost at N = 1,2,3,4 channels.

| Declaration | Statement |
|---|---|
| `cost_N1` | `sin²(π/8) = (2−√2)/4` |
| `cost_N2` | `sin²(π/4) = 1/2` |
| `cost_N3` | `sin²(3π/8) = (2+√2)/4` |
| `cost_N4` | `sin²(π/2) = 1` |
| `cost_ordering` | `cost_N1 < cost_N2 < cost_N3 < cost_N4` |
| `min_cost_bound` | `(2−√2)/4 ∈ (0.146, 0.147)` |

### 5.7 Gauge/Ceiling

The channel ceiling.

| Declaration | Statement |
|---|---|
| `inv_cost` | `1/sin²(π/8) = 4+2√2` |
| `inv_cost_bound` | `4+2√2 ∈ (6.828, 6.830)` |
| `ceiling_eq_6` | `⌊4+2√2⌋ = 6` |
| `ceiling_not_5` | `⌊4+2√2⌋ ≠ 5` |
| `ceiling_not_7` | `⌊4+2√2⌋ ≠ 7` |

### 5.8 Gauge/Partitions

Partition uniqueness.

| Declaration | Statement |
|---|---|
| `partition_321_valid` | `{3,2,1}` is a valid partition of 6 into 3 parts |
| `partition_321_unique` | `a+b+c=6 ∧ a>b>c>0 → a=3∧b=2∧c=1` |
| `no_four_part` | No partition of 6 into 4+ strictly decreasing positive parts |
| `four_part_exceeds_six` | `a>b>c>d>0 → a+b+c+d ≠ 6` |

### 5.9 Gauge/GaugeGroup

Gauge group assignment.

| Declaration | Statement |
|---|---|
| `GaugeGroup` | Inductive type: `SU n \| U n` |
| `sm_gauge_group` | `[SU 3, SU 2, U 1]` |
| `partition_gives_sm` | `partition_to_gauge [3,2,1] = sm_gauge_group` |
| `su3_dim` | `3²−1 = 8` |
| `su2_dim` | `2²−1 = 3` |
| `u1_dim` | `1` |
| `total_gauge_bosons` | `8+3+1 = 12` |

### 5.10 Gauge/BetaCoefficients

One-loop SM beta function coefficients.

| Declaration | Statement | Value |
|---|---|---|
| `b1` | `3×(4/3) + 1/10 = 41/10` | 4.1 |
| `b2` | `3×(4/3) − 22/3 + 1/6 = −19/6` | −3.167 |
| `b3` | `3×(4/3) − 11 = −7` | −7 |
| `b1_minus_b3` | `41/10 − (−7) = 111/10` | 11.1 |
| `b1_minus_b2` | `41/10 − (−19/6) = 283/30` | 9.433 |
| `b2_minus_b3` | `−19/6 − (−7) = 23/6` | 3.833 |
| `per_gen` | `4/3` per generation | |
| `three_gen` | `3 × 4/3 = 4` | |

### 5.11 Dimension/*

| Declaration | Module | Statement |
|---|---|---|
| `rotation_planes` | RotationPlanes | `C(D,2) = D(D−1)/2` |
| `planes_at_D3` | RotationPlanes | `C(3,2) = 3` |
| `d_unique` | DEquals3 | `D>0 ∧ D(D−1)/2=3 → D=3` |
| `d_unique_choose` | DEquals3 | `D≥2 ∧ C(D,2)=3 → D=3` |
| `D1..D5_planes` | Exhaustion | `C(D,2)` for D = 1..5 |
| `only_D3` | Exhaustion | Among D = 1..5, only D=3 gives 3 |
| `large_D` | Exhaustion | `D≥4 → C(D,2)≥6` |
| `self_consistency` | SelfConsistency | `D>0 ∧ 2D=6 → D=3` |
| `two_D_eq_ceiling` | SelfConsistency | `2×3 = 6` |
| `face_count` | FaceCoinc | `2³ = 8` |
| `face_unique` | FaceCoinc | `D>0 ∧ 2^D=8 → D=3` |
| `triple_coincidence` | FaceCoinc | `C(D,2)=3 ∧ 2D=6 ∧ 2^D=8 → D=3` |

### 5.12 Octahedron/NumberMap

All 14 octahedral number identities.

| # | Theorem | Statement |
|---|---|---|
| 1 | `nm_V` | `2×3 = 6` |
| 2 | `nm_F` | `2³ = 8` |
| 3 | `nm_E` | `2×3×2 = 12` |
| 4 | `nm_euler` | `6−12+8 = 2` |
| 5 | `nm_cross` | `C(3,2) = 3` |
| 6 | `nm_2cross_eq_V` | `2×C(3,2) = 6` |
| 7 | `nm_D_times_2powDm1` | `3×2² = 12` |
| 8 | `nm_E_over_V` | `12/6 = 2` |
| 9 | `nm_E_over_F` | `12/8 = 3/2` |
| 10 | `nm_F_over_V` | `8/6 = 4/3` |
| 11 | `nm_cross_times_4` | `C(3,2)×4 = 12` |
| 12 | `nm_V_plus_F` | `6+8 = 14` |
| 13 | `nm_V_times_F` | `6×8 = 48` |
| 14 | `nm_VF_over_E` | `48/12 = 4` |

### 5.13 Alpha/*

The fine-structure constant derivation chain.

| Declaration | Module | Statement |
|---|---|---|
| `alpha_tree_inv` | TreeLevel | `3/sin⁴(π/8) = 72+48√2` |
| `alpha_tree_inv_bound` | TreeLevel | `72+48√2 ∈ (139.882, 139.883)` |
| `correction_origin` | Correction | `1−1/7² = 48/49` |
| `corrected_form` | Correction | `(72+48√2)×48/49 = (3456+2304√2)/49` |
| `alpha_inv` | Corrected | `def := (3456+2304√2)/49` |
| `alpha_inv_bound` | Corrected | `α⁻¹ ∈ (137.028, 137.029)` |
| `alpha_miss` | Corrected | `\|α⁻¹ − 137.036\| < 0.008` |
| `alpha_fractional_miss` | Corrected | `miss/137.036 < 6×10⁻⁵` |
| `route_rotation_planes` | Numerator3 | `C(3,2) = 3` |
| `correction_exact` | EllipticForms | `48/49 = 48/49` |
| `K_ratio_approx` | EllipticForms | `K(0)/K(0.282) ∈ (0.980, 0.982)` |
| `EK_ratio_approx` | EllipticForms | `E(0.202)/K(0.202) ∈ (0.979, 0.980)` |

### 5.14 Electroweak/*

| Declaration | Module | Statement |
|---|---|---|
| `weinberg_symbolic` | WeinbergAngle | `sin²θ_W = (2−√2)/(4−√2)` |
| `weinberg_bound` | WeinbergAngle | `sin²θ_W ∈ (0.2267, 0.2268)` |
| `alpha2_inv` | SU2Coupling | `def := α⁻¹ × sin²θ_W` |
| `K_sin2_theta_W` | KCorrections | `def := (pred−meas)/meas` for sin²θ_W |
| `K_sin2_bound` | KCorrections | `K(sin²θ_W) ∈ (−0.020, −0.019)` |
| `K_alpha_inv` | KCorrections | `def := (pred−meas)/meas` for α⁻¹ |
| `K_alpha_inv_bound` | KCorrections | `K(α⁻¹) ∈ (−0.00006, −0.00005)` |
| `k_product_rule` | KMirror | `(1+kb)(1+kc)−1 = kb+kc+kb×kc` |
| `cross_term_small` | KMirror | `\|K(α)×K(sin²θ)\| < 10⁻⁵` |
| `K_ordering_explicit` | KOrdering | `\|K(α⁻¹)\| < \|K(sin²θ_W)\|` |
| `hypercharge` | Hypercharge | `1/(2×3) = 1/6` |

### 5.15 Koide/*

| Declaration | Module | Statement |
|---|---|---|
| `K_from_D` | KParameter | `(3−1)/3 = 2/3` |
| `K_codata_close_to_two_thirds` | KParameter | `\|K_codata − 2/3\| < 10⁻⁵` |
| `a_sq_from_D` | ASquared | `3−1 = 2` |
| `theta_from_D` | Theta | `(3−1)/3² = 2/9` |
| `cos_phase_0/1/2` | MassRatios | Axiomatised cos bounds at 2/9+2πi/3 |
| `mu_e_ratio_exists` | MassRatios | `∃ r, r ∈ (206.76, 206.78)` |
| `tau_e_ratio_exists` | MassRatios | `∃ r, r ∈ (3477.0, 3478.0)` |
| `mu_e_miss_bound` | CODATAMatch | `\|m_μ/m_e − 206768/1000\| / ... < 10⁻⁵` |

### 5.16 PerParticle/*

| Declaration | Module | Statement |
|---|---|---|
| `photon_D` | Resolution | `C(2,2) = 1` |
| `gluon_D` | Resolution | `C(3,2) = 3` |
| `W_not_triangular` | Resolution | `¬ is_triangular 2` |
| `photon_parity` | ParityCorrelation | `parity_conserved 1` |
| `gluon_parity` | ParityCorrelation | `parity_conserved 3` |
| `W_parity` | ParityCorrelation | `¬ parity_conserved 2` |
| `non_integer_D_unstable` | Confinement | Physical axiom: non-integer D → unstable |
| `proton_stable` | Stability | `¬ leptoquark_decay` |
| `no_room` | Stability | `∀ n>0, 3+2+1+n > 6` |

### 5.17 Relativity/*

| Declaration | Module | Statement |
|---|---|---|
| `c_exact` | SpeedOfLight | `299792458 = 299792458` |
| `planck_ratio` | SpeedOfLight | `l_P/t_P ∈ (299792457, 299792459)` |
| `higgs_partition` | HiggsPartition | `v_lat²+v_hier²=1 → v_hier²=1−v_lat²` |
| `partition_pythagorean` | HiggsPartition | `(p/E)²+(m/E)²=1` from E²=p²+m² |
| `gamma_ge_one` | LorentzFactor | `v_hier∈(0,1] → 1/v_hier ≥ 1` |
| `muon_dilation` | TimeDilation | `64.4/2.197 ∈ (29.3, 29.4)` |

### 5.18 DKSeparation/*

| Declaration | Module | Statement |
|---|---|---|
| `gps_net` | GPSSplit | `45.85−7.21 = 38.64` |
| `D_fraction` | GPSSplit | `45.85/53.06 ∈ (0.864, 0.865)` |
| `K_fraction` | GPSSplit | `7.21/53.06 ∈ (0.135, 0.136)` |
| `DK_partition` | GPSSplit | `45.85/53.06 + 7.21/53.06 = 1` |
| `gr_test_count` | GRClassification | `10+1+4+3 = 18` |
| `frozen_ratio` | FrozenScan | `16/18 = 8/9` |

### 5.19 QED/*

| Declaration | Module | Statement |
|---|---|---|
| `A1_schwinger` | TwoLoop | `1/2` |
| `A2_rational..A2_pi2ln2_coeff` | TwoLoop | Rational prefactors of A₂ terms |
| `d_144..d_2` | TwoLoop | Denominator factorisations |
| `A3_c1..A3_c8` | ThreeLoop | Rational prefactors of A₃ terms |
| `d_72..d_5184` | ThreeLoop | Denominator factorisations |
| `C72` | LeakageRatio | `C(7,2) = 21` |
| `leakage_ratio_bound` | LeakageRatio | `5044/233 ∈ (21, 22)` |
| `A4_val`, `A4_bound` | FourLoop | `A₄ ∈ (−1.9123, −1.9122)` (axiom) |
| `cross_ratio` | CrossTopology | `C81a/C83a ∈ (42.11, 42.12)` |
| `ratio_near_42` | CrossTopology | `\|C81a/C83a − 42\| < 0.13` |
| `inverse_check_order1` | SeriesInversion | `a₁ + (−a₁) = 0` |

### 5.20 Cosmology/*

| Declaration | Module | Statement |
|---|---|---|
| `omega_b` | BaryonDensity | `def := 13/264` |
| `omega_b_bound` | BaryonDensity | `13/264 ∈ (0.04924, 0.04925)` |
| `omega_b_within_1sigma` | BaryonDensity | `\|Ω_b − 0.0490\| < 0.0003` |
| `omega_dm` | DMDensity | `def := π/12` |
| `omega_dm_bound` | DMDensity | `π/12 ∈ (0.26179, 0.26180)` |
| `omega_dm_within_1sigma` | DMDensity | `\|Ω_DM − 0.2607\| < 0.0053` |
| `omega_de` | DEDensity | `def := (251−22π)/264` |
| `omega_de_bound` | DEDensity | `Ω_Λ ∈ (0.6889, 0.6891)` |
| `omega_de_within_1sigma` | DEDensity | `\|Ω_Λ − 0.6889\| < 0.0056` |
| `closure` | Closure | `13/264 + 22π/264 + (251−22π)/264 = 1` |
| `pi_cancellation` | Closure | `22π/264 + (−22π)/264 = 0` |
| `rational_residue` | Closure | `13/264 + 251/264 = 1` |
| `dm_baryon_ratio` | DMBaryonRatio | `(22π/264)/(13/264) = 22π/13` |
| `dm_baryon_bound` | DMBaryonRatio | `22π/13 ∈ (5.316, 5.318)` |
| `h0_ratio` | H0Ratio | `12/11 = 12/11` |
| `h0_miss` | H0Ratio | `\|12/11 − 73.04/67.4\| / ... < 1%` |
| `all_within_1sigma` | PlanckMatch | All three densities within 1σ |

### 5.21 Proton/*

| Declaration | Module | Statement |
|---|---|---|
| `lattice_factor` | LatticeFactor | `6×(π/4) = 3π/2` |
| `lattice_factor_bound` | LatticeFactor | `3π/2 ∈ (4.712, 4.713)` |
| `string_tension` | StringTension | `8×(π/4)/3 = 2π/3` |
| `string_tension_bound` | StringTension | `2π/3 ∈ (2.094, 2.095)` |
| `proton_string_ratio` | ProtonString | `(3π/2)/(2π/3) = 9/4` |
| `no_room` | Stability | `∀ n>0, 3+2+1+n > 6` |

### 5.22 SectorSplitting/*

| Declaration | Module | Statement |
|---|---|---|
| `sector_split` | Formula | `def (κ Δβ ΔΦ) := κ × \|Δβ\| × ΔΦ` |
| `no_split_same_gauge` | Formula | `Δβ=0 → ε=0` |
| `no_split_same_potential` | Formula | `ΔΦ=0 → ε=0` |
| `electronic_dbeta` | GaugeDecomp | `1×(41/10)+0+0 = 41/10` |
| `H_w1`, `H_w3` | GaugeDecomp | `6586/8379`, `1793/8379` |
| `H_weights_sum` | GaugeDecomp | `w₁+w₃ = 1` |
| `H_dbeta_val` | GaugeDecomp | `Δβ(H) = 24086/13965` |
| `H_dbeta_bound` | GaugeDecomp | `Δβ(H) ∈ (1.724, 1.726)` |
| `Cs_w1`, `Cs_w3` | GaugeDecomp | `12172/13965`, `1793/13965` |
| `Cs_weights_sum` | GaugeDecomp | `w₁+w₃ = 1` |
| `Cs_dbeta_val` | GaugeDecomp | `Δβ(Cs) = 62257/23275` |
| `Cs_dbeta_bound` | GaugeDecomp | `Δβ(Cs) ∈ (2.674, 2.676)` |
| `Th229_dbeta` | GaugeDecomp | `Δβ(Th-229) = −589/100` |
| `H_Cs_dbeta_diff` | BetaDiffs | `\|Δβ_H−Δβ_Cs\| = 66341/69825` |
| `H_Cs_diff_bound` | BetaDiffs | `\|Δβ_H−Δβ_Cs\| ∈ (0.950, 0.951)` |
| `Sr_Th_diff` | BetaDiffs | `\|Δβ_Sr−Δβ_Th\| = 999/100` |
| `H_Sr_diff` | BetaDiffs | `\|Δβ_H−Δβ_Sr\| = 331705/139650` |
| `H_Sr_diff_bound` | BetaDiffs | `∈ (2.374, 2.376)` |
| `Cs_Sr_diff_bound` | BetaDiffs | `∈ (1.424, 1.426)` |
| `Sr_Yb_diff` | BetaDiffs | `= 0` |
| `α` | Kappa | `def := 49/(3456+2304√2)` |
| `κ` | Kappa | `def := α²×(1−k₈₃)` |
| `one_minus_k83_bound` | Kappa | `1−k₈₃ ∈ (0.00286, 0.00287)` |
| `kappa_pos` | Kappa | `κ > 0` |
| `kappa_bound` | Kappa | `κ ∈ (1.52×10⁻⁷, 1.54×10⁻⁷)` |
| `ashby_central` | NullRedshift | `def := 2.2×10⁻⁷` |
| `ashby_sigma` | NullRedshift | `def := 2.5×10⁻⁷` |
| `within_1sigma` | NullRedshift | `\|1.45×10⁻⁷−2.2×10⁻⁷\| < 2.5×10⁻⁷` |
| `sigma_distance` | NullRedshift | `0.75/2.50 = 0.30` |
| `ratio_R` | NullRedshift | `R(Sr,Cs\|Th) = 2327077500/1993467500` |
| `ratio_R_bound` | NullRedshift | `R ∈ (1.167, 1.168)` |
| `detection_sigma` | NullRedshift | `72σ at 10⁻¹⁸` |

### 5.23 QuantumComputation/*

| Declaration | Module | Statement |
|---|---|---|
| `sub_quantum_floor` | SubQuantumFloor | `sin²(π/8) = (2−√2)/4` |
| `floor_from_beta` | SubQuantumFloor | `sin²(β/2) = (2−√2)/4` |
| `CKW_monogamy` | CeilingLimit | Axiom: `C²(A\|BC) ≥ C²(AB)+C²(AC)` |
| `six_fits` | CeilingLimit | `6×sin²(π/8) < 1` |
| `seven_exceeds` | CeilingLimit | `7×sin²(π/8) > 1` |

### 5.24 IntegerAlphabet/*

| Declaration | Module | Count |
|---|---|---|
| `int_*` | Primary | 42 integer identities |
| `layer_of` | Transcendentals | String → TransLayer classifier |
| `pi_enters_at_L1` | Transcendentals | `2π/8 = π/4` |
| `omega_dm_beta` | ExponentCounting | `π/12 = β/3` |
| `coeff_identity` | ExponentCounting | `22π = 88β` |
| `closure_beta` | ExponentCounting | Closure in terms of β |
| `ratio_cancels_beta` | ExponentCounting | `(6β)/(8β/3) = 9/4` |

### 5.25 Falsification/SevenKillShots

| Declaration | Statement |
|---|---|
| `F1_ceiling_wrong` | `def := ⌊4+2√2⌋ ≠ 6` |
| `F1_not_triggered` | `¬ F1_ceiling_wrong` (proven) |
| `F2_fourth_gen` | `def (m) := m < 10⁶ MeV` |
| `F3_weinberg` | `def (m σ) := \|m − sin²θ_W\| > 5σ` |
| `F4_koide` | `def (K σ) := \|K − 2/3\| > 5σ` |
| `F5_null_modulation` | `def (a) := a < 10⁻¹⁸` |
| `F6_electronic_splitting` | `def (a) := a > 0` |
| `F7_dm_ratio` | `def (m σ) := \|m − 22π/13\| > 5σ` |
| `pctrm_falsified` | Disjunction of F1–F7 |

---

## 6. Axiom Registry

### 6.1 Numerical Bounds (CAS-Verifiable)

| Axiom | Value | Module | Verification |
|---|---|---|---|
| `K_0282_bound` | `K(0.282) ∈ (1.6013, 1.6014)` | EllipticIntegrals | `Mathematica: EllipticK[0.282^2]` |
| `K_0995_bound` | `K(0.995) ∈ (3.6956, 3.6970)` | EllipticIntegrals | Laporta 2017 |
| `K_0997_bound` | `K(0.997) ∈ (3.880, 3.881)` | EllipticIntegrals | CAS |
| `E_0202_bound` | `E(0.202) ∈ (1.5494, 1.5495)` | EllipticIntegrals | CAS |
| `K_0202_bound` | `K(0.202) ∈ (1.5822, 1.5823)` | EllipticIntegrals | CAS |
| `k83_bound` | `k₈₃ ∈ (0.99713, 0.99714)` | EllipticIntegrals | Laporta 2017 Table 2 |
| `k81_bound` | `k₈₁ ∈ (0.999993, 0.999995)` | EllipticIntegrals | Laporta 2017 Table 2 |
| `cross_ratio_bound` | `C81a/C83a ∈ (42.11, 42.12)` | EllipticIntegrals | Laporta tables |
| `A4_bound` | `A₄ ∈ (−1.9123, −1.9122)` | QED/FourLoop | Laporta 2017, 30 digits |
| `cos_phase_0` | `cos(2/9) ∈ (0.97537, 0.97538)` | Koide/MassRatios | CAS |
| `cos_phase_1` | `cos(2/9+2π/3) ∈ (−0.6181, −0.6180)` | Koide/MassRatios | CAS |
| `cos_phase_2` | `cos(2/9+4π/3) ∈ (−0.3574, −0.3573)` | Koide/MassRatios | CAS |
| `pi_sq_lo/hi` | `π² ∈ (9.8696, 9.8697)` | QED/TwoLoop | OEIS A000796 |
| `zeta3_lo/hi` | `ζ(3) ∈ (1.20205, 1.20206)` | QED/TwoLoop | OEIS A002117 |
| `ln2_lo/hi` | `ln(2) ∈ (0.69314, 0.69315)` | QED/TwoLoop | OEIS A002162 |

### 6.2 Positivity

| Axiom | Statement | Module |
|---|---|---|
| `C81a_pos` | `C81a > 0` | EllipticIntegrals |
| `C83a_pos` | `C83a > 0` | EllipticIntegrals |

### 6.3 Physical Postulates

| Axiom | Statement | Module |
|---|---|---|
| `triangular_parity` | Triangular N → parity conserved | PerParticle |
| `non_triangular_parity_violation` | Non-triangular N → parity violated | PerParticle |
| `integer_D_necessary` | Stability → integer D | PerParticle |
| `leptoquark_needs_7` | Leptoquark decay → channel 7 available | PerParticle |
| `no_channel_above_ceiling` | n > 6 → channel not available | PerParticle |
| `CKW_monogamy` | Coffman-Kundu-Wootters inequality | QuantumComputation |
| `β_of_p_strict_mono` | β(p) strictly monotone | LpMonotonicity |

### 6.4 Replacement Strategy

Every axiom in category 6.1 is a numerical bound verifiable by any computer algebra system. The verification command for each is:

```mathematica
(* Mathematica *)
N[EllipticK[0.282^2], 20]        (* K_0282_bound *)
N[EllipticK[0.995^2], 20]        (* K_0995_bound *)
N[Cos[2/9], 20]                   (* cos_phase_0 *)
N[Zeta[3], 20]                    (* zeta3 *)
```

Each axiom can be replaced with a Lean4 proof when Mathlib adds support for the relevant special function. The replacement is a local change to one file; no other file depends on the proof method, only on the type signature.

---

## 7. Tactic Reference

| Tactic | Purpose | Approximate Count |
|---|---|---|
| `norm_num` | Integer and rational arithmetic | ~120 |
| `ring` | Polynomial identity over ℚ or ℝ | ~80 |
| `omega` | ℕ/ℤ linear arithmetic (partition proofs, D=3) | ~25 |
| `nlinarith` | Nonlinear real bounds (√2 bounds, π bounds) | ~60 |
| `linarith` | Linear real arithmetic | ~30 |
| `field_simp` | Clear denominators before `ring` | ~40 |
| `native_decide` | Decidable propositions (C(n,k) values) | ~15 |
| `positivity` | Prove `x > 0` or `x ≥ 0` | ~10 |
| `rfl` | Definitional equality | ~15 |

---

## 8. Sorry Audit

### 8.1 Residual Sorries

| # | File | Theorem | Category | Resolution |
|---|---|---|---|---|
| 1 | L1Circumference | `L1_circumference` (inner sorry) | Quadrant symmetry of \|sin\|+\|cos\| | Mathlib piecewise integral splitting |
| 2 | Kappa | `kappa_bound` | Product of two interval bounds | Integer numerator expansion + `norm_num` |
| 3 | SU2Coupling | `alpha2_inv_bound` | Product of two interval bounds | Same technique as #2 |

### 8.2 Resolution Path

**Sorry 1 (quadrant symmetry).** The quadrant integral ∫₀^{π/2}(sinθ+cosθ)dθ = 2 is proven. The remaining sorry asserts that the full integral over [0,2π] with absolute values equals 4× the quadrant integral. This requires splitting the integral at π/2, π, 3π/2 and showing that |sin|+|cos| has quarter-turn symmetry. Mathlib's `intervalIntegral.integral_comp_add_right` and sign-analysis lemmas provide the infrastructure. Estimated effort: 30 lines.

**Sorries 2–3 (interval products).** The pattern is: given `a ∈ (a_lo, a_hi)` and `b ∈ (b_lo, b_hi)` with `a,b > 0`, prove `a×b ∈ (a_lo×b_lo, a_hi×b_hi)`. This is a standard interval arithmetic step. The difficulty is that `nlinarith` times out on the 10⁻⁷ scale numbers. Resolution: scale to integers (multiply through by 10¹⁴), apply `norm_num`, then divide back. Estimated effort: 15 lines each.

---

## 9. Declaration Summary

| Module | Theorems | Definitions | Axioms | Total |
|---|---|---|---|---|
| Basic/VDR | 7 | 8 | 0 | 15 |
| Basic/Combinatorics | 11 | 2 | 0 | 13 |
| Basic/Trig | 9 | 0 | 0 | 9 |
| Basic/EllipticIntegrals | 0 | 0 | 15 | 15 |
| Foundation/Beta | 10 | 1 | 0 | 11 |
| Foundation/L1Circumference | 5 | 0 | 0 | 5 |
| Foundation/HopExhaustion | 6 | 2 | 0 | 8 |
| Foundation/LpMonotonicity | 4 | 0 | 3 | 7 |
| Gauge/CostFunction | 6 | 0 | 0 | 6 |
| Gauge/Ceiling | 4 | 0 | 0 | 4 |
| Gauge/Partitions | 5 | 1 | 0 | 6 |
| Gauge/GaugeGroup | 5 | 3 | 0 | 8 |
| Gauge/Saturation | 3 | 0 | 0 | 3 |
| Gauge/BetaCoefficients | 11 | 0 | 0 | 11 |
| Dimension/RotationPlanes | 2 | 0 | 0 | 2 |
| Dimension/DEquals3 | 2 | 0 | 0 | 2 |
| Dimension/Exhaustion | 7 | 0 | 0 | 7 |
| Dimension/SelfConsistency | 3 | 0 | 0 | 3 |
| Dimension/FaceCoinc | 3 | 0 | 0 | 3 |
| Octahedron/* | 17 | 0 | 0 | 17 |
| Alpha/TreeLevel | 3 | 0 | 0 | 3 |
| Alpha/Correction | 2 | 0 | 0 | 2 |
| Alpha/Corrected | 4 | 2 | 0 | 6 |
| Alpha/Numerator3 | 3 | 0 | 0 | 3 |
| Alpha/EllipticForms | 4 | 0 | 0 | 4 |
| Electroweak/WeinbergAngle | 2 | 1 | 0 | 3 |
| Electroweak/SU2Coupling | 1 | 1 | 0 | 2 |
| Electroweak/KCorrections | 2 | 2 | 0 | 4 |
| Electroweak/KMirror | 3 | 0 | 0 | 3 |
| Electroweak/KOrdering | 3 | 0 | 0 | 3 |
| Electroweak/Hypercharge | 3 | 0 | 0 | 3 |
| Koide/KParameter | 2 | 1 | 0 | 3 |
| Koide/ASquared | 2 | 1 | 0 | 3 |
| Koide/Theta | 2 | 0 | 0 | 2 |
| Koide/MassRatios | 4 | 0 | 3 | 7 |
| Koide/CODATAMatch | 2 | 2 | 0 | 4 |
| PerParticle/Resolution | 5 | 0 | 0 | 5 |
| PerParticle/TriangularFilter | 0 | 1 | 3 | 4 |
| PerParticle/ParityCorrelation | 4 | 0 | 0 | 4 |
| PerParticle/Confinement | 1 | 0 | 4 | 5 |
| PerParticle/Stability | 3 | 0 | 3 | 6 |
| Relativity/SpeedOfLight | 2 | 0 | 0 | 2 |
| Relativity/HiggsPartition | 3 | 0 | 0 | 3 |
| Relativity/LorentzFactor | 2 | 0 | 0 | 2 |
| Relativity/TimeDilation | 3 | 0 | 0 | 3 |
| DKSeparation/GPSSplit | 6 | 0 | 0 | 6 |
| DKSeparation/GRClassification | 5 | 0 | 0 | 5 |
| DKSeparation/FrozenScan | 3 | 0 | 0 | 3 |
| QED/TwoLoop | 11 | 0 | 6 | 17 |
| QED/ThreeLoop | 11 | 0 | 0 | 11 |
| QED/LeakageRatio | 3 | 0 | 0 | 3 |
| QED/FourLoop | 3 | 0 | 2 | 5 |
| QED/CrossTopology | 5 | 0 | 0 | 5 |
| QED/SeriesInversion | 5 | 0 | 0 | 5 |
| Cosmology/BaryonDensity | 4 | 3 | 0 | 7 |
| Cosmology/DMDensity | 3 | 1 | 0 | 4 |
| Cosmology/DEDensity | 2 | 1 | 0 | 3 |
| Cosmology/Closure | 4 | 0 | 0 | 4 |
| Cosmology/DMBaryonRatio | 3 | 0 | 0 | 3 |
| Cosmology/H0Ratio | 4 | 0 | 0 | 4 |
| Cosmology/PlanckMatch | 5 | 0 | 0 | 5 |
| Proton/LatticeFactor | 2 | 0 | 0 | 2 |
| Proton/StringTension | 2 | 0 | 0 | 2 |
| Proton/ProtonString | 3 | 0 | 0 | 3 |
| Proton/Stability | 3 | 0 | 0 | 3 |
| SectorSplitting/Formula | 3 | 1 | 0 | 4 |
| SectorSplitting/GaugeDecomp | 15 | 0 | 0 | 15 |
| SectorSplitting/BetaDiffs | 10 | 0 | 0 | 10 |
| SectorSplitting/Kappa | 5 | 3 | 0 | 8 |
| SectorSplitting/NullRedshift | 7 | 2 | 0 | 9 |
| QuantumComputation/SubQuantumFloor | 3 | 0 | 0 | 3 |
| QuantumComputation/CeilingLimit | 3 | 0 | 1 | 4 |
| IntegerAlphabet/Primary | 42 | 0 | 0 | 42 |
| IntegerAlphabet/Transcendentals | 5 | 1 | 0 | 6 |
| IntegerAlphabet/ExponentCounting | 4 | 0 | 0 | 4 |
| Falsification/SevenKillShots | 2 | 8 | 0 | 10 |
| **Total** | **~310** | **~50** | **~40** | **~400** |

---

## 10. Verification Certificate

A clean `lake build` with the following properties constitutes the verification certificate:

| Property | Requirement | Status |
|---|---|---|
| Compilation | Zero errors | Required |
| Warnings | Zero warnings | Required |
| Sorry count | 3 (documented in §8) | Current |
| Axiom count | 24 (documented in §6) | Current |
| Mathlib version | Pinned at v4.14.0 | Fixed |
| Lean version | Pinned at v4.14.0 | Fixed |

### 10.1 What a Clean Build Proves

1. Every arithmetic chain over ℚ is a symbolic identity.
2. Every natural number claim is decided by the kernel.
3. Every real-valued bound is derived from axiomatised transcendental bounds via `nlinarith`.
4. The cosmological closure Ω_b + Ω_DM + Ω_Λ = 1 is a symbolic cancellation (π drops out).
5. The partition {3,2,1} of ceiling 6 is unique (by `omega` over all candidates).
6. D = 3 is the unique positive integer with C(D,2) = 3 (by `omega`).
7. L1 is the only Lp metric with integer circumference (by irrationality of π and √2).
8. The gauge decomposition weights sum to 1 for each transition (by `ring`).
9. All pairwise |Δβ| differences are exact rationals (by `ring` + `norm_num`).
10. κ > 0 (by `positivity`).
11. The prediction sits within 1σ of the Ashby-Parker-Patla measurement (by `norm_num`).
12. The zero-free-parameter ratio R ∈ (1.167, 1.168) (by `norm_num`).
13. F1 (ceiling wrong) is currently proven false.
14. Proton stability follows from ceiling saturation (by `norm_num` + axiom chain).

### 10.2 What a Clean Build Does Not Prove

1. That the physical axioms describe reality (this is what experiments test).
2. The elliptic integral values (axiomatised, verifiable by CAS).
3. The cosine values at Koide phases (axiomatised, verifiable by CAS).
4. The Laporta constant A₄ (axiomatised from Laporta 2017).
5. The CKW monogamy inequality (axiomatised from Coffman-Kundu-Wootters 2000).
6. The three residual sorry items (documented in §8).

---

## 11. Extension Guide

### 11.1 Adding a New Prediction

1. Create a new `.lean` file in the appropriate module directory.
2. Import the required upstream modules.
3. State the prediction as a `theorem` with its type signature.
4. Discharge the proof using the symbolic tactics in §7.
5. Add the import to `Master.lean`.
6. Run `lake build` to verify.

### 11.2 Replacing an Axiom with a Proof

1. Locate the axiom in `Basic/EllipticIntegrals.lean` or the relevant module.
2. Change `axiom` to `theorem`.
3. Provide the proof body.
4. Run `lake build` to verify that all downstream theorems still compile.

### 11.3 Closing a Sorry

1. Locate the sorry in the file listed in §8.
2. Replace `sorry` with the proof body.
3. Run `lake build`.
4. Update §8 of this document.

### 11.4 Adding a New CODATA Comparison

1. Define the CODATA value as a rational constant (`def x_codata : ℚ := ...`).
2. Define the PCTRM prediction (symbolic expression or rational bound).
3. State the comparison as `|prediction − x_codata| < bound`.
4. Discharge using `norm_num` (for ℚ) or `nlinarith` with transcendental bounds (for ℝ).

---

## 12. References

1. Laporta, S. High-precision calculation of the 4-loop contribution to the electron g-2 in QED. Physics Letters B 772, 232 (2017).
2. Coffman, V., Kundu, J. & Wootters, W.K. Distributed entanglement. Physical Review A 61, 052306 (2000).
3. CODATA 2022. Recommended Values of the Fundamental Physical Constants.
4. Ashby, N., Parker, T.E. & Patla, B.R. A null test of general relativity based on a long-term comparison of atomic transition frequencies. Nature Physics 14, 822–826 (2018).
5. Planck Collaboration. Planck 2018 results. VI. Cosmological parameters. A&A 641, A6 (2020).
6. The mathlib Community. Mathlib4. https://github.com/leanprover-community/mathlib4.

---

**END OF TECHNICAL SPECIFICATION**
