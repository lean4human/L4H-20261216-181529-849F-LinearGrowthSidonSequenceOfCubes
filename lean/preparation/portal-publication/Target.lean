import Mathlib

/-- Erdős's question about an infinite sequence of cubes with linearly bounded bases. -/
def wishpool_target_prop : Prop :=
  ∃ (C : ℝ) (a : ℕ+ → ℕ+),
    0 < C ∧ StrictMono a ∧
      (∀ i : ℕ+, ((a i : ℕ) : ℝ) < C * ((i : ℕ) : ℝ)) ∧
      (∀ i j k l : ℕ+, i ≤ j → k ≤ l →
        (a i : ℕ) ^ 3 + (a j : ℕ) ^ 3 = (a k : ℕ) ^ 3 + (a l : ℕ) ^ 3 →
        i = k ∧ j = l)
