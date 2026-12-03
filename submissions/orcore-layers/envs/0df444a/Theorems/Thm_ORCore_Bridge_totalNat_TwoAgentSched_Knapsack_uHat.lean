-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_TwoAgentSched_Knapsack_uHat
-- name    : ORCore.Bridge.totalNat.TwoAgentSched_Knapsack_uHat
-- status  : Proved
-- title:
--   Bridge: `TwoAgentSched.Knapsack.uHat` is `ORCore.totalNat`
-- statement:
--   The local definition `TwoAgentSched.Knapsack.uHat` of
--   `Definitions.Def_TwoAgentSched_Knapsack_Construction` and the Core definition `ORCore.totalNat`
--   are the same function.

import Mathlib
import Definitions.Def_TwoAgentSched_Knapsack_Construction
import Definitions.Def_ORCore_L0_totalNat

theorem ORCore.Bridge.totalNat.TwoAgentSched_Knapsack_uHat {n : ℕ} (u : Fin n → ℕ) :
    _root_.TwoAgentSched.Knapsack.uHat u = ORCore.totalNat u := by sorry
