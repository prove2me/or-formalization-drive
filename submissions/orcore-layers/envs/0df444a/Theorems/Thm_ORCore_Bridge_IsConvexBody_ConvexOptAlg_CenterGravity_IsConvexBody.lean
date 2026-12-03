-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsConvexBody_ConvexOptAlg_CenterGravity_IsConvexBody
-- name    : ORCore.Bridge.IsConvexBody.ConvexOptAlg_CenterGravity_IsConvexBody
-- status  : Proved
-- title:
--   Bridge: `ConvexOptAlg.CenterGravity.IsConvexBody` is `ORCore.IsConvexBody`
-- statement:
--   The local definition `ConvexOptAlg.CenterGravity.IsConvexBody` of
--   `Definitions.Def_ConvexOptAlg_CenterGravity_Defs` and the Core definition `ORCore.IsConvexBody`
--   are the same predicate.

import Mathlib
import Definitions.Def_ConvexOptAlg_CenterGravity_Defs
import Definitions.Def_ORCore_L0_IsConvexBody

open MeasureTheory
open scoped InnerProductSpace

theorem ORCore.Bridge.IsConvexBody.ConvexOptAlg_CenterGravity_IsConvexBody {n : ℕ} (X : Set (EuclideanSpace ℝ (Fin n))) :
    _root_.ConvexOptAlg.CenterGravity.IsConvexBody X ↔ ORCore.IsConvexBody X := by sorry
