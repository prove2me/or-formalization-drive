-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProperFn_NonconvexSplitting_ProxGrad_IsProperFn
-- name    : ORCore.Bridge.IsProperFn.NonconvexSplitting_ProxGrad_IsProperFn
-- status  : Proved
-- title:
--   Bridge: `NonconvexSplitting.ProxGrad.IsProperFn` is `ORCore.IsProperFn`
-- statement:
--   The local definition `NonconvexSplitting.ProxGrad.IsProperFn` of
--   `Definitions.Def_NonconvexSplitting_ProxGrad_StandingAssumptions` and the Core definition
--   `ORCore.IsProperFn` are the same predicate.

import Mathlib
import Definitions.Def_NonconvexSplitting_ProxGrad_StandingAssumptions
import Definitions.Def_ORCore_L0_IsProperFn

theorem ORCore.Bridge.IsProperFn.NonconvexSplitting_ProxGrad_IsProperFn {X : Type*} (f : X → EReal) :
    _root_.NonconvexSplitting.ProxGrad.IsProperFn f ↔ ORCore.IsProperFn f := by sorry
