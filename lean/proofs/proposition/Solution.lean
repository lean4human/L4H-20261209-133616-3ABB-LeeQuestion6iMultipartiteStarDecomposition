-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.StarDecompositions.LeeThreshold

open D5.S3.Combinatorics.Graph.StarDecompositions

theorem wishpool_solution : wishpool_target_prop := by
  intro V _ G _ k hk hMultipartite hDegreeSum
  classical
  have hDecomposition : Nonempty (StarDecomposition G k) :=
    @leeQuestion6i V _ G _ k hk hMultipartite hDegreeSum
  obtain ⟨orientation, hScores⟩ :=
    (starDecomposition_iff_orientation (G := G) k).mp hDecomposition
  refine ⟨orientation.Arc, ?_, ?_, ?_⟩
  · intro v w hArc
    exact hArc.choose
  · intro v w hAdj
    exact orientation.arc_xor hAdj
  · intro v
    have hCard : orientation.outdegree v = Nat.card {w : V // orientation.Arc v w} := by
      rw [orientation.outdegree_eq_card_arcs, ← Fintype.card_subtype, ← Nat.card_eq_fintype_card]
    obtain ⟨a, b, hScore⟩ := hScores v
    refine ⟨a, b, ?_⟩
    rw [← hCard]
    simpa only [Nat.mul_comm, Nat.add_comm, eq_comm] using hScore
