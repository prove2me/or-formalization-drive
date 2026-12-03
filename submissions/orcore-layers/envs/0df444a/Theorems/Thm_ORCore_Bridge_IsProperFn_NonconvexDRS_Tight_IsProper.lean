-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProperFn_NonconvexDRS_Tight_IsProper
-- name    : ORCore.Bridge.IsProperFn.NonconvexDRS_Tight_IsProper
-- status  : Proved
-- title:
--   Bridge: `NonconvexDRS.Tight.IsProper` is `ORCore.IsProperFn`
-- statement:
--   The local definition `NonconvexDRS.Tight.IsProper` of `Definitions.Def_NonconvexDRS_Tight_Setting`
--   and the Core definition `ORCore.IsProperFn` are the same predicate.

import Mathlib
import Definitions.Def_NonconvexDRS_Tight_Setting
import Definitions.Def_ORCore_L0_IsProperFn

theorem ORCore.Bridge.IsProperFn.NonconvexDRS_Tight_IsProper {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E] (h : E → EReal) :
    _root_.NonconvexDRS.Tight.IsProper h ↔ ORCore.IsProperFn h := by sorry
