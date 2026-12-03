-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.SysRiskPortfolio_CoER_Phi

import Mathlib
import Definitions.Def_SysRiskPortfolio_CoER_GaussianRisk
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.SysRiskPortfolio.CoER.Phi x = ORCore.stdNormalCdf x :=
  rfl
