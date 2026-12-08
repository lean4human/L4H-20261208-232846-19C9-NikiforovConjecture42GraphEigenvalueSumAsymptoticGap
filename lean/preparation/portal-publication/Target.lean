import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix

open Filter
open scoped BigOperators Topology

/-- The sum of the first `k` adjacency eigenvalues in decreasing algebraic order.
For `n < k`, the sum uses all `n` eigenvalues. -/
noncomputable def nikiforovGraphTopEigenvalueSum (k : ℕ) {n : ℕ}
    (G : SimpleGraph (Fin n)) : ℝ := by
  letI : DecidableRel G.Adj := Classical.decRel _
  let hA : (G.adjMatrix ℝ).IsHermitian :=
    Matrix.isHermitian_iff_isSymm.mpr (G.isSymm_adjMatrix (α := ℝ))
  exact ∑ i ∈ Finset.univ.filter (fun i : Fin (Fintype.card (Fin n)) => i.val < k),
    hA.eigenvalues₀ i

/-- The maximum over all simple graphs of order `n`. -/
noncomputable def nikiforovTau (k n : ℕ) : ℝ :=
  Finset.sup' Finset.univ Finset.univ_nonempty
    (fun G : SimpleGraph (Fin n) => nikiforovGraphTopEigenvalueSum k G)

/-- Nikiforov's Conjecture 4.2 in `Extrema of graph eigenvalues`. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∃ (L ε : ℝ),
    Tendsto (fun n : ℕ => nikiforovTau k n / (n : ℝ)) atTop (𝓝 L) ∧
    0 < ε ∧ L < (1 + Real.sqrt (k : ℝ) - ε) / 2
