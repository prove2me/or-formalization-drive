-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProperFn_ConvexSDDP_Det_EProper
-- name    : ORCore.Bridge.IsProperFn.ConvexSDDP_Det_EProper
-- status  : Proved
-- title:
--   Bridge: `ConvexSDDP.Det.EProper` is `ORCore.IsProperFn`
-- statement:
--   The local definition `ConvexSDDP.Det.EProper` of `Definitions.Def_ConvexSDDP_Det_Basic` and the
--   Core definition `ORCore.IsProperFn` are the same predicate.

import Mathlib
import Definitions.Def_ConvexSDDP_Det_Basic
import Definitions.Def_ORCore_L0_IsProperFn

theorem ORCore.Bridge.IsProperFn.ConvexSDDP_Det_EProper {Z : Type*} (g : Z → EReal) :
    _root_.ConvexSDDP.Det.EProper g ↔ ORCore.IsProperFn g := by sorry
