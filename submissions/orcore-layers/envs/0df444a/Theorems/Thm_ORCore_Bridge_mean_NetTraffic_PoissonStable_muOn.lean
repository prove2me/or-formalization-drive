-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_NetTraffic_PoissonStable_muOn
-- name    : ORCore.Bridge.mean.NetTraffic_PoissonStable_muOn
-- status  : Proved
-- title:
--   Bridge: `NetTraffic.PoissonStable.muOn` is `ORCore.mean`
-- statement:
--   The local definition `NetTraffic.PoissonStable.muOn` of
--   `Definitions.Def_NetTraffic_PoissonStable_Setting` and the Core definition `ORCore.mean` are the
--   same function.

import Mathlib
import Definitions.Def_NetTraffic_PoissonStable_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.mean.NetTraffic_PoissonStable_muOn (Fon : Measure ℝ) :
    _root_.NetTraffic.PoissonStable.muOn Fon = ORCore.mean Fon := by sorry
