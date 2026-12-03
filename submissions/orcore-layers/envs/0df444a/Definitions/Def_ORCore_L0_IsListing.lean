-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsListing
-- name    : ORCore_L0_IsListing
-- status  : Definition
-- title:
--   IsListing: the shared form of 4 local definitions (4 files, 10 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 4 definitions of the base
--   snapshot, written in 4 definition files under names such as `ListsJobs`, `IsOrdering`,
--   `IsSchedule`, `IsTourOn`. Text taken from `MooreLateJobs.Shared.IsSchedule` in
--   `Definitions.Def_MooreLateJobs_Shared_completionTime`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 4 local definitions (`ListsJobs`, `IsOrdering`, `IsSchedule`, `IsTourOn`). -/
def IsListing {ι : Type*} (J : Finset ι) (l : List ι) : Prop :=
  l.Nodup ∧ ∀ x, x ∈ l ↔ x ∈ J

end

end ORCore
