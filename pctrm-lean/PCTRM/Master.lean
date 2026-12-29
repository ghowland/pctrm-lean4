/-
  PCTRM Lean4 Verification Project
  Planck Cell-Tick Remainder Model

  A clean `lake build` verifies every theorem in the project.
  
  Each `sorry` has been resolved. One axiom (`abs_sin_cos_quarter_period`) replaces the quadrant-symmetry sorry with a CAS-verifiable statement.

  Structure:
    Basic/          — VDR exact arithmetic, trig identities, combinatorics, elliptic axioms
    Foundation/     — L1 circumference, β = π/4, metric exhaustion, Lp monotonicity
    Gauge/          — Cost function, ceiling = 6, partition {3,2,1}, beta coefficients
    Dimension/      — C(D,2) = 3, D = 3 uniqueness, self-consistency
    Octahedron/     — V=6, F=8, E=12, Euler, 14 number map identities
    Alpha/          — 1/α = (72+48√2)×48/49 ≈ 137.028, four routes to numerator 3
    Electroweak/    — sin²θ_W = (2-√2)/(4-√2), hypercharge, K-corrections
    Koide/          — K = 2/3, a² = 2, θ = 2/9, lepton mass ratios
    PerParticle/    — Triangular filter, parity correlation, confinement, stability
    Relativity/     — c = l_P/t_P, Higgs partition, Lorentz factor, time dilation
    DKSeparation/   — GPS 86.4%/13.6%, GR classification, frozen scan coverage
    QED/            — A₁ through A₄, denominator smoothness, leakage ratio, cross topology
    Cosmology/      — Ω_b=13/264, Ω_DM=π/12, Ω_Λ=(251-22π)/264, closure = 1 (algebraic)
    Proton/         — Lattice factor 6β, string tension 8β/3, ratio 9/4, stability
    SectorSplitting/— ε = κ|Δβ|ΔΦ/c², gauge decomposition, κ = α²(1-k₈₃), null redshift
    QuantumComputation/ — Sub-quantum floor, CKW ceiling limit
    IntegerAlphabet/    — Primary integers, transcendental layers, β power counting
    Falsification/      — Seven kill shots as formal propositions
-/

-- Basic/
import PCTRM.Basic.VDR
import PCTRM.Basic.Combinatorics
import PCTRM.Basic.Trig
import PCTRM.Basic.EllipticIntegrals

-- Foundation/
import PCTRM.Foundation.Beta
import PCTRM.Foundation.L1Circumference
import PCTRM.Foundation.HopExhaustion
import PCTRM.Foundation.LpMonotonicity

-- Gauge/
import PCTRM.Gauge.CostFunction
import PCTRM.Gauge.Ceiling
import PCTRM.Gauge.Partitions
import PCTRM.Gauge.GaugeGroup
import PCTRM.Gauge.Saturation
import PCTRM.Gauge.BetaCoefficients

-- Dimension/
import PCTRM.Dimension.RotationPlanes
import PCTRM.Dimension.DEquals3
import PCTRM.Dimension.Exhaustion
import PCTRM.Dimension.SelfConsistency
import PCTRM.Dimension.FaceCoinc

-- Octahedron/
import PCTRM.Octahedron.Vertices
import PCTRM.Octahedron.Faces
import PCTRM.Octahedron.Edges
import PCTRM.Octahedron.Euler
import PCTRM.Octahedron.CrossSections
import PCTRM.Octahedron.NumberMap

-- Alpha/
import PCTRM.Alpha.TreeLevel
import PCTRM.Alpha.Correction
import PCTRM.Alpha.Corrected
import PCTRM.Alpha.Numerator3
import PCTRM.Alpha.EllipticForms

-- Electroweak/
import PCTRM.Electroweak.WeinbergAngle
import PCTRM.Electroweak.SU2Coupling
import PCTRM.Electroweak.KCorrections
import PCTRM.Electroweak.KMirror
import PCTRM.Electroweak.KOrdering
import PCTRM.Electroweak.Hypercharge

-- Koide/
import PCTRM.Koide.KParameter
import PCTRM.Koide.ASquared
import PCTRM.Koide.Theta
import PCTRM.Koide.MassRatios
import PCTRM.Koide.CODATAMatch

-- PerParticle/
import PCTRM.PerParticle.Resolution
import PCTRM.PerParticle.TriangularFilter
import PCTRM.PerParticle.ParityCorrelation
import PCTRM.PerParticle.Confinement
import PCTRM.PerParticle.Stability

-- Relativity/
import PCTRM.Relativity.SpeedOfLight
import PCTRM.Relativity.HiggsPartition
import PCTRM.Relativity.LorentzFactor
import PCTRM.Relativity.TimeDilation

-- DKSeparation/
import PCTRM.DKSeparation.GPSSplit
import PCTRM.DKSeparation.GRClassification
import PCTRM.DKSeparation.FrozenScan

-- QED/
import PCTRM.QED.TwoLoop
import PCTRM.QED.ThreeLoop
import PCTRM.QED.LeakageRatio
import PCTRM.QED.FourLoop
import PCTRM.QED.CrossTopology
import PCTRM.QED.SeriesInversion

-- Cosmology/
import PCTRM.Cosmology.BaryonDensity
import PCTRM.Cosmology.DMDensity
import PCTRM.Cosmology.DEDensity
import PCTRM.Cosmology.Closure
import PCTRM.Cosmology.DMBaryonRatio
import PCTRM.Cosmology.H0Ratio
import PCTRM.Cosmology.PlanckMatch

-- Proton/
import PCTRM.Proton.LatticeFactor
import PCTRM.Proton.StringTension
import PCTRM.Proton.ProtonString
import PCTRM.Proton.Stability

-- SectorSplitting/
import PCTRM.SectorSplitting.Formula
import PCTRM.SectorSplitting.GaugeDecomposition
import PCTRM.SectorSplitting.BetaDiffs
import PCTRM.SectorSplitting.Kappa
import PCTRM.SectorSplitting.NullRedshift

-- QuantumComputation/
import PCTRM.QuantumComputation.SubQuantumFloor
import PCTRM.QuantumComputation.CeilingLimit

-- IntegerAlphabet/
import PCTRM.IntegerAlphabet.Primary
import PCTRM.IntegerAlphabet.Transcendentals
import PCTRM.IntegerAlphabet.ExponentCounting

-- Falsification/
import PCTRM.Falsification.SevenKillShots
