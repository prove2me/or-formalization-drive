-- Prove2me | solution 1 for ORCore.Bridge.ones.SysRiskPortfolio_CoER_ones

import Mathlib
import Definitions.Def_SysRiskPortfolio_CoER_Optimizer
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem solution (n : ℕ) :
    _root_.SysRiskPortfolio.CoER.ones n = ORCore.ones n :=
  rfl
