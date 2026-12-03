-- Prove2me | solution 1 for ORCore.Bridge.totalNat.TwoAgentSched_TotalTotal_bigP

import Mathlib
import Definitions.Def_TwoAgentSched_TotalTotal_Construction
import Definitions.Def_ORCore_L0_totalNat

theorem solution {k : ℕ} (p : Fin k → ℕ) :
    _root_.TwoAgentSched.TotalTotal.bigP p = ORCore.totalNat p :=
  rfl
