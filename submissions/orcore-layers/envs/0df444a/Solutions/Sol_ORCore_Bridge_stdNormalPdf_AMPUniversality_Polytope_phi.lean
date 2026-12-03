-- Prove2me | solution 1 for ORCore.Bridge.stdNormalPdf.AMPUniversality_Polytope_phi

import Mathlib
import Definitions.Def_AMPUniversality_Polytope_Curve
import Definitions.Def_ORCore_L0_stdNormalPdf

theorem solution (x : ℝ) :
    _root_.AMPUniversality.Polytope.phi x = ORCore.stdNormalPdf x :=
  rfl
