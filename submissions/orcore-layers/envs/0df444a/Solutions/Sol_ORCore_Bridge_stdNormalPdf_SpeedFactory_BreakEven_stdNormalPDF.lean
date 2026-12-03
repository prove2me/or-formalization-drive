-- Prove2me | solution 1 for ORCore.Bridge.stdNormalPdf.SpeedFactory_BreakEven_stdNormalPDF

import Mathlib
import Definitions.Def_SpeedFactory_BreakEven_Model
import Definitions.Def_ORCore_L0_stdNormalPdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.SpeedFactory.BreakEven.stdNormalPDF x = ORCore.stdNormalPdf x :=
  rfl
