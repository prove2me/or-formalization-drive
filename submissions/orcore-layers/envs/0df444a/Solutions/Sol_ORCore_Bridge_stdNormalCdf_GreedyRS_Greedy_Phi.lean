-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.GreedyRS_Greedy_Phi

import Mathlib
import Definitions.Def_GreedyRS_Greedy_Setting
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal

theorem solution (t : ℝ) :
    _root_.GreedyRS.Greedy.Phi t = ORCore.stdNormalCdf t :=
  rfl
