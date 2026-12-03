-- Prove2me | solution 1 for ORCore.Bridge.mean.SupplyChainTheory_meanDemand

import Mathlib
import Definitions.Def_SupplyChainTheory_contracts
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory

theorem solution (D : Measure ℝ) :
    _root_.SupplyChainTheory.meanDemand D = ORCore.mean D :=
  rfl
