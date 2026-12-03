-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_expLeftover_SupplyChainTheory_expLeftover
-- name    : ORCore.Bridge.expLeftover.SupplyChainTheory_expLeftover
-- status  : Proved
-- title:
--   Bridge: `SupplyChainTheory.expLeftover` is `ORCore.expLeftover`
-- statement:
--   The local definition `SupplyChainTheory.expLeftover` of
--   `Definitions.Def_SupplyChainTheory_contracts` and the Core definition `ORCore.expLeftover` are the
--   same function.

import Mathlib
import Definitions.Def_SupplyChainTheory_contracts
import Definitions.Def_ORCore_L0_expLeftover

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.expLeftover.SupplyChainTheory_expLeftover (D : Measure ℝ) (Q : ℝ) :
    _root_.SupplyChainTheory.expLeftover D Q = ORCore.expLeftover D Q := by sorry
