-- Prove2me | solution 1 for ORCore.Bridge.expLeftover.SupplyChainTheory_expLeftover

import Mathlib
import Definitions.Def_SupplyChainTheory_contracts
import Definitions.Def_ORCore_L0_expLeftover

open MeasureTheory ProbabilityTheory

theorem solution (D : Measure ℝ) (Q : ℝ) :
    _root_.SupplyChainTheory.expLeftover D Q = ORCore.expLeftover D Q :=
  rfl
