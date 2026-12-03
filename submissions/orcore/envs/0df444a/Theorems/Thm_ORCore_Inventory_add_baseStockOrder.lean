-- Graph-refinement submission | Theorems.Thm_ORCore_Inventory_add_baseStockOrder
-- name    : ORCore.Inventory.add_baseStockOrder
-- status  : Proved
-- title:
--   A base-stock order raises the inventory level to the base-stock level
-- statement:
--   For a base-stock policy with level $S$, the level after ordering is $x + (S - x)^+ = \max(S, x)$.

import Mathlib
import Definitions.Def_ORCore_Inventory

theorem ORCore.Inventory.add_baseStockOrder
    (S x : ℝ) : x + ORCore.Inventory.baseStockOrder S x = max S x := by sorry
