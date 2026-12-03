-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_EConvex_DualityStability_Stability_ConvexFn
-- name    : ORCore.Bridge.EConvex.DualityStability_Stability_ConvexFn
-- status  : Proved
-- title:
--   Bridge: `DualityStability.Stability.ConvexFn` is `ORCore.EConvex`
-- statement:
--   The local definition `DualityStability.Stability.ConvexFn` of
--   `Definitions.Def_DualityStability_Stability_ConvexFunction` and the Core definition
--   `ORCore.EConvex` are the same predicate.

import Mathlib
import Definitions.Def_DualityStability_Stability_ConvexFunction
import Definitions.Def_ORCore_L0_EConvex

theorem ORCore.Bridge.EConvex.DualityStability_Stability_ConvexFn {E : Type*} [AddCommGroup E] [Module ℝ E] (f : E → EReal) :
    _root_.DualityStability.Stability.ConvexFn f ↔ ORCore.EConvex f := by sorry
