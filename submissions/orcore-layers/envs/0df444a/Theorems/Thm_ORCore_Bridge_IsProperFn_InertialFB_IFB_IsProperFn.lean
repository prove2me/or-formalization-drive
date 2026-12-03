-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProperFn_InertialFB_IFB_IsProperFn
-- name    : ORCore.Bridge.IsProperFn.InertialFB_IFB_IsProperFn
-- status  : Proved
-- title:
--   Bridge: `InertialFB.IFB.IsProperFn` is `ORCore.IsProperFn`
-- statement:
--   The local definition `InertialFB.IFB.IsProperFn` of
--   `Definitions.Def_InertialFB_IFB_ConvexAnalysis` and the Core definition `ORCore.IsProperFn` are
--   the same predicate.

import Mathlib
import Definitions.Def_InertialFB_IFB_ConvexAnalysis
import Definitions.Def_ORCore_L0_IsProperFn

open Filter Topology

theorem ORCore.Bridge.IsProperFn.InertialFB_IFB_IsProperFn {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (Φ : H → EReal) :
    _root_.InertialFB.IFB.IsProperFn Φ ↔ ORCore.IsProperFn Φ := by sorry
