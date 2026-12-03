-- Prove2me | solution 1 for ORCore.Bridge.sumIcc.AzumaWeightedSums_StrongLaw_A

import Mathlib
import Definitions.Def_AzumaWeightedSums_StrongLaw_ReversedSum
import Definitions.Def_ORCore_L0_sumIcc

theorem solution (a : ℕ → ℝ) (n : ℕ) :
    _root_.AzumaWeightedSums.StrongLaw.A a n = ORCore.sumIcc a n :=
  rfl
