-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.WorstCaseVaR_Entropy_stdNormalCDF

import Mathlib
import Definitions.Def_WorstCaseVaR_Entropy_Basic
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem solution (t : ℝ) :
    _root_.WorstCaseVaR.Entropy.stdNormalCDF t = ORCore.stdNormalCdf t :=
  rfl
