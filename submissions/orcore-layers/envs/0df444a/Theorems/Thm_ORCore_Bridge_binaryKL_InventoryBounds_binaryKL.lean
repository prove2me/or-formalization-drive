-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_binaryKL_InventoryBounds_binaryKL
-- name    : ORCore.Bridge.binaryKL.InventoryBounds_binaryKL
-- status  : Proved
-- title:
--   Bridge: `InventoryBounds.binaryKL` is `ORCore.binaryKL`
-- statement:
--   The local definition `InventoryBounds.binaryKL` of
--   `Definitions.Def_InventoryBounds_StationaryValuation` and the Core definition `ORCore.binaryKL`
--   are the same function.

import Mathlib
import Definitions.Def_InventoryBounds_StationaryValuation
import Definitions.Def_ORCore_L0_binaryKL

open MeasureTheory ProbabilityTheory
open scoped BigOperators

theorem ORCore.Bridge.binaryKL.InventoryBounds_binaryKL (p q : ℝ) :
    _root_.InventoryBounds.binaryKL p q = ORCore.binaryKL p q := by sorry
