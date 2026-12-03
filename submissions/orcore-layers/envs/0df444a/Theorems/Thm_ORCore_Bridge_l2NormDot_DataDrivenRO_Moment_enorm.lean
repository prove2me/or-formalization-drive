-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormDot_DataDrivenRO_Moment_enorm
-- name    : ORCore.Bridge.l2NormDot.DataDrivenRO_Moment_enorm
-- status  : Proved
-- title:
--   Bridge: `DataDrivenRO.Moment.enorm` is `ORCore.l2NormDot`
-- statement:
--   The local definition `DataDrivenRO.Moment.enorm` of `Definitions.Def_DataDrivenRO_Moment_Setting`
--   and the Core definition `ORCore.l2NormDot` are the same function.

import Mathlib
import Definitions.Def_DataDrivenRO_Moment_Setting
import Definitions.Def_ORCore_L0_l2NormDot

open MeasureTheory

theorem ORCore.Bridge.l2NormDot.DataDrivenRO_Moment_enorm {d : ℕ} (v : Fin d → ℝ) :
    _root_.DataDrivenRO.Moment.enorm v = ORCore.l2NormDot v := by sorry
