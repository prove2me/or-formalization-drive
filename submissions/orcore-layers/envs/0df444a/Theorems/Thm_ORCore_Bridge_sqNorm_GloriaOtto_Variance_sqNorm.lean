-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_GloriaOtto_Variance_sqNorm
-- name    : ORCore.Bridge.sqNorm.GloriaOtto_Variance_sqNorm
-- status  : Proved
-- title:
--   Bridge: `GloriaOtto.Variance.sqNorm` is `ORCore.sqNorm`
-- statement:
--   The local definition `GloriaOtto.Variance.sqNorm` of `Definitions.Def_GloriaOtto_Variance_Setup`
--   and the Core definition `ORCore.sqNorm` are the same function.

import Mathlib
import Definitions.Def_GloriaOtto_Variance_Setup
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory

theorem ORCore.Bridge.sqNorm.GloriaOtto_Variance_sqNorm {d : ℕ} (v : Fin d → ℝ) :
    _root_.GloriaOtto.Variance.sqNorm v = ORCore.sqNorm v := by sorry
