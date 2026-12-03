-- Prove2me | solution 1 for ORCore.Bridge.finBelow.TwoAgentSched_LateLate_prefixJobs

import Mathlib
import Definitions.Def_TwoAgentSched_LateLate_Model
import Definitions.Def_ORCore_L0_finBelow

theorem solution (n i : ℕ) :
    _root_.TwoAgentSched.LateLate.prefixJobs n i = ORCore.finBelow n i :=
  rfl
