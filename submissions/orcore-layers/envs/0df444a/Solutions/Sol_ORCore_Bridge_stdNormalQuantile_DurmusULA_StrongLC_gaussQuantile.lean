-- Prove2me | solution 1 for ORCore.Bridge.stdNormalQuantile.DurmusULA_StrongLC_gaussQuantile

import Mathlib
import Definitions.Def_DurmusULA_StrongLC_Model
import Definitions.Def_ORCore_L1_stdNormalQuantile

open MeasureTheory ProbabilityTheory
open scoped NNReal ENNReal RealInnerProductSpace

theorem solution (u : ℝ) :
    _root_.DurmusULA.StrongLC.gaussQuantile u = ORCore.stdNormalQuantile u :=
  rfl
