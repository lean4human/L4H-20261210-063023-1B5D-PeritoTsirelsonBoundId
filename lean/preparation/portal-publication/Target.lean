import Mathlib

open scoped BigOperators Matrix Kronecker ComplexOrder MatrixOrder

noncomputable def PeritoTsirelsonTarget.root (d : ℕ) : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / d)

noncomputable def PeritoTsirelsonTarget.clock (d : ℕ) : Matrix (ZMod d) (ZMod d) ℂ :=
  Matrix.diagonal (fun i => PeritoTsirelsonTarget.root d ^ i.val)

def PeritoTsirelsonTarget.shift (d : ℕ) [NeZero d] : Matrix (ZMod d) (ZMod d) ℂ :=
  Matrix.circulant (fun i => if i = 1 then 1 else 0)

def PeritoTsirelsonTarget.IsDObservable (d : ℕ) {a : Type*} [Fintype a] [DecidableEq a]
    (A : Matrix a a ℂ) : Prop :=
  A ∈ Matrix.unitaryGroup a ℂ ∧ A ^ d = 1

def PeritoTsirelsonTarget.DensityState (a : Type*) [Fintype a] [DecidableEq a] :=
  {ρ : CStarMatrix a a ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

noncomputable def PeritoTsirelsonTarget.bellOperator (d : ℕ) {a b : Type*}
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (A : Fin 2 → Matrix a a ℂ) (B : Fin d → Matrix b b ℂ) :
    Matrix (a × b) (a × b) ℂ :=
  ∑ x, ∑ y, PeritoTsirelsonTarget.root d ^ (x.val * y.val) • (A x ⊗ₖ B y)

noncomputable def PeritoTsirelsonTarget.bellValue (d : ℕ) {a b : Type*}
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (A : Fin 2 → Matrix a a ℂ) (B : Fin d → Matrix b b ℂ)
    (ρ : Matrix (a × b) (a × b) ℂ) : ℝ :=
  (Matrix.trace (ρ * PeritoTsirelsonTarget.bellOperator d A B)).re

noncomputable def PeritoTsirelsonTarget.coefficient (d : ℕ) (y k : Fin d) : ℂ :=
  let ω := PeritoTsirelsonTarget.root d
  ((-1 : ℂ) ^ k.val * ω ^ (k.val * (k.val + 1) / 2) * ω ^ (-(y.val * (1 + k.val) : ℤ))) /
    ((d : ℂ) * (Real.sin (Real.pi / (d : ℝ) * ((k.val : ℝ) + 1 / 2)) : ℂ))

noncomputable def PeritoTsirelsonTarget.bob (d : ℕ) [NeZero d] (y : Fin d) :
    Matrix (ZMod d) (ZMod d) ℂ :=
  ∑ k : Fin d, PeritoTsirelsonTarget.coefficient d y k •
    (PeritoTsirelsonTarget.shift d ^ (k.val + 1) * PeritoTsirelsonTarget.clock d ^ k.val)

noncomputable def PeritoTsirelsonTarget.entangledVector (ι : Type*) [Fintype ι] [DecidableEq ι]
    (i : ι × ι) : ℂ :=
  if i.1 = i.2 then ((Real.sqrt (Fintype.card ι : ℝ))⁻¹ : ℝ) else 0

noncomputable def PeritoTsirelsonTarget.entangled (ι : Type*) [Fintype ι] [DecidableEq ι] :
    Matrix (ι × ι) (ι × ι) ℂ :=
  Matrix.vecMulVec (PeritoTsirelsonTarget.entangledVector ι)
    (star (PeritoTsirelsonTarget.entangledVector ι))

open PeritoTsirelsonTarget

def wishpool_target_prop : Prop := ∀ (d : ℕ) (hd : 2 ≤ d),
  letI : NeZero d := ⟨Nat.ne_zero_of_lt hd⟩
  (∀ (n m : ℕ) (A : Fin 2 → Matrix (Fin n) (Fin n) ℂ)
      (B : Fin d → Matrix (Fin m) (Fin m) ℂ) (ρ : DensityState (Fin n × Fin m)),
    (∀ x, IsDObservable d (A x)) → (∀ y, IsDObservable d (B y)) →
      bellValue d A B ρ.1 ≤ 2 / Real.sin (Real.pi / (2 * (d : ℝ)))) ∧
  (∀ x, IsDObservable d ((![clock d, shift d]) x)) ∧
  (∀ y, IsDObservable d (bob d y)) ∧
  (0 ≤ CStarMatrix.ofMatrix (entangled (ZMod d)) ∧ Matrix.trace (entangled (ZMod d)) = 1) ∧
  bellValue d ![clock d, shift d] (bob d) (entangled (ZMod d)) =
    2 / Real.sin (Real.pi / (2 * (d : ℝ)))
