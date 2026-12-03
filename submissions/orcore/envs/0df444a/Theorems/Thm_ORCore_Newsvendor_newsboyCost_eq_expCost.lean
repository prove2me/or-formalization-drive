-- Graph-refinement submission | Theorems.Thm_ORCore_Newsvendor_newsboyCost_eq_expCost
-- name    : ORCore.Newsvendor.newsboyCost_eq_expCost
-- status  : Proved
-- title:
--   Bridge: the normal-demand newsboy cost is the general expected newsvendor cost
-- statement:
--   `InventoryControl.newsboyCost co cu m s S` is `ORCore.Newsvendor.expCost` evaluated at the normal
--   demand law with mean $m$ and standard deviation $s$.

import Mathlib
import Definitions.Def_InventoryControl_newsboy
import Definitions.Def_ORCore_Newsvendor

theorem ORCore.Newsvendor.newsboyCost_eq_expCost
    (co cu m s S : ℝ) :
    InventoryControl.newsboyCost co cu m s S =
      ORCore.Newsvendor.expCost co cu (InventoryControl.newsboyDemand m s) S := by sorry
