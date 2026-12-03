-- Prove2me | solution 1 for ORCore.Bridge.expSales.SupplyChainTheory_expSales

import Mathlib
import Definitions.Def_SupplyChainTheory_contracts
import Definitions.Def_ORCore_L0_expSales

open MeasureTheory ProbabilityTheory

theorem solution (D : Measure ℝ) (Q : ℝ) :
    _root_.SupplyChainTheory.expSales D Q = ORCore.expSales D Q :=
  rfl
