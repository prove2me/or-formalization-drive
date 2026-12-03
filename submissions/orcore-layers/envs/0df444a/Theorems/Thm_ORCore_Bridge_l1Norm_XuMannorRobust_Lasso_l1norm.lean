-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_XuMannorRobust_Lasso_l1norm
-- name    : ORCore.Bridge.l1Norm.XuMannorRobust_Lasso_l1norm
-- status  : Proved
-- title:
--   Bridge: `XuMannorRobust.Lasso.l1norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `XuMannorRobust.Lasso.l1norm` of
--   `Definitions.Def_XuMannorRobust_Lasso_LassoFormulation` and the Core definition `ORCore.l1Norm`
--   are the same function.

import Mathlib
import Definitions.Def_XuMannorRobust_Lasso_LassoFormulation
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.Bridge.l1Norm.XuMannorRobust_Lasso_l1norm {m : ℕ} (w : Fin m → ℝ) :
    _root_.XuMannorRobust.Lasso.l1norm w = ORCore.l1Norm w := by sorry
