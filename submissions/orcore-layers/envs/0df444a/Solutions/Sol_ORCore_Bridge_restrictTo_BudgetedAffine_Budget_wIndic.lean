-- Prove2me | solution 1 for ORCore.Bridge.restrictTo.BudgetedAffine_Budget_wIndic

import Mathlib
import Definitions.Def_BudgetedAffine_Budget_Rescaling
import Definitions.Def_ORCore_L0_restrictTo

open Matrix

theorem solution {m : ℕ} (w : Fin m → ℝ) (W : Finset (Fin m)) :
    _root_.BudgetedAffine.Budget.wIndic w W = ORCore.restrictTo W w :=
  rfl
