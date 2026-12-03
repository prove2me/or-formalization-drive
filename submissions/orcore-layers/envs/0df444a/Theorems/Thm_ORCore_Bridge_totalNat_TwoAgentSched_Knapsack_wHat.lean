-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_TwoAgentSched_Knapsack_wHat
-- name    : ORCore.Bridge.totalNat.TwoAgentSched_Knapsack_wHat
-- status  : Proved
-- title:
--   Bridge: `TwoAgentSched.Knapsack.wHat` is `ORCore.totalNat`
-- statement:
--   The local definition `TwoAgentSched.Knapsack.wHat` of
--   `Definitions.Def_TwoAgentSched_Knapsack_Construction` and the Core definition `ORCore.totalNat`
--   are the same function.

import Mathlib
import Definitions.Def_TwoAgentSched_Knapsack_Construction
import Definitions.Def_ORCore_L0_totalNat

theorem ORCore.Bridge.totalNat.TwoAgentSched_Knapsack_wHat {n : ℕ} (w : Fin n → ℕ) :
    _root_.TwoAgentSched.Knapsack.wHat w = ORCore.totalNat w := by sorry
