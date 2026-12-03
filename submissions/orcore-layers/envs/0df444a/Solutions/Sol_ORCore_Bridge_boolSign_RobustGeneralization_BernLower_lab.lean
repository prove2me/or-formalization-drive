-- Prove2me | solution 1 for ORCore.Bridge.boolSign.RobustGeneralization_BernLower_lab

import Mathlib
import Definitions.Def_RobustGeneralization_BernLower_Model
import Definitions.Def_ORCore_L0_boolSign

open scoped BigOperators

theorem solution (b : Bool) :
    _root_.RobustGeneralization.BernLower.lab b = ORCore.boolSign b :=
  rfl
