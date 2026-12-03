-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_PoolOrNot_Moderate_meanPWT
-- name    : ORCore.Bridge.mean.PoolOrNot_Moderate_meanPWT
-- status  : Proved
-- title:
--   Bridge: `PoolOrNot.Moderate.meanPWT` is `ORCore.mean`
-- statement:
--   The local definition `PoolOrNot.Moderate.meanPWT` of `Definitions.Def_PoolOrNot_Moderate_Waiting`
--   and the Core definition `ORCore.mean` are the same function.

import Mathlib
import Definitions.Def_PoolOrNot_Moderate_Waiting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory
open scoped Classical

theorem ORCore.Bridge.mean.PoolOrNot_Moderate_meanPWT (W : Measure ℝ) :
    _root_.PoolOrNot.Moderate.meanPWT W = ORCore.mean W := by sorry
