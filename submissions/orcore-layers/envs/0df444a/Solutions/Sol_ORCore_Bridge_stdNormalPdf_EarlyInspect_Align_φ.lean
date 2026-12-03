-- Prove2me | solution 1 for ORCore.Bridge.stdNormalPdf.EarlyInspect_Align_φ

import Mathlib
import Definitions.Def_EarlyInspect_Align_Model
import Definitions.Def_ORCore_L0_stdNormalPdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.EarlyInspect.Align.φ x = ORCore.stdNormalPdf x :=
  rfl
