-- Prove2me | solution 1 for ORCore.Bridge.pointMass.IwataFF_SFM_chi

import Mathlib
import Definitions.Def_IwataFF_SFM_Basic
import Definitions.Def_ORCore_L0_pointMass

theorem solution {α : Type} [DecidableEq α] (u : α) :
    _root_.IwataFF.SFM.chi u = ORCore.pointMass u :=
  rfl
