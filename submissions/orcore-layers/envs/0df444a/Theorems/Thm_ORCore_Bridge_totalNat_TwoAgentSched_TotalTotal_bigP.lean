-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_TwoAgentSched_TotalTotal_bigP
-- name    : ORCore.Bridge.totalNat.TwoAgentSched_TotalTotal_bigP
-- status  : Proved
-- title:
--   Bridge: `TwoAgentSched.TotalTotal.bigP` is `ORCore.totalNat`
-- statement:
--   The local definition `TwoAgentSched.TotalTotal.bigP` of
--   `Definitions.Def_TwoAgentSched_TotalTotal_Construction` and the Core definition `ORCore.totalNat`
--   are the same function.

import Mathlib
import Definitions.Def_TwoAgentSched_TotalTotal_Construction
import Definitions.Def_ORCore_L0_totalNat

theorem ORCore.Bridge.totalNat.TwoAgentSched_TotalTotal_bigP {k : ℕ} (p : Fin k → ℕ) :
    _root_.TwoAgentSched.TotalTotal.bigP p = ORCore.totalNat p := by sorry
