-- Prove2me | solution 1 for ORCore.Bridge.sumIcc.MultiPriceOnline_Balance_Lsum

import Mathlib
import Definitions.Def_MultiPriceOnline_Balance_PriceSet
import Definitions.Def_ORCore_L0_sumIcc

theorem solution (α : ℕ → ℝ) (j : ℕ) :
    _root_.MultiPriceOnline.Balance.Lsum α j = ORCore.sumIcc α j :=
  rfl
