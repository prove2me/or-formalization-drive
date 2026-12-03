-- Prove2me | solution 1 for ORCore.Bridge.sumIcc.BellWilliams2001_ThresholdPolicy_partialSum

import Mathlib
import Definitions.Def_BellWilliams2001_ThresholdPolicy_Paths
import Definitions.Def_ORCore_L0_sumIcc

open MeasureTheory Filter Topology
open scoped ENNReal

theorem solution (x : ℕ → ℝ) (n : ℕ) :
    _root_.BellWilliams2001.ThresholdPolicy.partialSum x n = ORCore.sumIcc x n :=
  rfl
