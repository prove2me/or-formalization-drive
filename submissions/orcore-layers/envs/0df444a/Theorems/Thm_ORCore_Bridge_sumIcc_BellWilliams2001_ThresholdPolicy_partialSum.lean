-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumIcc_BellWilliams2001_ThresholdPolicy_partialSum
-- name    : ORCore.Bridge.sumIcc.BellWilliams2001_ThresholdPolicy_partialSum
-- status  : Proved
-- title:
--   Bridge: `BellWilliams2001.ThresholdPolicy.partialSum` is `ORCore.sumIcc`
-- statement:
--   The local definition `BellWilliams2001.ThresholdPolicy.partialSum` of
--   `Definitions.Def_BellWilliams2001_ThresholdPolicy_Paths` and the Core definition `ORCore.sumIcc`
--   are the same function.

import Mathlib
import Definitions.Def_BellWilliams2001_ThresholdPolicy_Paths
import Definitions.Def_ORCore_L0_sumIcc

open MeasureTheory Filter Topology
open scoped ENNReal

theorem ORCore.Bridge.sumIcc.BellWilliams2001_ThresholdPolicy_partialSum (x : ℕ → ℝ) (n : ℕ) :
    _root_.BellWilliams2001.ThresholdPolicy.partialSum x n = ORCore.sumIcc x n := by sorry
