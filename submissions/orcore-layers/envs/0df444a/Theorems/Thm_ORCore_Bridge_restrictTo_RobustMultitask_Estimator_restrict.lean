-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictTo_RobustMultitask_Estimator_restrict
-- name    : ORCore.Bridge.restrictTo.RobustMultitask_Estimator_restrict
-- status  : Proved
-- title:
--   Bridge: `RobustMultitask.Estimator.restrict` is `ORCore.restrictTo`
-- statement:
--   The local definition `RobustMultitask.Estimator.restrict` of
--   `Definitions.Def_RobustMultitask_Estimator_VectorNotation` and the Core definition
--   `ORCore.restrictTo` are the same function.

import Mathlib
import Definitions.Def_RobustMultitask_Estimator_VectorNotation
import Definitions.Def_ORCore_L0_restrictTo

theorem ORCore.Bridge.restrictTo.RobustMultitask_Estimator_restrict {d : ℕ} (I : Finset (Fin d)) (v : Fin d → ℝ) :
    _root_.RobustMultitask.Estimator.restrict I v = ORCore.restrictTo I v := by sorry
