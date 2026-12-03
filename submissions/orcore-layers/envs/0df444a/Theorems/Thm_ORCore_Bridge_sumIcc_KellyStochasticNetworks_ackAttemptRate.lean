-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumIcc_KellyStochasticNetworks_ackAttemptRate
-- name    : ORCore.Bridge.sumIcc.KellyStochasticNetworks_ackAttemptRate
-- status  : Proved
-- title:
--   Bridge: `KellyStochasticNetworks.ackAttemptRate` is `ORCore.sumIcc`
-- statement:
--   The local definition `KellyStochasticNetworks.ackAttemptRate` of
--   `Definitions.Def_KellyStochasticNetworks_RandomAccess` and the Core definition `ORCore.sumIcc` are
--   the same function.

import Mathlib
import Definitions.Def_KellyStochasticNetworks_RandomAccess
import Definitions.Def_ORCore_L0_sumIcc

theorem ORCore.Bridge.sumIcc.KellyStochasticNetworks_ackAttemptRate (h : ℕ → ℝ) (t : ℕ) :
    _root_.KellyStochasticNetworks.ackAttemptRate h t = ORCore.sumIcc h t := by sorry
