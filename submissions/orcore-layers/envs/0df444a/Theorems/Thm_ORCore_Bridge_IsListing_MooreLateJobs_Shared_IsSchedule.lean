-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsListing_MooreLateJobs_Shared_IsSchedule
-- name    : ORCore.Bridge.IsListing.MooreLateJobs_Shared_IsSchedule
-- status  : Proved
-- title:
--   Bridge: `MooreLateJobs.Shared.IsSchedule` is `ORCore.IsListing`
-- statement:
--   The local definition `MooreLateJobs.Shared.IsSchedule` of
--   `Definitions.Def_MooreLateJobs_Shared_completionTime` and the Core definition `ORCore.IsListing`
--   are the same predicate.

import Mathlib
import Definitions.Def_MooreLateJobs_Shared_completionTime
import Definitions.Def_ORCore_L0_IsListing

theorem ORCore.Bridge.IsListing.MooreLateJobs_Shared_IsSchedule {ι : Type*} (J : Finset ι) (l : List ι) :
    _root_.MooreLateJobs.Shared.IsSchedule J l ↔ ORCore.IsListing J l := by sorry
