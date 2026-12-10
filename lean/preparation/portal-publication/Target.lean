import Mathlib

open Matrix
open scoped BigOperators ComplexOrder

/-- A vector with at most `k` nonzero coordinates. -/
noncomputable def JMPPAbsoluteTwoIncoherence.IsKSparse {n : ℕ} (k : ℕ)
    (v : Fin n → ℂ) : Prop :=
  (Finset.univ.filter fun i => v i ≠ 0).card ≤ k

/-- A finite sum of outer products of vectors with support size at most `k`. -/
def JMPPAbsoluteTwoIncoherence.IsKIncoherentSum {n : ℕ} (k : ℕ)
    (X : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ∃ (m : ℕ) (v : Fin m → Fin n → ℂ), (∀ j, JMPPAbsoluteTwoIncoherence.IsKSparse k (v j)) ∧
    X = ∑ j, vecMulVec (v j) (star (v j))

/-- A density matrix all of whose unitary conjugates are `k`-incoherent. -/
def JMPPAbsoluteTwoIncoherence.IsAbsolutelyKIncoherent {n : ℕ} (k : ℕ)
    (ρ : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  (ρ.PosSemidef ∧ ρ.trace = 1) ∧
    ∀ U ∈ Matrix.unitaryGroup (Fin n) ℂ,
      JMPPAbsoluteTwoIncoherence.IsKIncoherentSum k (U * ρ * star U)

/-- Necessity of the purity bound from Theorem 7 in every dimension at least four. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n → ∀ ρ : Matrix (Fin n) (Fin n) ℂ,
    JMPPAbsoluteTwoIncoherence.IsAbsolutelyKIncoherent 2 ρ →
      (ρ * ρ).trace.re ≤ 1 / ((n : ℝ) - 1)
