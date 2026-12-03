-- Prove2me | solution 1 for ORCore.Bridge.stdNormalQuantile.WorstCaseVaR_Entropy_normalQuantile

import Mathlib
import Definitions.Def_WorstCaseVaR_Entropy_Basic
import Definitions.Def_ORCore_L1_stdNormalQuantile

open MeasureTheory ProbabilityTheory

theorem solution (p : ℝ) :
    _root_.WorstCaseVaR.Entropy.normalQuantile p = ORCore.stdNormalQuantile p :=
  rfl
