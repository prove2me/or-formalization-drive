-- Prove2me | solution 1 for ORCore.Bridge.mean.CachonCoord_Newsvendor_meanDemand

import Mathlib
import Definitions.Def_CachonCoord_Newsvendor_Contracts
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory

theorem solution (D : Measure ℝ) :
    _root_.CachonCoord.Newsvendor.meanDemand D = ORCore.mean D :=
  rfl
