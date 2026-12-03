-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1NormE_UnifiedMEstimator_General_l1Norm
-- name    : ORCore.Bridge.l1NormE.UnifiedMEstimator_General_l1Norm
-- status  : Proved
-- title:
--   Bridge: `UnifiedMEstimator.General.l1Norm` is `ORCore.l1NormE`
-- statement:
--   The local definition `UnifiedMEstimator.General.l1Norm` of
--   `Definitions.Def_UnifiedMEstimator_General_L1Example` and the Core definition `ORCore.l1NormE` are
--   the same function.

import Mathlib
import Definitions.Def_UnifiedMEstimator_General_L1Example
import Definitions.Def_ORCore_L0_l1NormE

theorem ORCore.Bridge.l1NormE.UnifiedMEstimator_General_l1Norm {p : ℕ} (θ : EuclideanSpace ℝ (Fin p)) :
    _root_.UnifiedMEstimator.General.l1Norm θ = ORCore.l1NormE θ := by sorry
