-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.FZEchelon_NormalDemand_stdNormalCDF

import Mathlib
import Definitions.Def_FZEchelon_NormalDemand_BivariateNormal
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory Real

theorem solution (x : ℝ) :
    _root_.FZEchelon.NormalDemand.stdNormalCDF x = ORCore.stdNormalCdf x :=
  rfl
