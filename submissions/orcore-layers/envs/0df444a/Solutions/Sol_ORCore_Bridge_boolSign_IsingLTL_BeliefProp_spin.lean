-- Prove2me | solution 1 for ORCore.Bridge.boolSign.IsingLTL_BeliefProp_spin

import Mathlib
import Definitions.Def_IsingLTL_BeliefProp_IsingModel
import Definitions.Def_ORCore_L0_boolSign

theorem solution (b : Bool) :
    _root_.IsingLTL.BeliefProp.spin b = ORCore.boolSign b :=
  rfl
