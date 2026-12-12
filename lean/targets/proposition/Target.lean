import Mathlib

def wishpool_target_prop : Prop :=
  let upperExists : ∀ q : ℕ, ∃ s : ℕ, 2 * q ≤ s * (s + 1) := by
    intro q
    refine ⟨2 * q, ?_⟩
    nlinarith
  let f (q : ℕ) : ℕ := Nat.find (upperExists q)
  let isArray (A : ℕ → ℕ → ℕ) : Prop :=
    (∀ q : ℕ, A 0 q = 1) ∧
    (∀ n : ℕ, 1 ≤ n → A n 0 = 0) ∧
    (∀ n q : ℕ, 1 ≤ n → 1 ≤ q →
      A n q = A n (q - f q) + (n + f q - 1) * A (n - 1) q)
  (∃ A : ℕ → ℕ → ℕ, isArray A) ∧
    ∀ A : ℕ → ℕ → ℕ, isArray A → ∀ n k : ℕ, 1 ≤ n →
      A n k = Finset.sum (Finset.Icc 1 k) (fun j => A (n - 1) (j + f j))
