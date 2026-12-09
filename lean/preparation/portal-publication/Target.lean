import Mathlib

universe u

/-- Lee's Question 6(i), with star decomposition expressed by the orientation
criterion in Lemma 3.1 of arXiv:2611.24973v1. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type u) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] (k : ℕ),
    4 ≤ k →
    G.IsCompleteMultipartite →
    (∀ u v, G.Adj u v → k * k ≤ G.degree u + G.degree v) →
    ∃ arc : V → V → Prop,
      (∀ u v, arc u v → G.Adj u v) ∧
      (∀ u v, G.Adj u v → (arc u v ↔ ¬ arc v u)) ∧
      (∀ v, ∃ a b : ℕ, Nat.card {w : V // arc v w} = k * a + (k + 1) * b)
