-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.CPDNetworks_Lower_bern

import Mathlib
import Definitions.Def_CPDNetworks_Lower_Setting
import Definitions.Def_ORCore_L0_bernWeight

open scoped Matrix

theorem solution (p : ℝ) (b : Bool) :
    _root_.CPDNetworks.Lower.bern p b = ORCore.bernWeight p b :=
  rfl
