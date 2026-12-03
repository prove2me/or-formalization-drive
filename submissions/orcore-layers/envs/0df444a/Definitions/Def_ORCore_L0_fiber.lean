-- Graph-refinement submission | Definitions.Def_ORCore_L0_fiber
-- name    : ORCore_L0_fiber
-- status  : Definition
-- title:
--   fiber: the shared form of 14 local definitions (14 files, 10 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 14 definitions of the base
--   snapshot, written in 14 definition files under names such as `bundle`, `nbhd`, `taskSet`,
--   `colorSet`. Text taken from `TwoDegenerateGraphs.classificationGroup` in
--   `Definitions.Def_CompactnessAndDegeneracy`.

import Mathlib

open Filter Finset SimpleGraph
open scoped Topology

namespace ORCore

noncomputable section

/-- Shared form of 14 local definitions (`bundle`, `nbhd`, `taskSet`, `colorSet`). -/
def fiber {ι γ : Type*} [Fintype ι] [DecidableEq γ] (classify : ι → γ) (group : γ) : Finset ι :=
  Finset.univ.filter (fun index => classify index = group)

end

end ORCore
