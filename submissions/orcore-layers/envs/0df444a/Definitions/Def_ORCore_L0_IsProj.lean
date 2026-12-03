-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsProj
-- name    : ORCore_L0_IsProj
-- status  : Definition
-- title:
--   IsProj: the shared form of 3 local definitions (3 files, 11 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 3 definitions of the base
--   snapshot, written in 3 definition files under names such as `IsProj`, `IsMetricProjection`. Text
--   taken from `RandomGradFree.Nonsmooth.IsMetricProjection` in
--   `Definitions.Def_RandomGradFree_Nonsmooth_IsMetricProjection`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 3 local definitions (`IsProj`, `IsMetricProjection`). -/
def IsProj {E : Type*} [NormedAddCommGroup E] (Q : Set E) (y z : E) : Prop :=
  z ∈ Q ∧ ∀ w ∈ Q, ‖y - z‖ ≤ ‖y - w‖

end

end ORCore
