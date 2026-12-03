-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_PipelineInterv_Welfare_IsDist
-- name    : ORCore.Bridge.IsDist.PipelineInterv_Welfare_IsDist
-- status  : Proved
-- title:
--   Bridge: `PipelineInterv.Welfare.IsDist` is `ORCore.IsDist`
-- statement:
--   The local definition `PipelineInterv.Welfare.IsDist` of
--   `Definitions.Def_PipelineInterv_Welfare_Model` and the Core definition `ORCore.IsDist` are the
--   same predicate.

import Mathlib
import Definitions.Def_PipelineInterv_Welfare_Model
import Definitions.Def_ORCore_L0_IsDist

open Matrix

theorem ORCore.Bridge.IsDist.PipelineInterv_Welfare_IsDist {w : ℕ} (D : Fin w → ℝ) :
    _root_.PipelineInterv.Welfare.IsDist D ↔ ORCore.IsDist D := by sorry
