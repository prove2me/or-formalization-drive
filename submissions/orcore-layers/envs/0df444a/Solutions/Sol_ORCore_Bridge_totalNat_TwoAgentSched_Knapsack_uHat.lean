-- Prove2me | solution 1 for ORCore.Bridge.totalNat.TwoAgentSched_Knapsack_uHat

import Mathlib
import Definitions.Def_TwoAgentSched_Knapsack_Construction
import Definitions.Def_ORCore_L0_totalNat

theorem solution {n : ℕ} (u : Fin n → ℕ) :
    _root_.TwoAgentSched.Knapsack.uHat u = ORCore.totalNat u :=
  rfl
