-- Prove2me | solution 1 for ORCore.Bridge.mean.NetTraffic_OnOffStable_mean

import Mathlib
import Definitions.Def_NetTraffic_OnOffStable_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem solution (F : Measure ℝ) :
    _root_.NetTraffic.OnOffStable.mean F = ORCore.mean F :=
  rfl
