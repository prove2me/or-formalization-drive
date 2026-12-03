-- Prove2me | solution 1 for ORCore.Bridge.IsListing.MooreLateJobs_Shared_IsSchedule

import Mathlib
import Definitions.Def_MooreLateJobs_Shared_completionTime
import Definitions.Def_ORCore_L0_IsListing

theorem solution {ι : Type*} (J : Finset ι) (l : List ι) :
    _root_.MooreLateJobs.Shared.IsSchedule J l ↔ ORCore.IsListing J l :=
  Iff.rfl
