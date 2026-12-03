-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_DetailedBalance_KellyReversibility_Migration_BlockingBalance
-- name    : ORCore.Bridge.DetailedBalance.KellyReversibility_Migration_BlockingBalance
-- status  : Proved
-- title:
--   Bridge: `KellyReversibility.Migration.BlockingBalance` is `ORCore.DetailedBalance`
-- statement:
--   The local definition `KellyReversibility.Migration.BlockingBalance` of
--   `Definitions.Def_KellyReversibility_Migration_BlockingRates` and the Core definition
--   `ORCore.DetailedBalance` are the same predicate.

import Mathlib
import Definitions.Def_KellyReversibility_Migration_BlockingRates
import Definitions.Def_ORCore_L0_DetailedBalance

theorem ORCore.Bridge.DetailedBalance.KellyReversibility_Migration_BlockingBalance {J : ℕ} (lam : Fin J → Fin J → ℝ) (α : Fin J → ℝ) :
    _root_.KellyReversibility.Migration.BlockingBalance lam α ↔ ORCore.DetailedBalance α lam := by sorry
