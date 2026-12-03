-- Prove2me | solution 1 for ORCore.Bridge.pointMass.DGPNash_Gadget_pureLottery

import Mathlib
import Definitions.Def_DGPNash_Gadget_EpsNash
import Definitions.Def_ORCore_L0_pointMass

theorem solution {α : Type*} [DecidableEq α] (j : α) :
    _root_.DGPNash.Gadget.pureLottery j = ORCore.pointMass j :=
  rfl
