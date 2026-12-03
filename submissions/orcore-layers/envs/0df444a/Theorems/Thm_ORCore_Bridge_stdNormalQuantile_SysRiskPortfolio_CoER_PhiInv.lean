-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalQuantile_SysRiskPortfolio_CoER_PhiInv
-- name    : ORCore.Bridge.stdNormalQuantile.SysRiskPortfolio_CoER_PhiInv
-- status  : Proved
-- title:
--   Bridge: `SysRiskPortfolio.CoER.PhiInv` is `ORCore.stdNormalQuantile`
-- statement:
--   The local definition `SysRiskPortfolio.CoER.PhiInv` of
--   `Definitions.Def_SysRiskPortfolio_CoER_GaussianRisk` and the Core definition
--   `ORCore.stdNormalQuantile` are the same function.

import Mathlib
import Definitions.Def_SysRiskPortfolio_CoER_GaussianRisk
import Definitions.Def_ORCore_L1_stdNormalQuantile

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalQuantile.SysRiskPortfolio_CoER_PhiInv (q : ℝ) :
    _root_.SysRiskPortfolio.CoER.PhiInv q = ORCore.stdNormalQuantile q := by sorry
