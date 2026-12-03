-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.PreorderADI_Correlation_stdNormalCdf

import Mathlib
import Definitions.Def_PreorderADI_Correlation_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.PreorderADI.Correlation.stdNormalCdf x = ORCore.stdNormalCdf x :=
  rfl
