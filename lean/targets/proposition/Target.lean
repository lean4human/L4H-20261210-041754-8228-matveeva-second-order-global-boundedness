import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Basic

def matveevaIntegralScaling (s : ℕ → ℚ) : Prop :=
  ∃ C : ℤ, C ≠ 0 ∧ ∀ n : ℕ, 1 ≤ n →
    ∃ k : ℤ, (C : ℚ) ^ n * s n = (k : ℚ)

def matveevaPositiveComplexRadius (s : ℕ → ℚ) : Prop :=
  ∃ R : ℝ, 0 < R ∧ ∀ z : ℂ, ‖z‖ < R →
    Summable (fun n : ℕ => (s n : ℂ) * z ^ n)

def matveevaGloballyBounded (s : ℕ → ℚ) : Prop :=
  matveevaIntegralScaling s ∧ matveevaPositiveComplexRadius s

def wishpool_target_prop : Prop :=
  ∀ a1 a2 b0 b1 b2 : ℚ,
    a1 ≠ 0 → a2 ≠ 0 →
    (∀ n : ℕ, 2 ≤ n → b0 ≠ -(n : ℚ)) →
    ∀ s : ℕ → ℚ,
      (∀ n : ℕ, 2 ≤ n →
        ((n : ℚ) + b0) * s n +
          (a1 * (n : ℚ) + b1) * s (n - 1) +
          (a2 * (n : ℚ) + b2) * s (n - 2) = 0) →
      a1 * a2 * b0 + a1 * b2 - 2 * a2 * b1 ≠ 0 →
      ¬ matveevaGloballyBounded s
