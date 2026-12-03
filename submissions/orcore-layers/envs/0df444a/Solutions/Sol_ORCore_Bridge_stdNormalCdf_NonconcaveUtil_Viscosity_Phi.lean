-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.NonconcaveUtil_Viscosity_Phi

import Mathlib
import Definitions.Def_NonconcaveUtil_Viscosity_Solution
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem solution (x : ℝ) :
    _root_.NonconcaveUtil.Viscosity.Phi x = ORCore.stdNormalCdf x :=
  rfl
