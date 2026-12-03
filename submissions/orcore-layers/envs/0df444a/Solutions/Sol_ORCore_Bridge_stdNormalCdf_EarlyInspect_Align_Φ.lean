-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.EarlyInspect_Align_Φ

import Mathlib
import Definitions.Def_EarlyInspect_Align_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.EarlyInspect.Align.Φ x = ORCore.stdNormalCdf x :=
  rfl
