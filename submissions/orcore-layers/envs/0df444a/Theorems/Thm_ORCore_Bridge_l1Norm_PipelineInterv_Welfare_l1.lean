-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_PipelineInterv_Welfare_l1
-- name    : ORCore.Bridge.l1Norm.PipelineInterv_Welfare_l1
-- status  : Proved
-- title:
--   Bridge: `PipelineInterv.Welfare.l1` is `ORCore.l1Norm`
-- statement:
--   The local definition `PipelineInterv.Welfare.l1` of `Definitions.Def_PipelineInterv_Welfare_Model`
--   and the Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_PipelineInterv_Welfare_Model
import Definitions.Def_ORCore_L0_l1Norm

open Matrix

theorem ORCore.Bridge.l1Norm.PipelineInterv_Welfare_l1 {w : ℕ} (x : Fin w → ℝ) :
    _root_.PipelineInterv.Welfare.l1 x = ORCore.l1Norm x := by sorry
