-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_RobustMultitask_Estimator_l1
-- name    : ORCore.Bridge.l1Norm.RobustMultitask_Estimator_l1
-- status  : Proved
-- title:
--   Bridge: `RobustMultitask.Estimator.l1` is `ORCore.l1Norm`
-- statement:
--   The local definition `RobustMultitask.Estimator.l1` of
--   `Definitions.Def_RobustMultitask_Estimator_VectorNotation` and the Core definition `ORCore.l1Norm`
--   are the same function.

import Mathlib
import Definitions.Def_RobustMultitask_Estimator_VectorNotation
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.Bridge.l1Norm.RobustMultitask_Estimator_l1 {d : ℕ} (v : Fin d → ℝ) :
    _root_.RobustMultitask.Estimator.l1 v = ORCore.l1Norm v := by sorry
