-- Graph-refinement submission | Definitions.Def_ORCore_L0_total
-- name    : ORCore_L0_total
-- status  : Definition
-- title:
--   total: the shared form of 23 local definitions (22 files, 16 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 23 definitions of the base
--   snapshot, written in 22 definition files under names such as `totalDemand`, `total`, `objective`,
--   `primalValue`. Text taken from `OAI.BinPackingGap.FractionalCover.objective` in
--   `Definitions.Def_BinPackingGap`.

import Mathlib

open scoped BigOperators
open Set

namespace ORCore

noncomputable section

/-- Shared form of 23 local definitions (`totalDemand`, `total`, `objective`, `primalValue`). -/
def total {C : Type*} [Fintype C] (w : C → ℝ) : ℝ := ∑ c, w c

end

end ORCore
