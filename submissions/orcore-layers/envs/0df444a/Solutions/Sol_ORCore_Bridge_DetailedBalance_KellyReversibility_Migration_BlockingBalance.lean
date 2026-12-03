-- Prove2me | solution 1 for ORCore.Bridge.DetailedBalance.KellyReversibility_Migration_BlockingBalance

import Mathlib
import Definitions.Def_KellyReversibility_Migration_BlockingRates
import Definitions.Def_ORCore_L0_DetailedBalance

theorem solution {J : ℕ} (lam : Fin J → Fin J → ℝ) (α : Fin J → ℝ) :
    _root_.KellyReversibility.Migration.BlockingBalance lam α ↔ ORCore.DetailedBalance α lam :=
  Iff.rfl
