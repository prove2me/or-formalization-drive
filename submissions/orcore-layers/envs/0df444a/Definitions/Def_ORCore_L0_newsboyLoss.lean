-- Graph-refinement submission | Definitions.Def_ORCore_L0_newsboyLoss
-- name    : ORCore_L0_newsboyLoss
-- status  : Definition
-- title:
--   newsboyLoss: the shared form of 2 local definitions (2 files, 8 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `stageCost`, `newsboyLoss`. Text taken
--   from `InventoryControl.newsboyLoss` in `Definitions.Def_InventoryControl_newsboy`.

import Mathlib

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`stageCost`, `newsboyLoss`). -/
def newsboyLoss (co cu S x : ℝ) : ℝ := co * max (S - x) 0 + cu * max (x - S) 0

end

end ORCore
