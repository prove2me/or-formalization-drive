-- Prove2me | solution 1 for ORCore.Bridge.totalNat.TwoAgentSched_Knapsack_wHat

import Mathlib
import Definitions.Def_TwoAgentSched_Knapsack_Construction
import Definitions.Def_ORCore_L0_totalNat

theorem solution {n : ℕ} (w : Fin n → ℕ) :
    _root_.TwoAgentSched.Knapsack.wHat w = ORCore.totalNat w :=
  rfl
