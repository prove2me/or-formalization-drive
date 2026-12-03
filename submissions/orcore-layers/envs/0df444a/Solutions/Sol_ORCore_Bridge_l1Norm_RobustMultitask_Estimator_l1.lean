-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.RobustMultitask_Estimator_l1

import Mathlib
import Definitions.Def_RobustMultitask_Estimator_VectorNotation
import Definitions.Def_ORCore_L0_l1Norm

theorem solution {d : ℕ} (v : Fin d → ℝ) :
    _root_.RobustMultitask.Estimator.l1 v = ORCore.l1Norm v :=
  rfl
