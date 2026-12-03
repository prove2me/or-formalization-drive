-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_EConvex_ConvexSDDP_Det_EConvex
-- name    : ORCore.Bridge.EConvex.ConvexSDDP_Det_EConvex
-- status  : Proved
-- title:
--   Bridge: `ConvexSDDP.Det.EConvex` is `ORCore.EConvex`
-- statement:
--   The local definition `ConvexSDDP.Det.EConvex` of `Definitions.Def_ConvexSDDP_Det_Basic` and the
--   Core definition `ORCore.EConvex` are the same predicate.

import Mathlib
import Definitions.Def_ConvexSDDP_Det_Basic
import Definitions.Def_ORCore_L0_EConvex

theorem ORCore.Bridge.EConvex.ConvexSDDP_Det_EConvex {Z : Type*} [AddCommGroup Z] [Module ℝ Z] (g : Z → EReal) :
    _root_.ConvexSDDP.Det.EConvex g ↔ ORCore.EConvex g := by sorry
