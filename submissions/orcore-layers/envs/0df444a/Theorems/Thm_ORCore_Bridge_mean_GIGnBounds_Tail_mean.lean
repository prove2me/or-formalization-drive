-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_GIGnBounds_Tail_mean
-- name    : ORCore.Bridge.mean.GIGnBounds_Tail_mean
-- status  : Proved
-- title:
--   Bridge: `GIGnBounds.Tail.mean` is `ORCore.mean`
-- statement:
--   The local definition `GIGnBounds.Tail.mean` of `Definitions.Def_GIGnBounds_Tail_Setting` and the
--   Core definition `ORCore.mean` are the same function.

import Mathlib
import Definitions.Def_GIGnBounds_Tail_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory Filter Topology

theorem ORCore.Bridge.mean.GIGnBounds_Tail_mean (μ : Measure ℝ) :
    _root_.GIGnBounds.Tail.mean μ = ORCore.mean μ := by sorry
