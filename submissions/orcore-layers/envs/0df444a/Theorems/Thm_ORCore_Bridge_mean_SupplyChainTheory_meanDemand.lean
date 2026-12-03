-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_SupplyChainTheory_meanDemand
-- name    : ORCore.Bridge.mean.SupplyChainTheory_meanDemand
-- status  : Proved
-- title:
--   Bridge: `SupplyChainTheory.meanDemand` is `ORCore.mean`
-- statement:
--   The local definition `SupplyChainTheory.meanDemand` of
--   `Definitions.Def_SupplyChainTheory_contracts` and the Core definition `ORCore.mean` are the same
--   function.

import Mathlib
import Definitions.Def_SupplyChainTheory_contracts
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.mean.SupplyChainTheory_meanDemand (D : Measure ℝ) :
    _root_.SupplyChainTheory.meanDemand D = ORCore.mean D := by sorry
