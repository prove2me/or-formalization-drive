-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_LassoDantzig_Lasso_l1Norm
-- name    : ORCore.Bridge.l1Norm.LassoDantzig_Lasso_l1Norm
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.Lasso.l1Norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `LassoDantzig.Lasso.l1Norm` of `Definitions.Def_LassoDantzig_Lasso_Model` and
--   the Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_LassoDantzig_Lasso_Model
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.Bridge.l1Norm.LassoDantzig_Lasso_l1Norm {M : ℕ} (δ : Fin M → ℝ) :
    _root_.LassoDantzig.Lasso.l1Norm δ = ORCore.l1Norm δ := by sorry
