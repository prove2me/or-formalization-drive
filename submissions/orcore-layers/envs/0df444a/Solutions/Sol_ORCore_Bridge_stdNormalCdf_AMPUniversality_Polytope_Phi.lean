-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.AMPUniversality_Polytope_Phi

import Mathlib
import Definitions.Def_AMPUniversality_Polytope_Curve
import Definitions.Def_ORCore_L0_stdNormalCdf

theorem solution (x : ℝ) :
    _root_.AMPUniversality.Polytope.Phi x = ORCore.stdNormalCdf x :=
  rfl
