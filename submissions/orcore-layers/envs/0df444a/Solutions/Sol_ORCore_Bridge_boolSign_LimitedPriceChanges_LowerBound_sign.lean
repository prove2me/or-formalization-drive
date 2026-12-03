-- Prove2me | solution 1 for ORCore.Bridge.boolSign.LimitedPriceChanges_LowerBound_sign

import Mathlib
import Definitions.Def_LimitedPriceChanges_LowerBound_Hierarchy
import Definitions.Def_ORCore_L0_boolSign

theorem solution (b : Bool) :
    _root_.LimitedPriceChanges.LowerBound.sign b = ORCore.boolSign b :=
  rfl
