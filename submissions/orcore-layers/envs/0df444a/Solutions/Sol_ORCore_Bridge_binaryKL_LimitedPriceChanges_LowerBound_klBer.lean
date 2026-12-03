-- Prove2me | solution 1 for ORCore.Bridge.binaryKL.LimitedPriceChanges_LowerBound_klBer

import Mathlib
import Definitions.Def_LimitedPriceChanges_LowerBound_KL
import Definitions.Def_ORCore_L0_binaryKL

theorem solution (a c : ℝ) :
    _root_.LimitedPriceChanges.LowerBound.klBer a c = ORCore.binaryKL a c :=
  rfl
