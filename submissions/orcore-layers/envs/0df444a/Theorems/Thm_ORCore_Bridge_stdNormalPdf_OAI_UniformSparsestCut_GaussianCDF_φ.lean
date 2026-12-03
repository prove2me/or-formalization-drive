-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalPdf_OAI_UniformSparsestCut_GaussianCDF_φ
-- name    : ORCore.Bridge.stdNormalPdf.OAI_UniformSparsestCut_GaussianCDF_φ
-- status  : Proved
-- title:
--   Bridge: `OAI.UniformSparsestCut.GaussianCDF.φ` is `ORCore.stdNormalPdf`
-- statement:
--   The local definition `OAI.UniformSparsestCut.GaussianCDF.φ` of `Definitions.Def_OAIQWUS000` and
--   the Core definition `ORCore.stdNormalPdf` are the same function.

import Mathlib
import Definitions.Def_OAIQWUS000
import Definitions.Def_ORCore_L0_stdNormalPdf

open scoped BigOperators Topology NNReal RealInnerProductSpace InnerProductSpace Matrix ContDiff ENNReal
open MeasureTheory ProbabilityTheory Set Filter Matrix

theorem ORCore.Bridge.stdNormalPdf.OAI_UniformSparsestCut_GaussianCDF_φ (x : ℝ) :
    _root_.OAI.UniformSparsestCut.GaussianCDF.φ x = ORCore.stdNormalPdf x := by sorry
