-- Prove2me | solution 1 for ORCore.Bridge.IsTimeChange.PuhaWardFluid_Limit_IsTimeChange

import Mathlib
import Definitions.Def_PuhaWardFluid_Limit_Paths
import Definitions.Def_ORCore_L0_IsTimeChange

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem solution (l : NNReal → NNReal) :
    _root_.PuhaWardFluid.Limit.IsTimeChange l ↔ ORCore.IsTimeChange l :=
  Iff.rfl
