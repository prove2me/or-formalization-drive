-- Prove2me | solution 1 for ORCore.Bridge.ones.PalmQueueing_Recurrence_onesVec

import Mathlib
import Definitions.Def_PalmQueueing_Recurrence_MonotoneHomogeneous
import Definitions.Def_ORCore_L0_ones

open MeasureTheory Filter Topology

theorem solution (K : ℕ) :
    _root_.PalmQueueing.Recurrence.onesVec K = ORCore.ones K :=
  rfl
