-- Graph-refinement submission | Definitions.Def_ORCore_L0_indicatorVec
-- name    : ORCore_L0_indicatorVec
-- status  : Definition
-- title:
--   indicatorVec: the shared form of 21 local definitions (21 files, 23 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 21 definitions of the base
--   snapshot, written in 21 definition files under names such as `incidenceVector`, `indicator`,
--   `indicatorVec`, `IncidenceVec`. Text taken from `ChvatalPolytopes.Perfect.incidenceVector` in
--   `Definitions.Def_ChvatalPolytopes_Perfect_StablePolytope`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 21 local definitions (`incidenceVector`, `indicator`, `indicatorVec`, `IncidenceVec`). -/
def indicatorVec {V : Type*} [DecidableEq V] (s : Finset V) : V → ℝ :=
  fun u => if u ∈ s then 1 else 0

end

end ORCore
