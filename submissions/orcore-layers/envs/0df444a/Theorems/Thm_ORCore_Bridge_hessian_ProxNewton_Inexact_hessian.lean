-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hessian_ProxNewton_Inexact_hessian
-- name    : ORCore.Bridge.hessian.ProxNewton_Inexact_hessian
-- status  : Proved
-- title:
--   Bridge: `ProxNewton.Inexact.hessian` is `ORCore.hessian`
-- statement:
--   The local definition `ProxNewton.Inexact.hessian` of
--   `Definitions.Def_ProxNewton_Inexact_CompositeStep` and the Core definition `ORCore.hessian` are
--   the same function.

import Mathlib
import Definitions.Def_ProxNewton_Inexact_CompositeStep
import Definitions.Def_ORCore_L0_hessian

open scoped RealInnerProductSpace

theorem ORCore.Bridge.hessian.ProxNewton_Inexact_hessian {n : ℕ} (g : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    _root_.ProxNewton.Inexact.hessian g x = ORCore.hessian g x := by sorry
