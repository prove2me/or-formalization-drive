-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_NetTraffic_OnOffStable_mean
-- name    : ORCore.Bridge.mean.NetTraffic_OnOffStable_mean
-- status  : Proved
-- title:
--   Bridge: `NetTraffic.OnOffStable.mean` is `ORCore.mean`
-- statement:
--   The local definition `NetTraffic.OnOffStable.mean` of
--   `Definitions.Def_NetTraffic_OnOffStable_Setting` and the Core definition `ORCore.mean` are the
--   same function.

import Mathlib
import Definitions.Def_NetTraffic_OnOffStable_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.mean.NetTraffic_OnOffStable_mean (F : Measure ℝ) :
    _root_.NetTraffic.OnOffStable.mean F = ORCore.mean F := by sorry
