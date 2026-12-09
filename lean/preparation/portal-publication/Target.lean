import Mathlib

open Filter
open scoped BigOperators Topology

/-- The product of the distinct prime factors of `n`. -/
def zelinskyRadical (n : ℕ) : ℕ :=
  ∏ p ∈ n.primeFactors, p

/-- Zelinsky's set B, restricted to n ≥ 2. -/
def zelinskyRadicalComponentSet : Set ℕ :=
  {n | 2 ≤ n ∧ ∀ p ∈ n.primeFactors,
    (p : ℝ) ^ (n.factorization p + 1) < 2 * zelinskyRadical n}

/-- The inclusive count B(X). -/
noncomputable def zelinskyRadicalComponentCount (X : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 X).filter (fun n => n ∈ zelinskyRadicalComponentSet)).card

/-- The leading-term asymptotic asked for in §3 of arXiv:2005.12115v5. -/
def wishpool_target_prop : Prop :=
  Tendsto (fun X : ℕ => (zelinskyRadicalComponentCount X : ℝ) / X)
    atTop (𝓝 (1 - Real.log 2))
