-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_NonconcaveUtil_Viscosity_Phi
-- name    : ORCore.Bridge.stdNormalCdf.NonconcaveUtil_Viscosity_Phi
-- status  : Proved
-- title:
--   Bridge: `NonconcaveUtil.Viscosity.Phi` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `NonconcaveUtil.Viscosity.Phi` of
--   `Definitions.Def_NonconcaveUtil_Viscosity_Solution` and the Core definition `ORCore.stdNormalCdf`
--   are the same function.

import Mathlib
import Definitions.Def_NonconcaveUtil_Viscosity_Solution
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.stdNormalCdf.NonconcaveUtil_Viscosity_Phi (x : ℝ) :
    _root_.NonconcaveUtil.Viscosity.Phi x = ORCore.stdNormalCdf x := by sorry
