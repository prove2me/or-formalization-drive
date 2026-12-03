-- Prove2me | solution 1 for ORCore.Bridge.mean.GIGnBounds_Tail_mean

import Mathlib
import Definitions.Def_GIGnBounds_Tail_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory Filter Topology

theorem solution (μ : Measure ℝ) :
    _root_.GIGnBounds.Tail.mean μ = ORCore.mean μ :=
  rfl
