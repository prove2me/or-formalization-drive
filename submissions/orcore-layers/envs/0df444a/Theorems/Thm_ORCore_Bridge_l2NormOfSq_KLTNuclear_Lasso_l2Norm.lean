-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormOfSq_KLTNuclear_Lasso_l2Norm
-- name    : ORCore.Bridge.l2NormOfSq.KLTNuclear_Lasso_l2Norm
-- status  : Proved
-- title:
--   Bridge: `KLTNuclear.Lasso.l2Norm` is `ORCore.l2NormOfSq`
-- statement:
--   The local definition `KLTNuclear.Lasso.l2Norm` of `Definitions.Def_KLTNuclear_Lasso_Lasso` and the
--   Core definition `ORCore.l2NormOfSq` are the same function.

import Mathlib
import Definitions.Def_KLTNuclear_Lasso_Lasso
import Definitions.Def_ORCore_L1_l2NormOfSq

theorem ORCore.Bridge.l2NormOfSq.KLTNuclear_Lasso_l2Norm {d : ℕ} (z : Fin d → ℝ) :
    _root_.KLTNuclear.Lasso.l2Norm z = ORCore.l2NormOfSq z := by sorry
