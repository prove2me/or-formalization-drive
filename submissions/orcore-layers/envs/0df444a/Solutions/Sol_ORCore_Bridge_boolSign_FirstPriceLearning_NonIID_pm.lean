-- Prove2me | solution 1 for ORCore.Bridge.boolSign.FirstPriceLearning_NonIID_pm

import Mathlib
import Definitions.Def_FirstPriceLearning_NonIID_HardInstance
import Definitions.Def_ORCore_L0_boolSign

theorem solution (b : Bool) :
    _root_.FirstPriceLearning.NonIID.pm b = ORCore.boolSign b :=
  rfl
