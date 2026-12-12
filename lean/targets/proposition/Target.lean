import Mathlib

def wishpool_target_prop : Prop := (
∀ f : Polynomial ℤ,
  0 < f.natDegree →
  Irreducible f →
  0 < f.leadingCoeff →
  (∀ p : ℕ, Nat.Prime p → ∃ m : ℕ, 0 < m ∧ ¬ ((p : ℤ) ∣ f.eval (m : ℤ))) →
  Set.Infinite {n : ℕ | 0 < n ∧ 0 < f.eval (n : ℤ) ∧ Nat.Prime (f.eval (n : ℤ)).natAbs}
)
