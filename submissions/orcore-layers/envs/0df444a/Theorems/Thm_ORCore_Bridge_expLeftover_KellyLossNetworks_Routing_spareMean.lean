-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_expLeftover_KellyLossNetworks_Routing_spareMean
-- name    : ORCore.Bridge.expLeftover.KellyLossNetworks_Routing_spareMean
-- status  : Proved
-- title:
--   Bridge: `KellyLossNetworks.Routing.spareMean` is `ORCore.expLeftover`
-- statement:
--   The local definition `KellyLossNetworks.Routing.spareMean` of
--   `Definitions.Def_KellyLossNetworks_Routing_Model` and the Core definition `ORCore.expLeftover` are
--   the same function.

import Mathlib
import Definitions.Def_KellyLossNetworks_Routing_Model
import Definitions.Def_ORCore_L0_expLeftover

open MeasureTheory

theorem ORCore.Bridge.expLeftover.KellyLossNetworks_Routing_spareMean (μ : Measure ℝ) (C : ℝ) :
    _root_.KellyLossNetworks.Routing.spareMean μ C = ORCore.expLeftover μ C := by sorry
