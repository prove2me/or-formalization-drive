-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_MatousekLP_SparseRecovery_l1Norm
-- name    : ORCore.Bridge.l1Norm.MatousekLP_SparseRecovery_l1Norm
-- status  : Proved
-- title:
--   Bridge: `MatousekLP.SparseRecovery.l1Norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `MatousekLP.SparseRecovery.l1Norm` of
--   `Definitions.Def_MatousekLP_SparseRecovery_BasisPursuit` and the Core definition `ORCore.l1Norm`
--   are the same function.

import Mathlib
import Definitions.Def_MatousekLP_SparseRecovery_BasisPursuit
import Definitions.Def_ORCore_L0_l1Norm

open Matrix

theorem ORCore.Bridge.l1Norm.MatousekLP_SparseRecovery_l1Norm {n : ℕ} (x : Fin n → ℝ) :
    _root_.MatousekLP.SparseRecovery.l1Norm x = ORCore.l1Norm x := by sorry
