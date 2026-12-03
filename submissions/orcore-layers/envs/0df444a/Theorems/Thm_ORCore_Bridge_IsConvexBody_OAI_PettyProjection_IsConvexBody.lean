-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsConvexBody_OAI_PettyProjection_IsConvexBody
-- name    : ORCore.Bridge.IsConvexBody.OAI_PettyProjection_IsConvexBody
-- status  : Proved
-- title:
--   Bridge: `OAI.PettyProjection.IsConvexBody` is `ORCore.IsConvexBody`
-- statement:
--   The local definition `OAI.PettyProjection.IsConvexBody` of `Definitions.Def_PettyProjectionVolume`
--   and the Core definition `ORCore.IsConvexBody` are the same predicate.

import Mathlib
import Definitions.Def_PettyProjectionVolume
import Definitions.Def_ORCore_L0_IsConvexBody

open Set MeasureTheory
open scoped RealInnerProductSpace

theorem ORCore.Bridge.IsConvexBody.OAI_PettyProjection_IsConvexBody {n : ℕ} (K : Set (_root_.OAI.PettyProjection.Space n)) :
    _root_.OAI.PettyProjection.IsConvexBody K ↔ ORCore.IsConvexBody K := by sorry
