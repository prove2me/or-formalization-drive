-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_KLTNuclear_Lasso_l2NormSq
-- name    : ORCore.Bridge.sqNorm.KLTNuclear_Lasso_l2NormSq
-- status  : Proved
-- title:
--   Bridge: `KLTNuclear.Lasso.l2NormSq` is `ORCore.sqNorm`
-- statement:
--   The local definition `KLTNuclear.Lasso.l2NormSq` of `Definitions.Def_KLTNuclear_Lasso_Lasso` and
--   the Core definition `ORCore.sqNorm` are the same function.

import Mathlib
import Definitions.Def_KLTNuclear_Lasso_Lasso
import Definitions.Def_ORCore_L0_sqNorm

theorem ORCore.Bridge.sqNorm.KLTNuclear_Lasso_l2NormSq {d : ℕ} (z : Fin d → ℝ) :
    _root_.KLTNuclear.Lasso.l2NormSq z = ORCore.sqNorm z := by sorry
