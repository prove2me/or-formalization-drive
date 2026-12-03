-- Prove2me | solution 1 for ORCore.Bridge.finBelow.BurnInBatch_ReleaseTmax_prefixJobs

import Mathlib
import Definitions.Def_BurnInBatch_ReleaseTmax_Model
import Definitions.Def_ORCore_L0_finBelow

theorem solution (n j : ℕ) :
    _root_.BurnInBatch.ReleaseTmax.prefixJobs n j = ORCore.finBelow n j :=
  rfl
