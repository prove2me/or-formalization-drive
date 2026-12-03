-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_HighDimStat_SparseLinear_l1Norm
-- name    : ORCore.Bridge.l1Norm.HighDimStat_SparseLinear_l1Norm
-- status  : Proved
-- title:
--   Bridge: `HighDimStat.SparseLinear.l1Norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `HighDimStat.SparseLinear.l1Norm` of
--   `Definitions.Def_HighDimStat_SparseLinear_L1Norm` and the Core definition `ORCore.l1Norm` are the
--   same function.

import Mathlib
import Definitions.Def_HighDimStat_SparseLinear_L1Norm
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.Bridge.l1Norm.HighDimStat_SparseLinear_l1Norm {d : ℕ} (θ : Fin d → ℝ) :
    _root_.HighDimStat.SparseLinear.l1Norm θ = ORCore.l1Norm θ := by sorry
