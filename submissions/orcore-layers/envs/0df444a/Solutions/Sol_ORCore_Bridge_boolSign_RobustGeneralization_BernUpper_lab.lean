-- Prove2me | solution 1 for ORCore.Bridge.boolSign.RobustGeneralization_BernUpper_lab

import Mathlib
import Definitions.Def_RobustGeneralization_BernUpper_Model
import Definitions.Def_ORCore_L0_boolSign

theorem solution (b : Bool) :
    _root_.RobustGeneralization.BernUpper.lab b = ORCore.boolSign b :=
  rfl
