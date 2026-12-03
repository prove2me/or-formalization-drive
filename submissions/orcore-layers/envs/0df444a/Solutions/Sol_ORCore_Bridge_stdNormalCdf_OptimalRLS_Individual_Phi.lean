-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.OptimalRLS_Individual_Phi

import Mathlib
import Definitions.Def_OptimalRLS_Individual_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory
open scoped InnerProductSpace ENNReal

theorem solution (x : ℝ) :
    _root_.OptimalRLS.Individual.Phi x = ORCore.stdNormalCdf x :=
  rfl
