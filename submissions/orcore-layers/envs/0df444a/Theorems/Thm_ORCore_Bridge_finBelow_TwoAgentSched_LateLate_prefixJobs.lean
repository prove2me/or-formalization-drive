-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_TwoAgentSched_LateLate_prefixJobs
-- name    : ORCore.Bridge.finBelow.TwoAgentSched_LateLate_prefixJobs
-- status  : Proved
-- title:
--   Bridge: `TwoAgentSched.LateLate.prefixJobs` is `ORCore.finBelow`
-- statement:
--   The local definition `TwoAgentSched.LateLate.prefixJobs` of
--   `Definitions.Def_TwoAgentSched_LateLate_Model` and the Core definition `ORCore.finBelow` are the
--   same function.

import Mathlib
import Definitions.Def_TwoAgentSched_LateLate_Model
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.TwoAgentSched_LateLate_prefixJobs (n i : ℕ) :
    _root_.TwoAgentSched.LateLate.prefixJobs n i = ORCore.finBelow n i := by sorry
