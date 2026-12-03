-- Prove2me | solution 1 for ORCore.Bridge.restrictTo.LimitPoA_RegVar_restrict

import Mathlib
import Definitions.Def_LimitPoA_RegVar_Limit
import Definitions.Def_ORCore_L0_restrictTo

open Filter Topology ENNReal

theorem solution (Γ : _root_.LimitPoA.RegVar.Game) (K' : Finset (Fin Γ.Sd)) (d : Fin Γ.Sd → ℝ) :
    _root_.LimitPoA.RegVar.restrict Γ K' d = ORCore.restrictTo K' d :=
  rfl
