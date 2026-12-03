-- Prove2me | solution 1 for ORCore.Bridge.supNorm.RobustMultitask_Estimator_linf

import Mathlib
import Definitions.Def_RobustMultitask_Estimator_VectorNotation
import Definitions.Def_ORCore_L0_supNorm

theorem solution {d : ℕ} (v : Fin d → ℝ) :
    _root_.RobustMultitask.Estimator.linf v = ORCore.supNorm v :=
  rfl
