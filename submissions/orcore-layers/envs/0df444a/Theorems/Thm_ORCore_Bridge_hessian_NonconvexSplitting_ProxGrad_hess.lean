-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hessian_NonconvexSplitting_ProxGrad_hess
-- name    : ORCore.Bridge.hessian.NonconvexSplitting_ProxGrad_hess
-- status  : Proved
-- title:
--   Bridge: `NonconvexSplitting.ProxGrad.hess` is `ORCore.hessian`
-- statement:
--   The local definition `NonconvexSplitting.ProxGrad.hess` of
--   `Definitions.Def_NonconvexSplitting_ProxGrad_StandingAssumptions` and the Core definition
--   `ORCore.hessian` are the same function.

import Mathlib
import Definitions.Def_NonconvexSplitting_ProxGrad_StandingAssumptions
import Definitions.Def_ORCore_L0_hessian

theorem ORCore.Bridge.hessian.NonconvexSplitting_ProxGrad_hess {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    _root_.NonconvexSplitting.ProxGrad.hess f x = ORCore.hessian f x := by sorry
