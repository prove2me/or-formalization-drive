-- Prove2me | solution 1 for ORCore.Bridge.finBelow.RetailVariety_Structure_popularSet

import Mathlib
import Definitions.Def_RetailVariety_Structure_Model
import Definitions.Def_ORCore_L0_finBelow

open MeasureTheory ProbabilityTheory

theorem solution (n i : ℕ) :
    _root_.RetailVariety.Structure.popularSet n i = ORCore.finBelow n i :=
  rfl
