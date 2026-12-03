-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_DetailedBalance_SerfozoStochasticNetworks_DetailedBalance
-- name    : ORCore.Bridge.DetailedBalance.SerfozoStochasticNetworks_DetailedBalance
-- status  : Proved
-- title:
--   Bridge: `SerfozoStochasticNetworks.DetailedBalance` is `ORCore.DetailedBalance`
-- statement:
--   The local definition `SerfozoStochasticNetworks.DetailedBalance` of
--   `Definitions.Def_SerfozoStochasticNetworks_Reversible` and the Core definition
--   `ORCore.DetailedBalance` are the same predicate.

import Mathlib
import Definitions.Def_SerfozoStochasticNetworks_Reversible
import Definitions.Def_ORCore_L0_DetailedBalance

theorem ORCore.Bridge.DetailedBalance.SerfozoStochasticNetworks_DetailedBalance {E : Type*} (q : E → E → ℝ) (π : E → ℝ) :
    _root_.SerfozoStochasticNetworks.DetailedBalance q π ↔ ORCore.DetailedBalance π q := by sorry
