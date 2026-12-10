import Mathlib

/-- Gronwall's function on the natural numbers used in the GA1 test. -/
noncomputable def cnsGa1Gronwall (n : ℕ) : ℝ :=
  (ArithmeticFunction.sigma 1 n : ℝ) / (n * Real.log (Real.log n))

/-- Removing any prime divisor does not increase Gronwall's function. -/
def cnsIsGa1 (N : ℕ) : Prop :=
  ¬ N.Prime ∧ 1 < N ∧
    ∀ p ∈ N.primeFactors, cnsGa1Gronwall (N / p) ≤ cnsGa1Gronwall N

/-- Proper GA1 numbers have at least three prime factors with multiplicity. -/
def cnsIsProperGa1 (N : ℕ) : Prop :=
  cnsIsGa1 N ∧ 3 ≤ N.primeFactorsList.length

/-- The count of proper GA1 numbers at most the real cutoff. -/
noncomputable def cnsProperGa1Count (x : ℝ) : ℕ := by
  classical
  exact ((Finset.range (⌊x⌋₊ + 1)).filter cnsIsProperGa1).card

def wishpool_target_prop : Prop :=
  ∃ a > 0, ∃ C > 0, ∃ x₀ : ℝ, ∀ x ≥ x₀,
    Real.log (1 + (cnsProperGa1Count x : ℝ)) ≤
      C * (Real.log x / Real.log (Real.log x)) *
        Real.exp (-a * (Real.log (Real.log x)) ^ ((1 : ℝ) / 10))
