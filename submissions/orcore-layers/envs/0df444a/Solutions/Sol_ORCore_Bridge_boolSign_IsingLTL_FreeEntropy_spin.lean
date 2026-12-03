-- Prove2me | solution 1 for ORCore.Bridge.boolSign.IsingLTL_FreeEntropy_spin

import Mathlib
import Definitions.Def_IsingLTL_FreeEntropy_IsingModel
import Definitions.Def_ORCore_L0_boolSign

theorem solution (b : Bool) :
    _root_.IsingLTL.FreeEntropy.spin b = ORCore.boolSign b :=
  rfl
