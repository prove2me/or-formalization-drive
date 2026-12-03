-- Prove2me | solution 1 for ORCore.Bridge.stdNormalPdf.OAI_UniformSparsestCut_GaussianCDF_φ

import Mathlib
import Definitions.Def_OAIQWUS000
import Definitions.Def_ORCore_L0_stdNormalPdf

open scoped BigOperators Topology NNReal RealInnerProductSpace InnerProductSpace Matrix ContDiff ENNReal
open MeasureTheory ProbabilityTheory Set Filter Matrix

theorem solution (x : ℝ) :
    _root_.OAI.UniformSparsestCut.GaussianCDF.φ x = ORCore.stdNormalPdf x :=
  rfl
