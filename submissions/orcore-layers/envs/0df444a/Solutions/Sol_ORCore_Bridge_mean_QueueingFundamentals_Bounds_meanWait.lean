-- Prove2me | solution 1 for ORCore.Bridge.mean.QueueingFundamentals_Bounds_meanWait

import Mathlib
import Definitions.Def_QueueingFundamentals_Bounds_GG1
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory Filter Topology

theorem solution (ν : Measure ℝ) :
    _root_.QueueingFundamentals.Bounds.meanWait ν = ORCore.mean ν :=
  rfl
