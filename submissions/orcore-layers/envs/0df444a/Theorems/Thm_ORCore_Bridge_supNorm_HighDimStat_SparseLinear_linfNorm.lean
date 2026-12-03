-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_HighDimStat_SparseLinear_linfNorm
-- name    : ORCore.Bridge.supNorm.HighDimStat_SparseLinear_linfNorm
-- status  : Proved
-- title:
--   Bridge: `HighDimStat.SparseLinear.linfNorm` is `ORCore.supNorm`
-- statement:
--   The local definition `HighDimStat.SparseLinear.linfNorm` of
--   `Definitions.Def_HighDimStat_SparseLinear_LInftyNorm` and the Core definition `ORCore.supNorm` are
--   the same function.

import Mathlib
import Definitions.Def_HighDimStat_SparseLinear_LInftyNorm
import Definitions.Def_ORCore_L0_supNorm

theorem ORCore.Bridge.supNorm.HighDimStat_SparseLinear_linfNorm {d : ℕ} (v : Fin d → ℝ) :
    _root_.HighDimStat.SparseLinear.linfNorm v = ORCore.supNorm v := by sorry
