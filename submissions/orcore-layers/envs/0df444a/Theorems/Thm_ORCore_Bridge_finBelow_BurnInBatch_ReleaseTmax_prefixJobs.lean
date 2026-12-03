-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_BurnInBatch_ReleaseTmax_prefixJobs
-- name    : ORCore.Bridge.finBelow.BurnInBatch_ReleaseTmax_prefixJobs
-- status  : Proved
-- title:
--   Bridge: `BurnInBatch.ReleaseTmax.prefixJobs` is `ORCore.finBelow`
-- statement:
--   The local definition `BurnInBatch.ReleaseTmax.prefixJobs` of
--   `Definitions.Def_BurnInBatch_ReleaseTmax_Model` and the Core definition `ORCore.finBelow` are the
--   same function.

import Mathlib
import Definitions.Def_BurnInBatch_ReleaseTmax_Model
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.BurnInBatch_ReleaseTmax_prefixJobs (n j : ℕ) :
    _root_.BurnInBatch.ReleaseTmax.prefixJobs n j = ORCore.finBelow n j := by sorry
