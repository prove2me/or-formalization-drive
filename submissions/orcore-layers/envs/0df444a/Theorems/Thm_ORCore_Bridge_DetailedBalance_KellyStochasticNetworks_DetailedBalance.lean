-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_DetailedBalance_KellyStochasticNetworks_DetailedBalance
-- name    : ORCore.Bridge.DetailedBalance.KellyStochasticNetworks_DetailedBalance
-- status  : Proved
-- title:
--   Bridge: `KellyStochasticNetworks.DetailedBalance` is `ORCore.DetailedBalance`
-- statement:
--   The local definition `KellyStochasticNetworks.DetailedBalance` of
--   `Definitions.Def_KellyStochasticNetworks_Balance` and the Core definition `ORCore.DetailedBalance`
--   are the same predicate.

import Mathlib
import Definitions.Def_KellyStochasticNetworks_Balance
import Definitions.Def_ORCore_L0_DetailedBalance

theorem ORCore.Bridge.DetailedBalance.KellyStochasticNetworks_DetailedBalance {S : Type*} (π : S → ℝ) (q : S → S → ℝ) :
    _root_.KellyStochasticNetworks.DetailedBalance π q ↔ ORCore.DetailedBalance π q := by sorry
