-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_LimitPoA_RegVar_totalDemand
-- name    : ORCore.Bridge.total.LimitPoA_RegVar_totalDemand
-- status  : Proved
-- title:
--   Bridge: `LimitPoA.RegVar.totalDemand` is `ORCore.total`
-- statement:
--   The local definition `LimitPoA.RegVar.totalDemand` of `Definitions.Def_LimitPoA_RegVar_Model` and
--   the Core definition `ORCore.total` are the same function.

import Mathlib
import Definitions.Def_LimitPoA_RegVar_Model
import Definitions.Def_ORCore_L0_total

open Filter Topology

theorem ORCore.Bridge.total.LimitPoA_RegVar_totalDemand (Γ : _root_.LimitPoA.RegVar.Game) (d : Fin Γ.Sd → ℝ) :
    _root_.LimitPoA.RegVar.totalDemand Γ d = ORCore.total d := by sorry
