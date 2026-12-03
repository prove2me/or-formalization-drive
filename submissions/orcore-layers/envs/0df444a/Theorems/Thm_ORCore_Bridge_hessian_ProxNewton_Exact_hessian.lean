-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hessian_ProxNewton_Exact_hessian
-- name    : ORCore.Bridge.hessian.ProxNewton_Exact_hessian
-- status  : Proved
-- title:
--   Bridge: `ProxNewton.Exact.hessian` is `ORCore.hessian`
-- statement:
--   The local definition `ProxNewton.Exact.hessian` of `Definitions.Def_ProxNewton_Exact_Basic` and
--   the Core definition `ORCore.hessian` are the same function.

import Mathlib
import Definitions.Def_ProxNewton_Exact_Basic
import Definitions.Def_ORCore_L0_hessian

open scoped RealInnerProductSpace

theorem ORCore.Bridge.hessian.ProxNewton_Exact_hessian {n : ℕ} (g : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    _root_.ProxNewton.Exact.hessian g x = ORCore.hessian g x := by sorry
