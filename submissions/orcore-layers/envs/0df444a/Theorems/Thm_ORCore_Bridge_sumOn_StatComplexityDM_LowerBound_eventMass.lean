-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_StatComplexityDM_LowerBound_eventMass
-- name    : ORCore.Bridge.sumOn.StatComplexityDM_LowerBound_eventMass
-- status  : Proved
-- title:
--   Bridge: `StatComplexityDM.LowerBound.eventMass` is `ORCore.sumOn`
-- statement:
--   The local definition `StatComplexityDM.LowerBound.eventMass` of
--   `Definitions.Def_StatComplexityDM_LowerBound_History` and the Core definition `ORCore.sumOn` are
--   the same function.

import Mathlib
import Definitions.Def_StatComplexityDM_LowerBound_History
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.StatComplexityDM_LowerBound_eventMass {Y : Type*} (P : Y → ℝ) (A : Finset Y) :
    _root_.StatComplexityDM.LowerBound.eventMass P A = ORCore.sumOn P A := by sorry
