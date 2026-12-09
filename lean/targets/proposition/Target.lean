import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.PowerSeries.Basic

open PowerSeries

/-- The coefficient of the linear term in the quadratic equation for the q-metallic series. -/
noncomputable def HanPedonMetallicHankelUnbounded.linearCoeff (n : ℕ) : PowerSeries ℤ :=
  (1 + X ^ n) * (1 - X) - X * ∑ i ∈ Finset.range n, X ^ i

/-- The normalized integral q-metallic series for parameter n. -/
def HanPedonMetallicHankelUnbounded.IsMetallic (n : ℕ) (Φ : PowerSeries ℤ) : Prop :=
  constantCoeff Φ = 1 ∧ X * Φ ^ 2 + HanPedonMetallicHankelUnbounded.linearCoeff n * Φ = 1

/-- The size-j Hankel determinant at shift ℓ, including the empty determinant. -/
noncomputable def HanPedonMetallicHankelUnbounded.shiftedHankel (Φ : PowerSeries ℤ) (ℓ j : ℕ) : ℤ :=
  (Matrix.of fun a b : Fin j => PowerSeries.coeff (ℓ + a + b) Φ).det

open HanPedonMetallicHankelUnbounded

/-- Han and Pedon, Conjecture E(2). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → (∃ Φ : PowerSeries ℤ, IsMetallic n Φ) ∧
    ∀ Φ : PowerSeries ℤ, IsMetallic n Φ → ∀ ℓ : ℕ, n + 3 ≤ ℓ → ∀ M : ℕ,
      ∃ j : ℕ, M < (shiftedHankel Φ ℓ j).natAbs
