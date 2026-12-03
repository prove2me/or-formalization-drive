-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.BudgetedAffine_Budget_indic

import Mathlib
import Definitions.Def_BudgetedAffine_Budget_Model
import Definitions.Def_ORCore_L0_indicatorVec

open Matrix

theorem solution {m : ℕ} (W : Finset (Fin m)) :
    _root_.BudgetedAffine.Budget.indic W = ORCore.indicatorVec W :=
  rfl
