-- Prove2me | solution 1 for ORCore.Bridge.stdNormalPdf.OAI_OptimalMaxCut_GaussianBellman_density

import Mathlib
import Definitions.Def_OAIQ087A005
import Definitions.Def_ORCore_L0_stdNormalPdf

open scoped Real Topology NNReal ContDiff
open Set Filter MeasureTheory
open ProbabilityTheory

theorem solution (x : ℝ) :
    _root_.OAI.OptimalMaxCut.GaussianBellman.density x = ORCore.stdNormalPdf x :=
  rfl
