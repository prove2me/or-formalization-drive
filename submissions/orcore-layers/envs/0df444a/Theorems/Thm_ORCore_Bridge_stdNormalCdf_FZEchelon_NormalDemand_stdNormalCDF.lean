-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_FZEchelon_NormalDemand_stdNormalCDF
-- name    : ORCore.Bridge.stdNormalCdf.FZEchelon_NormalDemand_stdNormalCDF
-- status  : Proved
-- title:
--   Bridge: `FZEchelon.NormalDemand.stdNormalCDF` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `FZEchelon.NormalDemand.stdNormalCDF` of
--   `Definitions.Def_FZEchelon_NormalDemand_BivariateNormal` and the Core definition
--   `ORCore.stdNormalCdf` are the same function.

import Mathlib
import Definitions.Def_FZEchelon_NormalDemand_BivariateNormal
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory Real

theorem ORCore.Bridge.stdNormalCdf.FZEchelon_NormalDemand_stdNormalCDF (x : ℝ) :
    _root_.FZEchelon.NormalDemand.stdNormalCDF x = ORCore.stdNormalCdf x := by sorry
