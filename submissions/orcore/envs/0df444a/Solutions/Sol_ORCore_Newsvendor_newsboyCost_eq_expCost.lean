-- Prove2me | solution 1 for ORCore.Newsvendor.newsboyCost_eq_expCost

import Mathlib
import Definitions.Def_InventoryControl_newsboy
import Definitions.Def_ORCore_Newsvendor

theorem solution
    (co cu m s S : ℝ) :
    InventoryControl.newsboyCost co cu m s S =
      ORCore.Newsvendor.expCost co cu (InventoryControl.newsboyDemand m s) S := by
  exact rfl
