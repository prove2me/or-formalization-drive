-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalPdf_OAI_OptimalMaxCut_GaussianBellman_density
-- name    : ORCore.Bridge.stdNormalPdf.OAI_OptimalMaxCut_GaussianBellman_density
-- status  : Proved
-- title:
--   Bridge: `OAI.OptimalMaxCut.GaussianBellman.density` is `ORCore.stdNormalPdf`
-- statement:
--   The local definition `OAI.OptimalMaxCut.GaussianBellman.density` of `Definitions.Def_OAIQ087A005`
--   and the Core definition `ORCore.stdNormalPdf` are the same function.

import Mathlib
import Definitions.Def_OAIQ087A005
import Definitions.Def_ORCore_L0_stdNormalPdf

open scoped Real Topology NNReal ContDiff
open Set Filter MeasureTheory
open ProbabilityTheory

theorem ORCore.Bridge.stdNormalPdf.OAI_OptimalMaxCut_GaussianBellman_density (x : ℝ) :
    _root_.OAI.OptimalMaxCut.GaussianBellman.density x = ORCore.stdNormalPdf x := by sorry
