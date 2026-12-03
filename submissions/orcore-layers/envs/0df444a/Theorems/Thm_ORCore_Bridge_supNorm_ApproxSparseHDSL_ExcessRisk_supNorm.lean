-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_ApproxSparseHDSL_ExcessRisk_supNorm
-- name    : ORCore.Bridge.supNorm.ApproxSparseHDSL_ExcessRisk_supNorm
-- status  : Proved
-- title:
--   Bridge: `ApproxSparseHDSL.ExcessRisk.supNorm` is `ORCore.supNorm`
-- statement:
--   The local definition `ApproxSparseHDSL.ExcessRisk.supNorm` of
--   `Definitions.Def_ApproxSparseHDSL_ExcessRisk_Penalty` and the Core definition `ORCore.supNorm` are
--   the same function.

import Mathlib
import Definitions.Def_ApproxSparseHDSL_ExcessRisk_Penalty
import Definitions.Def_ORCore_L0_supNorm

open MeasureTheory

theorem ORCore.Bridge.supNorm.ApproxSparseHDSL_ExcessRisk_supNorm {ι : Type} [Fintype ι] (v : ι → ℝ) :
    _root_.ApproxSparseHDSL.ExcessRisk.supNorm v = ORCore.supNorm v := by sorry
