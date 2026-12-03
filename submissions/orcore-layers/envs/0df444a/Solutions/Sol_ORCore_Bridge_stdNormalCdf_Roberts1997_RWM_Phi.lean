-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.Roberts1997_RWM_Phi

import Mathlib
import Definitions.Def_Roberts1997_RWM_Speed
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.Roberts1997.RWM.Phi x = ORCore.stdNormalCdf x :=
  rfl
