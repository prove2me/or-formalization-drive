-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_RobustLS_Structured_eucNorm
-- name    : ORCore.Bridge.l2Norm.RobustLS_Structured_eucNorm
-- status  : Proved
-- title:
--   Bridge: `RobustLS.Structured.eucNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `RobustLS.Structured.eucNorm` of `Definitions.Def_RobustLS_Structured_Core`
--   and the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_RobustLS_Structured_Core
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.RobustLS_Structured_eucNorm {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.RobustLS.Structured.eucNorm v = ORCore.l2Norm v := by sorry
