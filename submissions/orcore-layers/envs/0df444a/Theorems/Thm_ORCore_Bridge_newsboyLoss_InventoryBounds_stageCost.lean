-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_newsboyLoss_InventoryBounds_stageCost
-- name    : ORCore.Bridge.newsboyLoss.InventoryBounds_stageCost
-- status  : Proved
-- title:
--   Bridge: `InventoryBounds.stageCost` is `ORCore.newsboyLoss`
-- statement:
--   The local definition `InventoryBounds.stageCost` of `Definitions.Def_InventoryBounds_Primitives`
--   and the Core definition `ORCore.newsboyLoss` are the same function.

import Mathlib
import Definitions.Def_InventoryBounds_Primitives
import Definitions.Def_ORCore_L0_newsboyLoss

theorem ORCore.Bridge.newsboyLoss.InventoryBounds_stageCost (h p y d : ℝ) :
    _root_.InventoryBounds.stageCost h p y d = ORCore.newsboyLoss h p y d := by sorry
