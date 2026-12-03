-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.CostlySeeding_EdgeQuery_bitW

import Mathlib
import Definitions.Def_CostlySeeding_EdgeQuery_Algorithm
import Definitions.Def_ORCore_L0_bernWeight

theorem solution (p : ℝ) (b : Bool) :
    _root_.CostlySeeding.EdgeQuery.bitW p b = ORCore.bernWeight p b :=
  rfl
