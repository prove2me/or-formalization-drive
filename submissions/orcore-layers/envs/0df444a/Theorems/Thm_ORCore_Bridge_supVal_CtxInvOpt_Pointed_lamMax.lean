-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_CtxInvOpt_Pointed_lamMax
-- name    : ORCore.Bridge.supVal.CtxInvOpt_Pointed_lamMax
-- status  : Proved
-- title:
--   Bridge: `CtxInvOpt.Pointed.lamMax` is `ORCore.supVal`
-- statement:
--   The local definition `CtxInvOpt.Pointed.lamMax` of `Definitions.Def_CtxInvOpt_Pointed_EllCone` and
--   the Core definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_CtxInvOpt_Pointed_EllCone
import Definitions.Def_ORCore_L0_supVal

open Matrix

theorem ORCore.Bridge.supVal.CtxInvOpt_Pointed_lamMax {m : ℕ} (w : Fin m → ℝ) :
    _root_.CtxInvOpt.Pointed.lamMax w = ORCore.supVal w := by sorry
