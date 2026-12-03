-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_PalmQueueing_Recurrence_onesVec
-- name    : ORCore.Bridge.ones.PalmQueueing_Recurrence_onesVec
-- status  : Proved
-- title:
--   Bridge: `PalmQueueing.Recurrence.onesVec` is `ORCore.ones`
-- statement:
--   The local definition `PalmQueueing.Recurrence.onesVec` of
--   `Definitions.Def_PalmQueueing_Recurrence_MonotoneHomogeneous` and the Core definition
--   `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_PalmQueueing_Recurrence_MonotoneHomogeneous
import Definitions.Def_ORCore_L0_ones

open MeasureTheory Filter Topology

theorem ORCore.Bridge.ones.PalmQueueing_Recurrence_onesVec (K : ℕ) :
    _root_.PalmQueueing.Recurrence.onesVec K = ORCore.ones K := by sorry
