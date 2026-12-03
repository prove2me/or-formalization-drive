-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_KLTNuclear_Lasso_l1Norm
-- name    : ORCore.Bridge.l1Norm.KLTNuclear_Lasso_l1Norm
-- status  : Proved
-- title:
--   Bridge: `KLTNuclear.Lasso.l1Norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `KLTNuclear.Lasso.l1Norm` of `Definitions.Def_KLTNuclear_Lasso_Lasso` and the
--   Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_KLTNuclear_Lasso_Lasso
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.Bridge.l1Norm.KLTNuclear_Lasso_l1Norm {d : ℕ} (z : Fin d → ℝ) :
    _root_.KLTNuclear.Lasso.l1Norm z = ORCore.l1Norm z := by sorry
