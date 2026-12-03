-- Prove2me | solution 1 for ORCore.Bridge.binaryKL.InventoryBounds_binaryKL

import Mathlib
import Definitions.Def_InventoryBounds_StationaryValuation
import Definitions.Def_ORCore_L0_binaryKL

open MeasureTheory ProbabilityTheory
open scoped BigOperators

theorem solution (p q : ℝ) :
    _root_.InventoryBounds.binaryKL p q = ORCore.binaryKL p q :=
  rfl
