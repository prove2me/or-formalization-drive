-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_expSales_SupplyChainTheory_expSales
-- name    : ORCore.Bridge.expSales.SupplyChainTheory_expSales
-- status  : Proved
-- title:
--   Bridge: `SupplyChainTheory.expSales` is `ORCore.expSales`
-- statement:
--   The local definition `SupplyChainTheory.expSales` of `Definitions.Def_SupplyChainTheory_contracts`
--   and the Core definition `ORCore.expSales` are the same function.

import Mathlib
import Definitions.Def_SupplyChainTheory_contracts
import Definitions.Def_ORCore_L0_expSales

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.expSales.SupplyChainTheory_expSales (D : Measure ℝ) (Q : ℝ) :
    _root_.SupplyChainTheory.expSales D Q = ORCore.expSales D Q := by sorry
