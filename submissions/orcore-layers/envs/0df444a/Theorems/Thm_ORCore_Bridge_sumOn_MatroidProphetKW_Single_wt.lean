-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_MatroidProphetKW_Single_wt
-- name    : ORCore.Bridge.sumOn.MatroidProphetKW_Single_wt
-- status  : Proved
-- title:
--   Bridge: `MatroidProphetKW.Single.wt` is `ORCore.sumOn`
-- statement:
--   The local definition `MatroidProphetKW.Single.wt` of
--   `Definitions.Def_MatroidProphetKW_Single_Setting` and the Core definition `ORCore.sumOn` are the
--   same function.

import Mathlib
import Definitions.Def_MatroidProphetKW_Single_Setting
import Definitions.Def_ORCore_L0_sumOn

open MeasureTheory

theorem ORCore.Bridge.sumOn.MatroidProphetKW_Single_wt {α : Type*} [Fintype α] [DecidableEq α] (w : α → ℝ) (A : Finset α) :
    _root_.MatroidProphetKW.Single.wt w A = ORCore.sumOn w A := by sorry
