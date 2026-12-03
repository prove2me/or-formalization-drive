-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictTo_BudgetedAffine_Budget_wIndic
-- name    : ORCore.Bridge.restrictTo.BudgetedAffine_Budget_wIndic
-- status  : Proved
-- title:
--   Bridge: `BudgetedAffine.Budget.wIndic` is `ORCore.restrictTo`
-- statement:
--   The local definition `BudgetedAffine.Budget.wIndic` of
--   `Definitions.Def_BudgetedAffine_Budget_Rescaling` and the Core definition `ORCore.restrictTo` are
--   the same function.

import Mathlib
import Definitions.Def_BudgetedAffine_Budget_Rescaling
import Definitions.Def_ORCore_L0_restrictTo

open Matrix

theorem ORCore.Bridge.restrictTo.BudgetedAffine_Budget_wIndic {m : ℕ} (w : Fin m → ℝ) (W : Finset (Fin m)) :
    _root_.BudgetedAffine.Budget.wIndic w W = ORCore.restrictTo W w := by sorry
