-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsProperFn
-- name    : ORCore_L0_IsProperFn
-- status  : Definition
-- title:
--   IsProperFn: the shared form of 9 local definitions (9 files, 20 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 9 definitions of the base
--   snapshot, written in 9 definition files under names such as `IsProperFn`, `EProper`, `IsProper`,
--   `IsProperConvex`. Text taken from `NonconvexSplitting.Shared.IsProperFn` in
--   `Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 9 local definitions (`IsProperFn`, `EProper`, `IsProper`, `IsProperConvex`). -/
def IsProperFn {X : Type*} (f : X → EReal) : Prop :=
  (∀ y, f y ≠ ⊥) ∧ ∃ y, f y ≠ ⊤

end

end ORCore
