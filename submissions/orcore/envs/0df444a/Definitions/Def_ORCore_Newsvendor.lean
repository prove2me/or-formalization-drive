-- Graph-refinement submission | Definitions.Def_ORCore_Newsvendor
-- name    : ORCore_Newsvendor
-- status  : Definition
-- title:
--   Expected newsvendor cost and critical fractile for a general demand distribution
-- statement:
--   With overage cost $c_o$, underage cost $c_u$ and demand law $\mu$, the expected cost of ordering
--   $S$ is $\int (c_o (S-x)^+ + c_u (x-S)^+)\, d\mu(x)$; the critical fractile is $c_u/(c_o + c_u)$
--   and the newsvendor quantity is the smallest $S$ with $F(S) \ge c_u/(c_o+c_u)$. The realized cost
--   is `InventoryControl.newsboyLoss`, the newsvendor definition most works already use; this file
--   removes its restriction to normal demand.

import Mathlib
import Definitions.Def_InventoryControl_newsboy

open MeasureTheory ProbabilityTheory

namespace ORCore.Newsvendor

/-- Expected newsvendor cost of the order quantity `S` under the demand law `μ`. -/
noncomputable def expCost (co cu : ℝ) (μ : Measure ℝ) (S : ℝ) : ℝ :=
  ∫ x, InventoryControl.newsboyLoss co cu S x ∂μ

/-- The critical fractile `cu / (co + cu)`. -/
noncomputable def criticalFractile (co cu : ℝ) : ℝ := cu / (co + cu)

/-- The newsvendor quantity: the smallest `S` whose service level reaches the critical fractile. -/
noncomputable def quantity (co cu : ℝ) (μ : Measure ℝ) : ℝ :=
  sInf {S : ℝ | criticalFractile co cu ≤ cdf μ S}

end ORCore.Newsvendor
