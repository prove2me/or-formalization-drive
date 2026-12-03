-- Graph-refinement submission | Definitions.Def_ORCore_Entropy
-- name    : ORCore_Entropy
-- status  : Definition
-- title:
--   Shannon entropy and Kullback-Leibler divergence on a finite set
-- statement:
--   For weight functions $p, q$ on a finite set: $H(p) = -\sum_i p_i \log p_i$ and $D(p \,\|\, q) =
--   \sum_i p_i \log(p_i / q_i)$, with the Lean conventions $\log 0 = 0$ and $x / 0 = 0$.

import Mathlib

namespace ORCore

variable {ι : Type*} [Fintype ι]

/-- Shannon entropy `-∑ i, p i * log (p i)`. -/
noncomputable def entropy (p : ι → ℝ) : ℝ := ∑ i, Real.negMulLog (p i)

/-- Kullback-Leibler divergence `∑ i, p i * log (p i / q i)`. -/
noncomputable def klDivFin (p q : ι → ℝ) : ℝ := ∑ i, p i * Real.log (p i / q i)

end ORCore
