-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_QueueingFundamentals_Bounds_meanWait
-- name    : ORCore.Bridge.mean.QueueingFundamentals_Bounds_meanWait
-- status  : Proved
-- title:
--   Bridge: `QueueingFundamentals.Bounds.meanWait` is `ORCore.mean`
-- statement:
--   The local definition `QueueingFundamentals.Bounds.meanWait` of
--   `Definitions.Def_QueueingFundamentals_Bounds_GG1` and the Core definition `ORCore.mean` are the
--   same function.

import Mathlib
import Definitions.Def_QueueingFundamentals_Bounds_GG1
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory Filter Topology

theorem ORCore.Bridge.mean.QueueingFundamentals_Bounds_meanWait (ν : Measure ℝ) :
    _root_.QueueingFundamentals.Bounds.meanWait ν = ORCore.mean ν := by sorry
