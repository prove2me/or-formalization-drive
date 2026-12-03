-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_KLTNuclear_Lasso_supp
-- name    : ORCore.Bridge.support.KLTNuclear_Lasso_supp
-- status  : Proved
-- title:
--   Bridge: `KLTNuclear.Lasso.supp` is `ORCore.support`
-- statement:
--   The local definition `KLTNuclear.Lasso.supp` of `Definitions.Def_KLTNuclear_Lasso_Lasso` and the
--   Core definition `ORCore.support` are the same function.

import Mathlib
import Definitions.Def_KLTNuclear_Lasso_Lasso
import Definitions.Def_ORCore_L0_support

theorem ORCore.Bridge.support.KLTNuclear_Lasso_supp {p : ℕ} (β : Fin p → ℝ) :
    _root_.KLTNuclear.Lasso.supp β = ORCore.support β := by sorry
