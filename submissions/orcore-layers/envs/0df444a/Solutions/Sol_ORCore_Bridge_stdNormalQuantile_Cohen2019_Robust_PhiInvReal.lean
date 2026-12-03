-- Prove2me | solution 1 for ORCore.Bridge.stdNormalQuantile.Cohen2019_Robust_PhiInvReal

import Mathlib
import Definitions.Def_Cohen2019_Robust_Phi
import Definitions.Def_ORCore_L1_stdNormalQuantile

open MeasureTheory ProbabilityTheory

theorem solution (p : ℝ) :
    _root_.Cohen2019.Robust.PhiInvReal p = ORCore.stdNormalQuantile p :=
  rfl
