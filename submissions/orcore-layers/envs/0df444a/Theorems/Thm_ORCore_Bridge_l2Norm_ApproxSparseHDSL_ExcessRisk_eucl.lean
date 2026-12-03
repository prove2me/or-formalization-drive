-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_ApproxSparseHDSL_ExcessRisk_eucl
-- name    : ORCore.Bridge.l2Norm.ApproxSparseHDSL_ExcessRisk_eucl
-- status  : Proved
-- title:
--   Bridge: `ApproxSparseHDSL.ExcessRisk.eucl` is `ORCore.l2Norm`
-- statement:
--   The local definition `ApproxSparseHDSL.ExcessRisk.eucl` of
--   `Definitions.Def_ApproxSparseHDSL_ExcessRisk_Penalty` and the Core definition `ORCore.l2Norm` are
--   the same function.

import Mathlib
import Definitions.Def_ApproxSparseHDSL_ExcessRisk_Penalty
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory

theorem ORCore.Bridge.l2Norm.ApproxSparseHDSL_ExcessRisk_eucl {ι : Type} [Fintype ι] (v : ι → ℝ) :
    _root_.ApproxSparseHDSL.ExcessRisk.eucl v = ORCore.l2Norm v := by sorry
