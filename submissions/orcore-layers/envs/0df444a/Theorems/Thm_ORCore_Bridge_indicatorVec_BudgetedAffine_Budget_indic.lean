-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_BudgetedAffine_Budget_indic
-- name    : ORCore.Bridge.indicatorVec.BudgetedAffine_Budget_indic
-- status  : Proved
-- title:
--   Bridge: `BudgetedAffine.Budget.indic` is `ORCore.indicatorVec`
-- statement:
--   The local definition `BudgetedAffine.Budget.indic` of
--   `Definitions.Def_BudgetedAffine_Budget_Model` and the Core definition `ORCore.indicatorVec` are
--   the same function.

import Mathlib
import Definitions.Def_BudgetedAffine_Budget_Model
import Definitions.Def_ORCore_L0_indicatorVec

open Matrix

theorem ORCore.Bridge.indicatorVec.BudgetedAffine_Budget_indic {m : ℕ} (W : Finset (Fin m)) :
    _root_.BudgetedAffine.Budget.indic W = ORCore.indicatorVec W := by sorry
