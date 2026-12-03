-- Prove2me | solution 1 for ORCore.Bridge.mean.PoolOrNot_Moderate_meanPWT

import Mathlib
import Definitions.Def_PoolOrNot_Moderate_Waiting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory
open scoped Classical

theorem solution (W : Measure ℝ) :
    _root_.PoolOrNot.Moderate.meanPWT W = ORCore.mean W :=
  rfl
