-- Prove2me | solution 1 for ORCore.Bridge.DetailedBalance.KellyStochasticNetworks_DetailedBalance

import Mathlib
import Definitions.Def_KellyStochasticNetworks_Balance
import Definitions.Def_ORCore_L0_DetailedBalance

theorem solution {S : Type*} (π : S → ℝ) (q : S → S → ℝ) :
    _root_.KellyStochasticNetworks.DetailedBalance π q ↔ ORCore.DetailedBalance π q :=
  Iff.rfl
