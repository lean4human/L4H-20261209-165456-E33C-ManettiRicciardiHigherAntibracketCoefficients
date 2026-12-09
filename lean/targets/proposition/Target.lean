import Mathlib

open Polynomial Finset

/-- `Φ^{m,i}`: the linear endomorphism of `ℚ[x]` sending `x^i` to `x^{m-i}/(m-i)!` and every
other monomial to `0`. -/
noncomputable def manettiRicciardiPhi (m i : ℕ) : ℚ[X] →ₗ[ℚ] ℚ[X] :=
  (lcoeff ℚ i).smulRight ((1 / ((m - i).factorial : ℚ)) • (X : ℚ[X]) ^ (m - i))

/-- The higher Koszul bracket `Φ^m = ∑_{i=1}^m (-1)^{m-i} Φ^{m,i}`. -/
noncomputable def manettiRicciardiKoszul (m : ℕ) : ℚ[X] →ₗ[ℚ] ℚ[X] :=
  ∑ i ∈ Icc 1 m, ((-1 : ℚ) ^ (m - i)) • manettiRicciardiPhi m i

/-- `ρ_k(Ψ) = (x^k/k! − x^{k+1}∂/(k+1)!) ∘ Ψ − Ψ ∘ (x ∂^{k+1}/(k+1)!)`. -/
noncomputable def manettiRicciardiRho (k : ℕ) (Ψ : ℚ[X] →ₗ[ℚ] ℚ[X]) : ℚ[X] →ₗ[ℚ] ℚ[X] :=
  ((1 / (k.factorial : ℚ)) • LinearMap.mulLeft ℚ ((X : ℚ[X]) ^ k) -
      (1 / ((k + 1).factorial : ℚ)) •
        (LinearMap.mulLeft ℚ ((X : ℚ[X]) ^ (k + 1)) ∘ₗ derivative)) ∘ₗ Ψ -
    Ψ ∘ₗ ((1 / ((k + 1).factorial : ℚ)) •
      (LinearMap.mulLeft ℚ (X : ℚ[X]) ∘ₗ derivative ^ (k + 1)))

/-- The coefficient conjectured by Manetti and Ricciardi (arXiv:1509.09032, Conjecture 2.4). -/
def manettiRicciardiFormula (n i : ℕ) : ℚ :=
  (-1) ^ n * (∏ j ∈ Icc 2 i, (((n : ℚ) * ((n : ℚ) - 1) - ((j : ℚ) - 1) * ((j : ℚ) - 2)) / 2)) /
    ∑ h ∈ Icc 2 n, (h : ℚ) *
      (∏ j ∈ Icc 2 h, (((n : ℚ) * ((n : ℚ) - 1) - ((j : ℚ) - 1) * ((j : ℚ) - 2)) / 2)) *
      ∏ j ∈ Icc h (n - 1), ((1 - (j : ℚ)) * ((j : ℚ) + 2)) / 2

/-- Manetti–Ricciardi Conjecture 2.4 for the coefficients of Theorem 6.4.
Theorem 2.3 identifies these coefficients with the universal antibracket coefficients. -/
def wishpool_target_prop : Prop :=
  (∀ n ≥ 2, ∀ c : ℕ → ℚ,
      manettiRicciardiKoszul (n + 1) = ∑ i ∈ Icc 1 n, c i • (manettiRicciardiRho 1)^[n - i] (manettiRicciardiRho i (manettiRicciardiKoszul 1)) ↔
        ∀ i ∈ Icc 1 n, c i = manettiRicciardiFormula n i) ∧
    ∀ n ≥ 1, ∀ c : ℕ → ℚ,
      manettiRicciardiKoszul (n + 1) = ∑ i ∈ Icc 1 n, c i • (manettiRicciardiRho 1)^[n - i] (manettiRicciardiRho i (manettiRicciardiKoszul 1)) →
        ∀ i ∈ Icc 1 n, 0 < (-1) ^ n * c i
