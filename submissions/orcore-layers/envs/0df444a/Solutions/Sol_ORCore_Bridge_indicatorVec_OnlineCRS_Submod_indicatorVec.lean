-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.OnlineCRS_Submod_indicatorVec

import Mathlib
import Definitions.Def_OnlineCRS_Submod_Model
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {α : Type} [DecidableEq α] (I : Finset α) :
    _root_.OnlineCRS.Submod.indicatorVec I = ORCore.indicatorVec I :=
  rfl
