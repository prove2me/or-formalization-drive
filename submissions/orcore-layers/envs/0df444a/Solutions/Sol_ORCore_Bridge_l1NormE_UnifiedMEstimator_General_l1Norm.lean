-- Prove2me | solution 1 for ORCore.Bridge.l1NormE.UnifiedMEstimator_General_l1Norm

import Mathlib
import Definitions.Def_UnifiedMEstimator_General_L1Example
import Definitions.Def_ORCore_L0_l1NormE

theorem solution {p : ℕ} (θ : EuclideanSpace ℝ (Fin p)) :
    _root_.UnifiedMEstimator.General.l1Norm θ = ORCore.l1NormE θ :=
  rfl
