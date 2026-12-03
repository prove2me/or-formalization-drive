-- Prove2me | solution 1 for ORCore.Bridge.newsboyLoss.InventoryBounds_stageCost

import Mathlib
import Definitions.Def_InventoryBounds_Primitives
import Definitions.Def_ORCore_L0_newsboyLoss

theorem solution (h p y d : ℝ) :
    _root_.InventoryBounds.stageCost h p y d = ORCore.newsboyLoss h p y d :=
  rfl
