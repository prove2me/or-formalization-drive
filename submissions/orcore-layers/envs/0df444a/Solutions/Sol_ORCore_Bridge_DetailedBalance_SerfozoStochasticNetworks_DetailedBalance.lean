-- Prove2me | solution 1 for ORCore.Bridge.DetailedBalance.SerfozoStochasticNetworks_DetailedBalance

import Mathlib
import Definitions.Def_SerfozoStochasticNetworks_Reversible
import Definitions.Def_ORCore_L0_DetailedBalance

theorem solution {E : Type*} (q : E → E → ℝ) (π : E → ℝ) :
    _root_.SerfozoStochasticNetworks.DetailedBalance q π ↔ ORCore.DetailedBalance π q :=
  Iff.rfl
