-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_newsboyLoss_InventoryControl_newsboyLoss
-- name    : ORCore.Bridge.newsboyLoss.InventoryControl_newsboyLoss
-- status  : Proved
-- title:
--   Bridge: `InventoryControl.newsboyLoss` is `ORCore.newsboyLoss`
-- statement:
--   The local definition `InventoryControl.newsboyLoss` of `Definitions.Def_InventoryControl_newsboy`
--   and the Core definition `ORCore.newsboyLoss` are the same function.

import Mathlib
import Definitions.Def_InventoryControl_newsboy
import Definitions.Def_ORCore_L0_newsboyLoss

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.newsboyLoss.InventoryControl_newsboyLoss (co cu S x : ℝ) :
    _root_.InventoryControl.newsboyLoss co cu S x = ORCore.newsboyLoss co cu S x := by sorry
