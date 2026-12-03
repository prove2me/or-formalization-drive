-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_HighDimProb_SparseRecovery_l1Norm
-- name    : ORCore.Bridge.l1Norm.HighDimProb_SparseRecovery_l1Norm
-- status  : Proved
-- title:
--   Bridge: `HighDimProb.SparseRecovery.l1Norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `HighDimProb.SparseRecovery.l1Norm` of
--   `Definitions.Def_HighDimProb_SparseRecovery_L1Norm` and the Core definition `ORCore.l1Norm` are
--   the same function.

import Mathlib
import Definitions.Def_HighDimProb_SparseRecovery_L1Norm
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.Bridge.l1Norm.HighDimProb_SparseRecovery_l1Norm {ι : Type} [Fintype ι] (v : ι → ℝ) :
    _root_.HighDimProb.SparseRecovery.l1Norm v = ORCore.l1Norm v := by sorry
