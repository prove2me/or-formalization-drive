-- Prove2me | solution 1 for ORCore.Bridge.stdNormalPdf.FZEchelon_NormalDemand_stdNormalPDF

import Mathlib
import Definitions.Def_FZEchelon_NormalDemand_BivariateNormal
import Definitions.Def_ORCore_L0_stdNormalPdf

open MeasureTheory ProbabilityTheory Real

theorem solution (x : ℝ) :
    _root_.FZEchelon.NormalDemand.stdNormalPDF x = ORCore.stdNormalPdf x :=
  rfl
