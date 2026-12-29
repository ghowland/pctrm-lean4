import Mathlib.Data.Rat.Basic
import Mathlib.Data.Rat.Order

namespace PCTRM

inductive VDR where
  | exact : Int → Nat → VDR
  | nested : Int → Nat → VDR → VDR
  deriving Repr, BEq

namespace VDR

def toQ : VDR → ℚ
  | exact v d => (v : ℚ) / (d : ℚ)
  | nested v d r => (v : ℚ) / (d : ℚ) + r.toQ

theorem toQ_exact (v : Int) (d : Nat) : (exact v d).toQ = (v : ℚ) / (d : ℚ) := rfl

theorem toQ_nested (v : Int) (d : Nat) (r : VDR) :
    (nested v d r).toQ = (v : ℚ) / (d : ℚ) + r.toQ := rfl

def fromInt (n : Int) : VDR := exact n 1

def fromRat (num : Int) (den : Nat) : VDR := exact num den

def zero : VDR := exact 0 1

def one : VDR := exact 1 1

theorem fromInt_toQ (n : Int) : (fromInt n).toQ = (n : ℚ) := by
  simp [fromInt, toQ, Nat.cast_one, div_one]

theorem zero_toQ : zero.toQ = 0 := by
  simp [zero, toQ, Int.cast_zero, zero_div]

theorem one_toQ : one.toQ = 1 := by
  simp [one, toQ, Int.cast_one, Nat.cast_one, div_one]

def eq_val (a b : VDR) : Prop := a.toQ = b.toQ

theorem eq_val_refl (a : VDR) : eq_val a a := rfl

theorem eq_val_symm {a b : VDR} (h : eq_val a b) : eq_val b a := h.symm

theorem eq_val_trans {a b c : VDR} (h1 : eq_val a b) (h2 : eq_val b c) : eq_val a c :=
  h1.trans h2

/-- Two VDR representations of the same rational are equal in value. -/
theorem exact_nested_eq (v1 : Int) (d1 : Nat) (v2 : Int) (d2 : Nat) (r : VDR)
    (h : (v1 : ℚ) / d1 = (v2 : ℚ) / d2 + r.toQ) :
    eq_val (exact v1 d1) (nested v2 d2 r) := by
  simp [eq_val, toQ]; exact h

/-- Nesting preserves value: VDR(10234234, 1000000, 0) = VDR(10234234, 1000000). -/
theorem nested_zero_eq_exact (v : Int) (d : Nat) :
    eq_val (nested v d zero) (exact v d) := by
  simp [eq_val, toQ, zero, Int.cast_zero, zero_div, add_zero]

end VDR
end PCTRM
