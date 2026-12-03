-- Graph-refinement submission | Definitions.Def_ORCore_CostCriteria
-- name    : ORCore_CostCriteria
-- status  : Definition
-- title:
--   Discounted and long-run average cost of a cost sequence
-- statement:
--   For a sequence of period costs $c_0, c_1, \dots$: the discounted cost $\sum_t \gamma^t c_t$ and
--   the long-run average cost $\limsup_T \frac1T \sum_{t<T} c_t$, the latter in the extended reals.

import Mathlib

namespace ORCore

/-- Total discounted cost `∑' t, γ ^ t * c t`. -/
noncomputable def discountedCost (γ : ℝ) (c : ℕ → ℝ) : ℝ := ∑' t, γ ^ t * c t

/-- Long-run average cost `limsup (1/T) ∑ t < T, c t`. -/
noncomputable def avgCost (c : ℕ → ℝ) : EReal :=
  Filter.limsup (fun T : ℕ => (((∑ t ∈ Finset.range T, c t) / T : ℝ) : EReal)) Filter.atTop

end ORCore
