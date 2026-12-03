-- Prove2me | solution 1 for ORCore.Bridge.newsboyLoss.InventoryControl_newsboyLoss

import Mathlib
import Definitions.Def_InventoryControl_newsboy
import Definitions.Def_ORCore_L0_newsboyLoss

open MeasureTheory ProbabilityTheory

theorem solution (co cu S x : ℝ) :
    _root_.InventoryControl.newsboyLoss co cu S x = ORCore.newsboyLoss co cu S x :=
  rfl
