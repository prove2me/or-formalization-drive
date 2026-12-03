-- Graph-refinement submission | Definitions.Def_ORCore_Inventory
-- name    : ORCore_Inventory
-- status  : Definition
-- title:
--   Single-item inventory dynamics, base-stock orders and holding-backorder cost
-- statement:
--   With inventory level $x$, order $q$ and demand $d$: under backordering the next level is $x + q -
--   d$, under lost sales it is $(x + q - d)^+$. A base-stock policy with level $S$ orders $(S - x)^+$.
--   The period cost of ending level $y$ is $h y^+ + b y^-$.

import Mathlib

namespace ORCore.Inventory

/-- Next inventory level when unmet demand is backordered. -/
def nextBackorder (x q d : ℝ) : ℝ := x + q - d

/-- Next inventory level when unmet demand is lost. -/
def nextLostSales (x q d : ℝ) : ℝ := max (x + q - d) 0

/-- The order of a base-stock (order-up-to) policy with level `S` at inventory level `x`. -/
def baseStockOrder (S x : ℝ) : ℝ := max (S - x) 0

/-- Holding and backorder cost `h * y⁺ + b * y⁻` of the ending inventory level `y`. -/
def holdingBackorderCost (h b y : ℝ) : ℝ := h * max y 0 + b * max (-y) 0

end ORCore.Inventory
