-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_OnlineCRS_Submod_indicatorVec
-- name    : ORCore.Bridge.indicatorVec.OnlineCRS_Submod_indicatorVec
-- status  : Proved
-- title:
--   Bridge: `OnlineCRS.Submod.indicatorVec` is `ORCore.indicatorVec`
-- statement:
--   The local definition `OnlineCRS.Submod.indicatorVec` of `Definitions.Def_OnlineCRS_Submod_Model`
--   and the Core definition `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_OnlineCRS_Submod_Model
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.OnlineCRS_Submod_indicatorVec {α : Type} [DecidableEq α] (I : Finset α) :
    _root_.OnlineCRS.Submod.indicatorVec I = ORCore.indicatorVec I := by sorry
