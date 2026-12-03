-- Prove2me | solution 1 for ORCore.Bridge.ones.SelfDualLP_Complexity_ones

import Mathlib
import Definitions.Def_SelfDualLP_Complexity_HLP
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem solution (n : ℕ) :
    _root_.SelfDualLP.Complexity.ones n = ORCore.ones n :=
  rfl
