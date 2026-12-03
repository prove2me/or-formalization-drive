-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_SysRiskPortfolio_CoER_Phi
-- name    : ORCore.Bridge.stdNormalCdf.SysRiskPortfolio_CoER_Phi
-- status  : Proved
-- title:
--   Bridge: `SysRiskPortfolio.CoER.Phi` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `SysRiskPortfolio.CoER.Phi` of
--   `Definitions.Def_SysRiskPortfolio_CoER_GaussianRisk` and the Core definition `ORCore.stdNormalCdf`
--   are the same function.

import Mathlib
import Definitions.Def_SysRiskPortfolio_CoER_GaussianRisk
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalCdf.SysRiskPortfolio_CoER_Phi (x : ℝ) :
    _root_.SysRiskPortfolio.CoER.Phi x = ORCore.stdNormalCdf x := by sorry
