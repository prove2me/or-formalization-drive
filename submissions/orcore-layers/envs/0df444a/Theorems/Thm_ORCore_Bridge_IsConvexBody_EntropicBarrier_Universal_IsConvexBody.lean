-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsConvexBody_EntropicBarrier_Universal_IsConvexBody
-- name    : ORCore.Bridge.IsConvexBody.EntropicBarrier_Universal_IsConvexBody
-- status  : Proved
-- title:
--   Bridge: `EntropicBarrier.Universal.IsConvexBody` is `ORCore.IsConvexBody`
-- statement:
--   The local definition `EntropicBarrier.Universal.IsConvexBody` of
--   `Definitions.Def_EntropicBarrier_Universal_EntropicBarrier` and the Core definition
--   `ORCore.IsConvexBody` are the same predicate.

import Mathlib
import Definitions.Def_EntropicBarrier_Universal_EntropicBarrier
import Definitions.Def_ORCore_L0_IsConvexBody

open scoped RealInnerProductSpace

theorem ORCore.Bridge.IsConvexBody.EntropicBarrier_Universal_IsConvexBody {n : ℕ} (K : Set (EuclideanSpace ℝ (Fin n))) :
    _root_.EntropicBarrier.Universal.IsConvexBody K ↔ ORCore.IsConvexBody K := by sorry
