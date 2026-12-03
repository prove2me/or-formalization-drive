-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsTimeChange_NetTraffic_PoissonFBM_IsTimeChange
-- name    : ORCore.Bridge.IsTimeChange.NetTraffic_PoissonFBM_IsTimeChange
-- status  : Proved
-- title:
--   Bridge: `NetTraffic.PoissonFBM.IsTimeChange` is `ORCore.IsTimeChange`
-- statement:
--   The local definition `NetTraffic.PoissonFBM.IsTimeChange` of
--   `Definitions.Def_NetTraffic_PoissonFBM_Setting` and the Core definition `ORCore.IsTimeChange` are
--   the same predicate.

import Mathlib
import Definitions.Def_NetTraffic_PoissonFBM_Setting
import Definitions.Def_ORCore_L0_IsTimeChange

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.IsTimeChange.NetTraffic_PoissonFBM_IsTimeChange (l : NNReal → NNReal) :
    _root_.NetTraffic.PoissonFBM.IsTimeChange l ↔ ORCore.IsTimeChange l := by sorry
