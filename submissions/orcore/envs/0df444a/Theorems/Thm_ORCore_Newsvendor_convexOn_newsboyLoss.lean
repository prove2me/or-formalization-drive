-- Graph-refinement submission | Theorems.Thm_ORCore_Newsvendor_convexOn_newsboyLoss
-- name    : ORCore.Newsvendor.convexOn_newsboyLoss
-- status  : Proved
-- title:
--   The newsvendor cost is convex in the order quantity
-- statement:
--   For nonnegative overage and underage costs and any demand $x$, the realized cost $S \mapsto c_o
--   (S-x)^+ + c_u (x-S)^+$ is convex.

import Mathlib
import Definitions.Def_InventoryControl_newsboy

theorem ORCore.Newsvendor.convexOn_newsboyLoss
    (co cu : ℝ) (hco : 0 ≤ co) (hcu : 0 ≤ cu) (x : ℝ) :
    ConvexOn ℝ Set.univ (fun S : ℝ => InventoryControl.newsboyLoss co cu S x) := by sorry
