import Mathlib

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, c > 0 ∧
    ∀ (n : ℕ) (G : SimpleGraph (Fin (2 ^ n))) [DecidableRel G.Adj],
      (∀ v, (G.degree v : ℝ) > (1 - c) * (2 : ℝ) ^ n) →
        ∃ f : (Fin n → Bool) ≃ Fin (2 ^ n),
          ∀ (x y : Fin n → Bool) (i : Fin n),
            x i ≠ y i →
              (∀ j : Fin n, j ≠ i → x j = y j) →
                G.Adj (f x) (f y)
