-- Prove2me | solution 1 for ORCore.Bridge.restrictTo.RobustMultitask_Estimator_restrict

import Mathlib
import Definitions.Def_RobustMultitask_Estimator_VectorNotation
import Definitions.Def_ORCore_L0_restrictTo

theorem solution {d : ℕ} (I : Finset (Fin d)) (v : Fin d → ℝ) :
    _root_.RobustMultitask.Estimator.restrict I v = ORCore.restrictTo I v :=
  rfl
