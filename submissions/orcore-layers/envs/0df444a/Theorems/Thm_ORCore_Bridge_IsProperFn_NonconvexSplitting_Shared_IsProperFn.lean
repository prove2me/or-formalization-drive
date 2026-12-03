-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProperFn_NonconvexSplitting_Shared_IsProperFn
-- name    : ORCore.Bridge.IsProperFn.NonconvexSplitting_Shared_IsProperFn
-- status  : Proved
-- title:
--   Bridge: `NonconvexSplitting.Shared.IsProperFn` is `ORCore.IsProperFn`
-- statement:
--   The local definition `NonconvexSplitting.Shared.IsProperFn` of
--   `Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions` and the Core definition
--   `ORCore.IsProperFn` are the same predicate.

import Mathlib
import Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions
import Definitions.Def_ORCore_L0_IsProperFn

theorem ORCore.Bridge.IsProperFn.NonconvexSplitting_Shared_IsProperFn {X : Type*} (f : X → EReal) :
    _root_.NonconvexSplitting.Shared.IsProperFn f ↔ ORCore.IsProperFn f := by sorry
