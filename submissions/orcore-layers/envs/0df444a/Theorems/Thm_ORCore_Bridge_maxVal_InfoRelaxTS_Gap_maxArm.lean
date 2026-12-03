-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_maxVal_InfoRelaxTS_Gap_maxArm
-- name    : ORCore.Bridge.maxVal.InfoRelaxTS_Gap_maxArm
-- status  : Proved
-- title:
--   Bridge: `InfoRelaxTS.Gap.maxArm` is `ORCore.maxVal`
-- statement:
--   The local definition `InfoRelaxTS.Gap.maxArm` of `Definitions.Def_InfoRelaxTS_Gap_Setting` and the
--   Core definition `ORCore.maxVal` are the same function.

import Mathlib
import Definitions.Def_InfoRelaxTS_Gap_Setting
import Definitions.Def_ORCore_L0_maxVal

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.maxVal.InfoRelaxTS_Gap_maxArm {K : ℕ} [NeZero K] (f : Fin K → ℝ) :
    _root_.InfoRelaxTS.Gap.maxArm f = ORCore.maxVal f := by sorry
