-- Prove2me | solution 1 for ORCore.Bridge.total.LimitPoA_RegVar_totalDemand

import Mathlib
import Definitions.Def_LimitPoA_RegVar_Model
import Definitions.Def_ORCore_L0_total

open Filter Topology

theorem solution (Γ : _root_.LimitPoA.RegVar.Game) (d : Fin Γ.Sd → ℝ) :
    _root_.LimitPoA.RegVar.totalDemand Γ d = ORCore.total d :=
  rfl
