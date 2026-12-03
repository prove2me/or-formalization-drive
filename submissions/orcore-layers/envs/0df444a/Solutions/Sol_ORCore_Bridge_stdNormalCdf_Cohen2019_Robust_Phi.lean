-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.Cohen2019_Robust_Phi

import Mathlib
import Definitions.Def_Cohen2019_Robust_Phi
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem solution (t : ℝ) :
    _root_.Cohen2019.Robust.Phi t = ORCore.stdNormalCdf t :=
  rfl
