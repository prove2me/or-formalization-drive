-- Prove2me | solution 1 for ORCore.Bridge.IsTimeChange.NetTraffic_PoissonFBM_IsTimeChange

import Mathlib
import Definitions.Def_NetTraffic_PoissonFBM_Setting
import Definitions.Def_ORCore_L0_IsTimeChange

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem solution (l : NNReal → NNReal) :
    _root_.NetTraffic.PoissonFBM.IsTimeChange l ↔ ORCore.IsTimeChange l :=
  Iff.rfl
