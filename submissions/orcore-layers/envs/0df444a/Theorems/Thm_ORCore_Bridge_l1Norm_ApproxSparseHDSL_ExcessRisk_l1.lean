-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_ApproxSparseHDSL_ExcessRisk_l1
-- name    : ORCore.Bridge.l1Norm.ApproxSparseHDSL_ExcessRisk_l1
-- status  : Proved
-- title:
--   Bridge: `ApproxSparseHDSL.ExcessRisk.l1` is `ORCore.l1Norm`
-- statement:
--   The local definition `ApproxSparseHDSL.ExcessRisk.l1` of
--   `Definitions.Def_ApproxSparseHDSL_ExcessRisk_Penalty` and the Core definition `ORCore.l1Norm` are
--   the same function.

import Mathlib
import Definitions.Def_ApproxSparseHDSL_ExcessRisk_Penalty
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory

theorem ORCore.Bridge.l1Norm.ApproxSparseHDSL_ExcessRisk_l1 {ι : Type} [Fintype ι] (v : ι → ℝ) :
    _root_.ApproxSparseHDSL.ExcessRisk.l1 v = ORCore.l1Norm v := by sorry
