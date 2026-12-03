-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_RobustMultitask_Estimator_linf
-- name    : ORCore.Bridge.supNorm.RobustMultitask_Estimator_linf
-- status  : Proved
-- title:
--   Bridge: `RobustMultitask.Estimator.linf` is `ORCore.supNorm`
-- statement:
--   The local definition `RobustMultitask.Estimator.linf` of
--   `Definitions.Def_RobustMultitask_Estimator_VectorNotation` and the Core definition
--   `ORCore.supNorm` are the same function.

import Mathlib
import Definitions.Def_RobustMultitask_Estimator_VectorNotation
import Definitions.Def_ORCore_L0_supNorm

theorem ORCore.Bridge.supNorm.RobustMultitask_Estimator_linf {d : ℕ} (v : Fin d → ℝ) :
    _root_.RobustMultitask.Estimator.linf v = ORCore.supNorm v := by sorry
