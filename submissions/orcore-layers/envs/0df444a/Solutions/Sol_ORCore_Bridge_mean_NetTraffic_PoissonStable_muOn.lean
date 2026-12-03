-- Prove2me | solution 1 for ORCore.Bridge.mean.NetTraffic_PoissonStable_muOn

import Mathlib
import Definitions.Def_NetTraffic_PoissonStable_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem solution (Fon : Measure ℝ) :
    _root_.NetTraffic.PoissonStable.muOn Fon = ORCore.mean Fon :=
  rfl
