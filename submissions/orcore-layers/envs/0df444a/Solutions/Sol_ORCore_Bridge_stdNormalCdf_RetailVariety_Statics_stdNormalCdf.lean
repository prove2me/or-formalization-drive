-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.RetailVariety_Statics_stdNormalCdf

import Mathlib
import Definitions.Def_RetailVariety_Statics_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.RetailVariety.Statics.stdNormalCdf x = ORCore.stdNormalCdf x :=
  rfl
