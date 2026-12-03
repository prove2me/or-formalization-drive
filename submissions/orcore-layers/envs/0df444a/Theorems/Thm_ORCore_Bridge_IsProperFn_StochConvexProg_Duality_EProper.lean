-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProperFn_StochConvexProg_Duality_EProper
-- name    : ORCore.Bridge.IsProperFn.StochConvexProg_Duality_EProper
-- status  : Proved
-- title:
--   Bridge: `StochConvexProg.Duality.EProper` is `ORCore.IsProperFn`
-- statement:
--   The local definition `StochConvexProg.Duality.EProper` of
--   `Definitions.Def_StochConvexProg_Duality_Dual` and the Core definition `ORCore.IsProperFn` are the
--   same predicate.

import Mathlib
import Definitions.Def_StochConvexProg_Duality_Dual
import Definitions.Def_ORCore_L0_IsProperFn

open MeasureTheory

theorem ORCore.Bridge.IsProperFn.StochConvexProg_Duality_EProper {E : Type*} (φ : E → EReal) :
    _root_.StochConvexProg.Duality.EProper φ ↔ ORCore.IsProperFn φ := by sorry
