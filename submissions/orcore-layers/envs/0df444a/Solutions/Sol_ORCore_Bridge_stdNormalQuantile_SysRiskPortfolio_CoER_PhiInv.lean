-- Prove2me | solution 1 for ORCore.Bridge.stdNormalQuantile.SysRiskPortfolio_CoER_PhiInv

import Mathlib
import Definitions.Def_SysRiskPortfolio_CoER_GaussianRisk
import Definitions.Def_ORCore_L1_stdNormalQuantile

open MeasureTheory ProbabilityTheory

theorem solution (q : ℝ) :
    _root_.SysRiskPortfolio.CoER.PhiInv q = ORCore.stdNormalQuantile q :=
  rfl
