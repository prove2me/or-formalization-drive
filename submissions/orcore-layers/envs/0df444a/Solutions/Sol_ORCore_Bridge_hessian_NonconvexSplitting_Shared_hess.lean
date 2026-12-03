-- Prove2me | solution 1 for ORCore.Bridge.hessian.NonconvexSplitting_Shared_hess

import Mathlib
import Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions
import Definitions.Def_ORCore_L0_hessian

theorem solution {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    _root_.NonconvexSplitting.Shared.hess f x = ORCore.hessian f x :=
  rfl
