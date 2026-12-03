-- Prove2me | solution 1 for ORCore.Bridge.sumIcc.KellyStochasticNetworks_ackAttemptRate

import Mathlib
import Definitions.Def_KellyStochasticNetworks_RandomAccess
import Definitions.Def_ORCore_L0_sumIcc

theorem solution (h : ℕ → ℝ) (t : ℕ) :
    _root_.KellyStochasticNetworks.ackAttemptRate h t = ORCore.sumIcc h t :=
  rfl
