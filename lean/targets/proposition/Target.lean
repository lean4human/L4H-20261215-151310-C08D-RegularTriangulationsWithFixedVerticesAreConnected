import Mathlib.Basic.Real.Basic
import Mathlib.Analysis.Convex.Hull
import Mathlib.LinearAlgebra.AffineSpace.Independent
import Mathlib.Data.Set.Card

abbrev FlipPt (d : ℕ) := Fin d → ℝ
abbrev FlipComplex (d : ℕ) := Set (Set (FlipPt d))

def flipIndep {d : ℕ} (S : Set (FlipPt d)) : Prop :=
  AffineIndependent ℝ (fun p : S => (p : FlipPt d))

def flipMesh {d : ℕ} (P : Set (FlipPt d)) (T : FlipComplex d) : Prop :=
  (∀ S ∈ T, S ⊆ P ∧ flipIndep S) ∧
  (∀ S ∈ T, ∀ R ⊆ S, R ∈ T) ∧
  (∀ p ∈ P, {p} ∈ T) ∧
  (∀ x ∈ convexHull ℝ P, ∃ S ∈ T, x ∈ convexHull ℝ S) ∧
  (∀ S ∈ T, ∀ R ∈ T, convexHull ℝ S ∩ convexHull ℝ R = convexHull ℝ (S ∩ R))

def flipLink {d : ℕ} (T : FlipComplex d) (S : Set (FlipPt d)) : FlipComplex d :=
  {R | Disjoint R S ∧ R ∪ S ∈ T}

def flipPart {d : ℕ} (Z A : Set (FlipPt d)) (L : FlipComplex d) : FlipComplex d :=
  {F | ∃ S ⊆ Z, ¬ A ⊆ S ∧ ∃ R ∈ L, F = S ∪ R}

def flipStep {d : ℕ} (P : Set (FlipPt d)) (T U : FlipComplex d) : Prop :=
  ∃ A B : Set (FlipPt d), ∃ L : FlipComplex d,
    A.Nonempty ∧ B.Nonempty ∧ Disjoint A B ∧ A ∪ B ⊆ P ∧
    (convexHull ℝ A ∩ convexHull ℝ B).Nonempty ∧
    (∀ z ∈ A ∪ B, flipIndep ((A ∪ B) \ {z})) ∧
    (∀ z ∈ A, (A ∪ B) \ {z} ∈ T ∧ flipLink T ((A ∪ B) \ {z}) = L) ∧
    U = (T \ flipPart (A ∪ B) A L) ∪ flipPart (A ∪ B) B L

def flipPath {d : ℕ} (P : Set (FlipPt d)) (ok : FlipComplex d → Prop)
    (T U : FlipComplex d) : Prop :=
  ∃ (m : ℕ) (F : ℕ → FlipComplex d), F 0 = T ∧ F m = U ∧
    (∀ i ≤ m, ok (F i)) ∧
    (∀ i < m, flipStep P (F i) (F (i+1)) ∨ flipStep P (F (i+1)) (F i))


def flipRegular {d : ℕ} (P : Set (FlipPt d)) (T : FlipComplex d) : Prop :=
  flipMesh P T ∧
    ∃ h : FlipPt d → ℝ, ∀ S : Set (FlipPt d),
      S ∈ T ↔ S ⊆ P ∧
        ∃ f : FlipPt d →ₗ[ℝ] ℝ, ∃ b : ℝ,
          (∀ p ∈ S, h p = f p + b) ∧ (∀ p ∈ P \ S, f p + b < h p)

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (P : Set (FlipPt d)), P.Finite → P.Nonempty →
    ∀ T U, flipRegular P T → flipRegular P U → flipPath P (flipRegular P) T U
