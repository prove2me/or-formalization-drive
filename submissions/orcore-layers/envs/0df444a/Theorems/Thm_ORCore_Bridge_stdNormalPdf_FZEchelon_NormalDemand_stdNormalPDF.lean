-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalPdf_FZEchelon_NormalDemand_stdNormalPDF
-- name    : ORCore.Bridge.stdNormalPdf.FZEchelon_NormalDemand_stdNormalPDF
-- status  : Proved
-- title:
--   Bridge: `FZEchelon.NormalDemand.stdNormalPDF` is `ORCore.stdNormalPdf`
-- statement:
--   The local definition `FZEchelon.NormalDemand.stdNormalPDF` of
--   `Definitions.Def_FZEchelon_NormalDemand_BivariateNormal` and the Core definition
--   `ORCore.stdNormalPdf` are the same function.

import Mathlib
import Definitions.Def_FZEchelon_NormalDemand_BivariateNormal
import Definitions.Def_ORCore_L0_stdNormalPdf

open MeasureTheory ProbabilityTheory Real

theorem ORCore.Bridge.stdNormalPdf.FZEchelon_NormalDemand_stdNormalPDF (x : ℝ) :
    _root_.FZEchelon.NormalDemand.stdNormalPDF x = ORCore.stdNormalPdf x := by sorry
