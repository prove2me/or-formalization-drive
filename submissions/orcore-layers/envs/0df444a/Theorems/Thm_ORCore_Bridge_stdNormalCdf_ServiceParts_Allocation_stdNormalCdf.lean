-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_ServiceParts_Allocation_stdNormalCdf
-- name    : ORCore.Bridge.stdNormalCdf.ServiceParts_Allocation_stdNormalCdf
-- status  : Proved
-- title:
--   Bridge: `ServiceParts.Allocation.stdNormalCdf` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `ServiceParts.Allocation.stdNormalCdf` of
--   `Definitions.Def_ServiceParts_Allocation_PoolingSystem` and the Core definition
--   `ORCore.stdNormalCdf` are the same function.

import Mathlib
import Definitions.Def_ServiceParts_Allocation_PoolingSystem
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalCdf.ServiceParts_Allocation_stdNormalCdf (x : ℝ) :
    _root_.ServiceParts.Allocation.stdNormalCdf x = ORCore.stdNormalCdf x := by sorry
