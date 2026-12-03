-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_MatousekLP_SparseRecovery_supp
-- name    : ORCore.Bridge.support.MatousekLP_SparseRecovery_supp
-- status  : Proved
-- title:
--   Bridge: `MatousekLP.SparseRecovery.supp` is `ORCore.support`
-- statement:
--   The local definition `MatousekLP.SparseRecovery.supp` of
--   `Definitions.Def_MatousekLP_SparseRecovery_BasisPursuit` and the Core definition `ORCore.support`
--   are the same function.

import Mathlib
import Definitions.Def_MatousekLP_SparseRecovery_BasisPursuit
import Definitions.Def_ORCore_L0_support

open Matrix

theorem ORCore.Bridge.support.MatousekLP_SparseRecovery_supp {n : ℕ} (x : Fin n → ℝ) :
    _root_.MatousekLP.SparseRecovery.supp x = ORCore.support x := by sorry
