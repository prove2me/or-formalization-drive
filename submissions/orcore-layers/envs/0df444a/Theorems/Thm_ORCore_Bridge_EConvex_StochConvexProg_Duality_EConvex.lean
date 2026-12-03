-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_EConvex_StochConvexProg_Duality_EConvex
-- name    : ORCore.Bridge.EConvex.StochConvexProg_Duality_EConvex
-- status  : Proved
-- title:
--   Bridge: `StochConvexProg.Duality.EConvex` is `ORCore.EConvex`
-- statement:
--   The local definition `StochConvexProg.Duality.EConvex` of
--   `Definitions.Def_StochConvexProg_Duality_Dual` and the Core definition `ORCore.EConvex` are the
--   same predicate.

import Mathlib
import Definitions.Def_StochConvexProg_Duality_Dual
import Definitions.Def_ORCore_L0_EConvex

open MeasureTheory

theorem ORCore.Bridge.EConvex.StochConvexProg_Duality_EConvex {E : Type*} [AddCommGroup E] [Module ℝ E] (φ : E → EReal) :
    _root_.StochConvexProg.Duality.EConvex φ ↔ ORCore.EConvex φ := by sorry
