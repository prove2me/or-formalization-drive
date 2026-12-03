-- Prove2me | solution 1 for ORCore.Bridge.stdNormalPdf.SysRiskPortfolio_CoER_phi

import Mathlib
import Definitions.Def_SysRiskPortfolio_CoER_GaussianRisk
import Definitions.Def_ORCore_L0_stdNormalPdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.SysRiskPortfolio.CoER.phi x = ORCore.stdNormalPdf x :=
  rfl
