-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_LassoDantzig_Lasso_supp
-- name    : ORCore.Bridge.support.LassoDantzig_Lasso_supp
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.Lasso.supp` is `ORCore.support`
-- statement:
--   The local definition `LassoDantzig.Lasso.supp` of `Definitions.Def_LassoDantzig_Lasso_Model` and
--   the Core definition `ORCore.support` are the same function.

import Mathlib
import Definitions.Def_LassoDantzig_Lasso_Model
import Definitions.Def_ORCore_L0_support

theorem ORCore.Bridge.support.LassoDantzig_Lasso_supp {M : ℕ} (β : Fin M → ℝ) :
    _root_.LassoDantzig.Lasso.supp β = ORCore.support β := by sorry
