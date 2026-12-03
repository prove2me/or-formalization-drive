-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.DurmusULA_StrongLC_Phi

import Mathlib
import Definitions.Def_DurmusULA_StrongLC_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory
open scoped NNReal ENNReal RealInnerProductSpace

theorem solution (z : ℝ) :
    _root_.DurmusULA.StrongLC.Phi z = ORCore.stdNormalCdf z :=
  rfl
