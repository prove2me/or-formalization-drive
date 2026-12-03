-- Prove2me | solution 1 for ORCore.Bridge.ones.NetPriceDisc_Random_ones

import Mathlib
import Definitions.Def_NetPriceDisc_Random_Model
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem solution (n : ℕ) :
    _root_.NetPriceDisc.Random.ones n = ORCore.ones n :=
  rfl
