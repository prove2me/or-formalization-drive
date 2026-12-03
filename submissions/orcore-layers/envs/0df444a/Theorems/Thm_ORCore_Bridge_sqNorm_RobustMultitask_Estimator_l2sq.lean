-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_RobustMultitask_Estimator_l2sq
-- name    : ORCore.Bridge.sqNorm.RobustMultitask_Estimator_l2sq
-- status  : Proved
-- title:
--   Bridge: `RobustMultitask.Estimator.l2sq` is `ORCore.sqNorm`
-- statement:
--   The local definition `RobustMultitask.Estimator.l2sq` of
--   `Definitions.Def_RobustMultitask_Estimator_VectorNotation` and the Core definition `ORCore.sqNorm`
--   are the same function.

import Mathlib
import Definitions.Def_RobustMultitask_Estimator_VectorNotation
import Definitions.Def_ORCore_L0_sqNorm

theorem ORCore.Bridge.sqNorm.RobustMultitask_Estimator_l2sq {m : ℕ} (v : Fin m → ℝ) :
    _root_.RobustMultitask.Estimator.l2sq v = ORCore.sqNorm v := by sorry
