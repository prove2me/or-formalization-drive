-- Prove2me | solution 1 for ORCore.Bridge.stdNormalPdf.PreorderADI_Correlation_stdNormalPdf

import Mathlib
import Definitions.Def_PreorderADI_Correlation_Model
import Definitions.Def_ORCore_L0_stdNormalPdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.PreorderADI.Correlation.stdNormalPdf x = ORCore.stdNormalPdf x :=
  rfl
