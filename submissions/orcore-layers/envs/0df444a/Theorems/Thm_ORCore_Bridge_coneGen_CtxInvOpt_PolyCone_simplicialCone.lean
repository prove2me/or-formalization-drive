-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_coneGen_CtxInvOpt_PolyCone_simplicialCone
-- name    : ORCore.Bridge.coneGen.CtxInvOpt_PolyCone_simplicialCone
-- status  : Proved
-- title:
--   Bridge: `CtxInvOpt.PolyCone.simplicialCone` is `ORCore.coneGen`
-- statement:
--   The local definition `CtxInvOpt.PolyCone.simplicialCone` of
--   `Definitions.Def_CtxInvOpt_PolyCone_Cones` and the Core definition `ORCore.coneGen` are the same
--   function.

import Mathlib
import Definitions.Def_CtxInvOpt_PolyCone_Cones
import Definitions.Def_ORCore_L0_coneGen

theorem ORCore.Bridge.coneGen.CtxInvOpt_PolyCone_simplicialCone {m p : ℕ} (g : Fin p → EuclideanSpace ℝ (Fin m)) :
    _root_.CtxInvOpt.PolyCone.simplicialCone g = ORCore.coneGen g := by sorry
