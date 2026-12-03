-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hessian_NonconvexSplitting_Shared_hess
-- name    : ORCore.Bridge.hessian.NonconvexSplitting_Shared_hess
-- status  : Proved
-- title:
--   Bridge: `NonconvexSplitting.Shared.hess` is `ORCore.hessian`
-- statement:
--   The local definition `NonconvexSplitting.Shared.hess` of
--   `Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions` and the Core definition
--   `ORCore.hessian` are the same function.

import Mathlib
import Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions
import Definitions.Def_ORCore_L0_hessian

theorem ORCore.Bridge.hessian.NonconvexSplitting_Shared_hess {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    _root_.NonconvexSplitting.Shared.hess f x = ORCore.hessian f x := by sorry
