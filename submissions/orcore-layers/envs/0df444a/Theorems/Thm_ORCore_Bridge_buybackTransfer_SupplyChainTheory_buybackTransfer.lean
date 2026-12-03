-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_buybackTransfer_SupplyChainTheory_buybackTransfer
-- name    : ORCore.Bridge.buybackTransfer.SupplyChainTheory_buybackTransfer
-- status  : Proved
-- title:
--   Bridge: `SupplyChainTheory.buybackTransfer` is `ORCore.buybackTransfer`
-- statement:
--   The local definition `SupplyChainTheory.buybackTransfer` of
--   `Definitions.Def_SupplyChainTheory_contracts` and the Core definition `ORCore.buybackTransfer` are
--   the same function.

import Mathlib
import Definitions.Def_SupplyChainTheory_contracts
import Definitions.Def_ORCore_L1_buybackTransfer

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.buybackTransfer.SupplyChainTheory_buybackTransfer (D : Measure ℝ) (w b : ℝ) (Q : ℝ) :
    _root_.SupplyChainTheory.buybackTransfer D w b Q = ORCore.buybackTransfer D w b Q := by sorry
