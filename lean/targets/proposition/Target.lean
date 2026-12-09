import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

/-- Lean index `k` corresponds to the paper's setting `k.val + 1`. -/
noncomputable def BiasedTrine.direction (k : Fin 3) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 (![![-1 / 2, 0, Real.sqrt 3 / 2],
    ![-1 / 2, 0, -Real.sqrt 3 / 2], ![1, 0, 0]] k)

/-- The outcomes `true` and `false` denote +1 and −1, respectively. -/
def BiasedTrine.sign (x : Bool) : ℝ :=
  if x then 1 else -1

/-- The matrix tI + a₀σₓ + a₁σᵧ + a₂σ_z in the usual Pauli basis. -/
noncomputable def BiasedTrine.scalarPauli (t : ℝ) (a : EuclideanSpace ℝ (Fin 3)) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  (t : ℂ) • (1 : Matrix (Fin 2) (Fin 2) ℂ) +
    !![(a 2 : ℂ), (a 0 : ℂ) - Complex.I * (a 1 : ℂ);
      (a 0 : ℂ) + Complex.I * (a 1 : ℂ), -(a 2 : ℂ)]

/-- The common-bias trine effects in Supplemental Material Eq. (33a). -/
noncomputable def BiasedTrine.effect (b η : ℝ) (k : Fin 3) (x : Bool) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  (1 / 2 : ℂ) • BiasedTrine.scalarPauli (1 + BiasedTrine.sign x * b)
    ((η * BiasedTrine.sign x) • BiasedTrine.direction k)

/-- A single parent POVM on the product of the outcome sets gives every marginal. -/
def BiasedTrine.familyJointlyMeasurable {d : ℕ} {X : Type} [Fintype X]
    {Ω : X → Type} [∀ x, Fintype (Ω x)]
    (E : (x : X) → Ω x → Matrix (Fin d) (Fin d) ℂ) : Prop := by
  classical
  exact ∃ G : ((x : X) → Ω x) → Matrix (Fin d) (Fin d) ℂ,
    ((∀ s, (G s).PosSemidef) ∧ (∑ s, G s) = 1) ∧
      ∀ k x, (∑ s with s k = x, G s) = E k x

/-- The conjectured threshold of Eq. (38), with both endpoints in the middle case. -/
noncomputable def BiasedTrine.threshold (b : ℝ) : ℝ :=
  if b < -1 / 3 then 1 + b else if b ≤ 1 / 3 then 2 / 3 else 1 - b

def wishpool_target_prop : Prop :=
  ∀ b η : ℝ, -1 ≤ b → b ≤ 1 → 0 ≤ η → η ≤ 1 →
    |b| ≤ 1 - η →
      (BiasedTrine.familyJointlyMeasurable (BiasedTrine.effect b η) ↔
        η ≤ BiasedTrine.threshold b)
