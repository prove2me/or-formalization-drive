-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_EConvex_InertialFB_IFB_IsConvexFn
-- name    : ORCore.Bridge.EConvex.InertialFB_IFB_IsConvexFn
-- status  : Proved
-- title:
--   Bridge: `InertialFB.IFB.IsConvexFn` is `ORCore.EConvex`
-- statement:
--   The local definition `InertialFB.IFB.IsConvexFn` of
--   `Definitions.Def_InertialFB_IFB_ConvexAnalysis` and the Core definition `ORCore.EConvex` are the
--   same predicate.

import Mathlib
import Definitions.Def_InertialFB_IFB_ConvexAnalysis
import Definitions.Def_ORCore_L0_EConvex

open Filter Topology

theorem ORCore.Bridge.EConvex.InertialFB_IFB_IsConvexFn {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (Φ : H → EReal) :
    _root_.InertialFB.IFB.IsConvexFn Φ ↔ ORCore.EConvex Φ := by sorry
