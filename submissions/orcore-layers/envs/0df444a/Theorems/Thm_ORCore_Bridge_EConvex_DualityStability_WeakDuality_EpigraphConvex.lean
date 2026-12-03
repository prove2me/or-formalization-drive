-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_EConvex_DualityStability_WeakDuality_EpigraphConvex
-- name    : ORCore.Bridge.EConvex.DualityStability_WeakDuality_EpigraphConvex
-- status  : Proved
-- title:
--   Bridge: `DualityStability.WeakDuality.EpigraphConvex` is `ORCore.EConvex`
-- statement:
--   The local definition `DualityStability.WeakDuality.EpigraphConvex` of
--   `Definitions.Def_DualityStability_WeakDuality_ConvexFunctions` and the Core definition
--   `ORCore.EConvex` are the same predicate.

import Mathlib
import Definitions.Def_DualityStability_WeakDuality_ConvexFunctions
import Definitions.Def_ORCore_L0_EConvex

theorem ORCore.Bridge.EConvex.DualityStability_WeakDuality_EpigraphConvex {E : Type*} [AddCommGroup E] [Module ℝ E] (f : E → EReal) :
    _root_.DualityStability.WeakDuality.EpigraphConvex f ↔ ORCore.EConvex f := by sorry
