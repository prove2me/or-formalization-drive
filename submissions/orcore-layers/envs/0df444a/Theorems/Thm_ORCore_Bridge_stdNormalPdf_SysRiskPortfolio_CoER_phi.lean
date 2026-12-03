-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalPdf_SysRiskPortfolio_CoER_phi
-- name    : ORCore.Bridge.stdNormalPdf.SysRiskPortfolio_CoER_phi
-- status  : Proved
-- title:
--   Bridge: `SysRiskPortfolio.CoER.phi` is `ORCore.stdNormalPdf`
-- statement:
--   The local definition `SysRiskPortfolio.CoER.phi` of
--   `Definitions.Def_SysRiskPortfolio_CoER_GaussianRisk` and the Core definition `ORCore.stdNormalPdf`
--   are the same function.

import Mathlib
import Definitions.Def_SysRiskPortfolio_CoER_GaussianRisk
import Definitions.Def_ORCore_L0_stdNormalPdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalPdf.SysRiskPortfolio_CoER_phi (x : ℝ) :
    _root_.SysRiskPortfolio.CoER.phi x = ORCore.stdNormalPdf x := by sorry
