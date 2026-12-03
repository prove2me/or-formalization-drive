-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.RobustMultitask_Estimator_l2sq

import Mathlib
import Definitions.Def_RobustMultitask_Estimator_VectorNotation
import Definitions.Def_ORCore_L0_sqNorm

theorem solution {m : ℕ} (v : Fin m → ℝ) :
    _root_.RobustMultitask.Estimator.l2sq v = ORCore.sqNorm v :=
  rfl
