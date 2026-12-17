import Mathlib

open scoped ArithmeticFunction.sigma

/-- Erdős's conjecture on infinitely many primitive solutions of the equal-abundancy equation. -/
def wishpool_target_prop : Prop :=
  Set.Infinite
    {pair : ℕ × ℕ |
      0 < pair.1 ∧
      pair.1 < pair.2 ∧
      σ 1 pair.1 * pair.2 = σ 1 pair.2 * pair.1 ∧
      ∀ p : ℕ, Nat.Prime p → p ∣ pair.1 → p ∣ pair.2 →
        Nat.factorization pair.1 p ≠ Nat.factorization pair.2 p}
