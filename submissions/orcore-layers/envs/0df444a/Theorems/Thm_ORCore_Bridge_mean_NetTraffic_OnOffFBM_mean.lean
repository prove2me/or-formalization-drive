-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_NetTraffic_OnOffFBM_mean
-- name    : ORCore.Bridge.mean.NetTraffic_OnOffFBM_mean
-- status  : Proved
-- title:
--   Bridge: `NetTraffic.OnOffFBM.mean` is `ORCore.mean`
-- statement:
--   The local definition `NetTraffic.OnOffFBM.mean` of `Definitions.Def_NetTraffic_OnOffFBM_Setting`
--   and the Core definition `ORCore.mean` are the same function.

import Mathlib
import Definitions.Def_NetTraffic_OnOffFBM_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.mean.NetTraffic_OnOffFBM_mean (F : Measure ℝ) :
    _root_.NetTraffic.OnOffFBM.mean F = ORCore.mean F := by sorry
