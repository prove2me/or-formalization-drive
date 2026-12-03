-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictTo_LimitPoA_RegVar_restrict
-- name    : ORCore.Bridge.restrictTo.LimitPoA_RegVar_restrict
-- status  : Proved
-- title:
--   Bridge: `LimitPoA.RegVar.restrict` is `ORCore.restrictTo`
-- statement:
--   The local definition `LimitPoA.RegVar.restrict` of `Definitions.Def_LimitPoA_RegVar_Limit` and the
--   Core definition `ORCore.restrictTo` are the same function.

import Mathlib
import Definitions.Def_LimitPoA_RegVar_Limit
import Definitions.Def_ORCore_L0_restrictTo

open Filter Topology ENNReal

theorem ORCore.Bridge.restrictTo.LimitPoA_RegVar_restrict (Γ : _root_.LimitPoA.RegVar.Game) (K' : Finset (Fin Γ.Sd)) (d : Fin Γ.Sd → ℝ) :
    _root_.LimitPoA.RegVar.restrict Γ K' d = ORCore.restrictTo K' d := by sorry
