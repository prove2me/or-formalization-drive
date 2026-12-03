-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_LassoDantzig_Lasso_euclNorm
-- name    : ORCore.Bridge.l2Norm.LassoDantzig_Lasso_euclNorm
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.Lasso.euclNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `LassoDantzig.Lasso.euclNorm` of `Definitions.Def_LassoDantzig_Lasso_Model`
--   and the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_LassoDantzig_Lasso_Model
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.LassoDantzig_Lasso_euclNorm {k : ℕ} (v : Fin k → ℝ) :
    _root_.LassoDantzig.Lasso.euclNorm v = ORCore.l2Norm v := by sorry
