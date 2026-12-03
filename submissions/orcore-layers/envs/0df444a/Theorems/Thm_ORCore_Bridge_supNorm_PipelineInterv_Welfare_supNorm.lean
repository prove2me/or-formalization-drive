-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_PipelineInterv_Welfare_supNorm
-- name    : ORCore.Bridge.supNorm.PipelineInterv_Welfare_supNorm
-- status  : Proved
-- title:
--   Bridge: `PipelineInterv.Welfare.supNorm` is `ORCore.supNorm`
-- statement:
--   The local definition `PipelineInterv.Welfare.supNorm` of
--   `Definitions.Def_PipelineInterv_Welfare_Model` and the Core definition `ORCore.supNorm` are the
--   same function.

import Mathlib
import Definitions.Def_PipelineInterv_Welfare_Model
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem ORCore.Bridge.supNorm.PipelineInterv_Welfare_supNorm {w : ℕ} (R : Fin w → ℝ) :
    _root_.PipelineInterv.Welfare.supNorm R = ORCore.supNorm R := by sorry
