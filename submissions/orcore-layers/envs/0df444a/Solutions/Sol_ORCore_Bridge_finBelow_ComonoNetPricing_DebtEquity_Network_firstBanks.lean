-- Prove2me | solution 1 for ORCore.Bridge.finBelow.ComonoNetPricing_DebtEquity_Network_firstBanks

import Mathlib
import Definitions.Def_ComonoNetPricing_DebtEquity_Model
import Definitions.Def_ORCore_L0_finBelow

open Matrix MeasureTheory

theorem solution {n : ℕ} (k : ℕ) :
    _root_.ComonoNetPricing.DebtEquity.Network.firstBanks k = ORCore.finBelow n k :=
  rfl
