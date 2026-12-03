-- Graph-refinement submission | Definitions.Def_ORCore_Norms
-- name    : ORCore_Norms
-- status  : Definition
-- title:
--   The l1, l2 and sup norms of a finite real vector and the Frobenius norm of a matrix
-- statement:
--   For $x \in \mathbb{R}^\iota$ with $\iota$ finite: $\|x\|_1 = \sum_i |x_i|$, $\|x\|_2 =
--   \sqrt{\sum_i x_i^2}$, $\|x\|_\infty = \sup_i |x_i|$; for a matrix $M$: $\|M\|_F = \sqrt{\sum_{i,j}
--   M_{ij}^2}$. Vectors are plain functions `ι → ℝ`, the representation most works of the collection
--   use.

import Mathlib

namespace ORCore

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- The `ℓ¹` norm `∑ i, |x i|`. -/
def l1Norm (x : ι → ℝ) : ℝ := ∑ i, |x i|

/-- The Euclidean norm `√(∑ i, (x i)²)`. -/
noncomputable def l2Norm (x : ι → ℝ) : ℝ := Real.sqrt (∑ i, x i ^ 2)

/-- The sup norm `⨆ i, |x i|` (zero on an empty index type). -/
noncomputable def supNorm (x : ι → ℝ) : ℝ := ⨆ i, |x i|

/-- The Frobenius norm `√(∑ i j, (M i j)²)`. -/
noncomputable def frobNorm (M : Matrix ι κ ℝ) : ℝ := Real.sqrt (∑ i, ∑ j, M i j ^ 2)

end ORCore
