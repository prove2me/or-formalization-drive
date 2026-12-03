-- Prove2me | solution 1 for ORCore.Bridge.ones.SelfDualLP_Output_ones

import Mathlib
import Definitions.Def_SelfDualLP_Output_HLP
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem solution (n : ℕ) :
    _root_.SelfDualLP.Output.ones n = ORCore.ones n :=
  rfl
